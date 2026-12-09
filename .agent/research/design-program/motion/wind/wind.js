const $ = (id) => document.getElementById(id);
const ns = 'http://www.w3.org/2000/svg';
const samples = [
  { value: 8, description: '8 knots from the west' },
  { value: -18, description: '18 knots from the east' },
];
const buttons = [...document.querySelectorAll('[data-sample]')];
const motion = matchMedia('(prefers-reduced-motion: reduce)');
const fixedStep = 1 / 120;
const pieceCount = 16;
const trailSize = 24;
const air = { value: 8, velocity: 0 };
const joints = Array.from({ length: pieceCount + 1 }, () => ({ value: 0, velocity: 0 }));
const patchNodes = [];
const particles = [];
let selected = 0;
let paused = false;
let onScreen = true;
let turning = false;
let frame = 0;
let previous = null;
let remainder = 0;
let flutter = 0;

function pathIn(group) {
  const node = document.createElementNS(ns, 'path');
  $(group).append(node);
  return node;
}

for (let i = 0; i < pieceCount; i++) {
  const node = pathIn('cloth');
  const color = Math.floor(i / 4) % 2 === 0 ? 'url(#rust)' : 'url(#linen)';
  node.setAttribute('fill', color);
  node.setAttribute('stroke', color);
  patchNodes.push(node);
}

function relax(state, target, frequency, dt) {
  // Exact critically damped step for a constant target over this physics tick.
  const error = state.value - target;
  const rate = state.velocity + frequency * error;
  const decay = Math.exp(-frequency * dt);
  state.value = target + (error + rate * dt) * decay;
  state.velocity = (state.velocity - frequency * rate * dt) * decay;
}

function baseAngle(wind, t) {
  // Low pressure leaves the loose end hanging below the inlet.
  return Math.atan(wind / (2.4 + 3.7 * t * t));
}

function airVelocity(wind, lane) {
  return wind * (12.4 + lane * .65);
}

function seedTrail(particle) {
  particle.history = Array.from({ length: trailSize }, (_, i) => ({
    x: particle.x - particle.vx * (trailSize - 1 - i) * fixedStep,
    y: particle.y,
  }));
}

for (let i = 0; i < 9; i++) {
  const p = {
    node: pathIn('streaks'), x: -25 + (i * 127) % 755, y: 34 + (i * 49) % 174,
    vx: airVelocity(air.value, i % 4), lane: i % 4, phase: i * 2.2,
  };
  seedTrail(p);
  particles.push(p);
}

function updateParticles(dt) {
  for (const p of particles) {
    p.vx += (airVelocity(air.value, p.lane) - p.vx) * (1 - Math.exp(-8 * dt));
    p.x += p.vx * dt;
    p.phase += (.9 + Math.abs(p.vx) * .016) * dt;
    p.y += Math.sin(p.phase) * 7.8 * dt;
    // Wrap only after the entire trail has left the viewport.
    if (p.x > 770 || p.x < -90) {
      p.x += p.x > 770 ? -860 : 860;
      seedTrail(p);
    }
    const oldest = p.history.shift();
    oldest.x = p.x;
    oldest.y = p.y;
    p.history.push(oldest);
  }
}

function advance(dt) {
  relax(air, samples[selected].value, 4.4, dt);
  for (let i = 0; i < joints.length; i++) {
    const t = i / pieceCount;
    const desired = baseAngle(air.value, t);
    const parentAngle = i === 0 ? desired : joints[i - 1].value;
    const upstreamRest = baseAngle(air.value, Math.max(0, i - 1) / pieceCount);
    // The mouth reacts first. Downstream fabric receives the upstream bend with a delay.
    const angle = i === 0 ? desired : .13 * desired + .87 * (parentAngle + desired - upstreamRest);
    relax(joints[i], angle, 22, dt);
  }
  flutter += (2.1 + Math.abs(air.value) * .24) * dt;
  updateParticles(dt);
}

function setStaticPose() {
  air.value = samples[selected].value;
  air.velocity = 0;
  joints.forEach((j, i) => { j.value = baseAngle(air.value, i / pieceCount); j.velocity = 0; });
  for (const p of particles) {
    p.vx = airVelocity(air.value, p.lane);
    seedTrail(p);
  }
  turning = false;
}

const point = (x, y) => x.toFixed(2) + ',' + y.toFixed(2);
function paintFabric() {
  const ringAngle = joints[0].value;
  let x = 340 + 27 * Math.sin(ringAngle);
  let y = 83 + 27 * Math.cos(ringAngle);
  const ridge = [], upper = [], lower = [];
  for (let i = 0; i <= pieceCount; i++) {
    const t = i / pieceCount;
    const angle = joints[i].value + t * (.095 * Math.sin(flutter - 5.7 * t)
      + .064 * Math.sin(flutter * 1.53 - 8.2 * t));
    const sideX = Math.cos(angle), sideY = -Math.sin(angle);
    const radius = 22.5 - 13.8 * t + 1.2 * t * Math.sin(flutter - t * 5);
    upper.push(point(x + sideX * radius, y + sideY * radius));
    lower.push(point(x - sideX * radius, y - sideY * radius));
    ridge.push(point(x + sideX * radius * .57, y + sideY * radius * .57));
    x += Math.sin(angle) * 9.4;
    y += Math.cos(angle) * 9.4;
  }
  patchNodes.forEach((node, i) => {
    node.setAttribute('d', 'M' + [upper[i], upper[i + 1], lower[i + 1], lower[i]].join('L') + 'Z');
  });
  $('bridle').setAttribute('d', 'M' + upper[0] + 'L340,83L' + lower[0]);
  $('rim').setAttribute('d', 'M' + upper[0] + 'L' + lower[0]);
  $('seam').setAttribute('d', 'M' + ridge.join('L'));
}

function paint() {
  paintFabric();
  for (const p of particles) {
    // A trail is a short history of actual positions, including its turn through slack air.
    p.node.setAttribute('d', 'M' + p.history.filter((_, i) => i % 4 === 0 || i === trailSize - 1)
      .map(({ x, y }) => point(x, y)).join('L'));
  }
  const speed = Math.round(Math.abs(air.value));
  const reading = speed + (speed === 1 ? ' knot' : ' knots');
  const direction = speed === 0 ? 'Wind is calm' : 'Wind from the ' + (air.value > 0 ? 'west' : 'east');
  if ($('speed').textContent !== reading) $('speed').textContent = reading;
  if ($('direction').textContent !== direction) $('direction').textContent = direction;
}

function announce() {
  const target = samples[selected].description;
  let message;
  if (motion.matches) message = 'Reduced motion · Showing ' + target + '.';
  else if (paused) message = 'Motion paused · ' + (turning ? 'Selected ' : 'Showing ') + target + '.';
  else message = (turning ? 'Turning toward ' : 'Showing ') + target + '.';
  $('mode').textContent = message;
  $('pause').hidden = motion.matches;
  $('pause').textContent = paused ? 'Play motion' : 'Pause motion';
}

function tick(now) {
  frame = 0;
  if (previous !== null) remainder += Math.min((now - previous) / 1000, .064);
  previous = now;
  while (remainder >= fixedStep) { advance(fixedStep); remainder -= fixedStep; }
  paint();
  const settled = Math.abs(air.value - samples[selected].value) < .05
    && Math.abs(joints[pieceCount].value - baseAngle(air.value, 1)) < .025;
  if (turning && settled) { turning = false; announce(); }
  frame = requestAnimationFrame(tick);
}

function schedule() {
  const run = !paused && !motion.matches && !document.hidden && onScreen;
  if (run && !frame) { previous = null; frame = requestAnimationFrame(tick); }
  if (!run && frame) { cancelAnimationFrame(frame); frame = 0; previous = null; }
}

buttons.forEach((button, i) => button.addEventListener('click', () => {
  if (i === selected) return;
  selected = i;
  buttons.forEach((b, j) => b.setAttribute('aria-pressed', String(i === j)));
  if (motion.matches || paused) { setStaticPose(); paint(); }
  else turning = true;
  announce();
}));
$('pause').addEventListener('click', () => { paused = !paused; announce(); schedule(); });
motion.addEventListener('change', () => {
  if (motion.matches) { setStaticPose(); paint(); }
  announce(); schedule();
});
document.addEventListener('visibilitychange', schedule);
new IntersectionObserver(([entry]) => { onScreen = entry.isIntersecting; schedule(); }).observe($('scene'));
setStaticPose();
paint();
announce();
schedule();
