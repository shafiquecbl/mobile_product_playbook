const get = id => document.getElementById(id);
const money = value => new Intl.NumberFormat("en-US",{style:"currency",currency:"USD",maximumFractionDigits:0}).format(value);
const defaults = {
  note:"I work from home most days. I’d love morning light at my desk, a park for the dog and coffee within walking distance.",
  budget:"650000", area:"Portland, OR", routines:["Work from home","Dog walks"], mode:"bike", duration:"25"
};
const labels = {bike:"By bike",train:"By transit",walk:"On foot",car:"By car"};
const routineNames = ["Work from home","Dog walks","Coffee runs","Cooking","Weekend hikes"];
const storageKey = "sill-home-brief-v1";
let draft = structuredClone(defaults);
try {
  const saved = JSON.parse(localStorage.getItem(storageKey));
  if (saved && typeof saved.note === "string" && Array.isArray(saved.routines) && Object.hasOwn(labels,saved.mode)) {
    draft = {...draft,...saved};
  }
} catch {}
function save() {
  try { localStorage.setItem(storageKey,JSON.stringify(draft)); }
  catch { get("saved").textContent = "Draft in this tab"; }
}
function refresh() {
  get("clearnote").disabled = !draft.note;
  get("count").textContent = draft.note.length + " / 400";
  get("routinecount").textContent = draft.routines.length + " selected";
  get("choices").querySelectorAll("button").forEach(button => {
    const selected = draft.routines.includes(button.value);
    button.setAttribute("aria-pressed",String(selected));
    button.querySelector("use").setAttribute("href",selected ? "#check" : "#add");
  });
  get("commutesummary").textContent = labels[draft.mode] + " · " + draft.duration + " min max";
  get("modeglyph").setAttribute("href","#" + draft.mode);
}
for (const name of routineNames) {
  const button = document.createElement("button");
  button.type = "button";
  button.value = name;
  button.className = "choice";
  button.innerHTML = '<span><svg class="icon" aria-hidden="true"><use/></svg></span>';
  button.firstChild.append(name);
  button.addEventListener("click",() => {
    draft.routines = draft.routines.includes(name) ? draft.routines.filter(item => item !== name) : [...draft.routines,name];
    save(); refresh();
  });
  get("choices").append(button);
}
for (const key of ["note","budget","area"]) {
  get(key).value = draft[key];
  get(key).addEventListener(key === "note" ? "input" : "change",event => {
    draft[key] = event.target.value;
    save(); refresh();
  });
}
save(); refresh();
get("clearnote").addEventListener("click",() => {
  draft.note = ""; get("note").value = ""; save(); refresh(); get("note").focus();
});
get("commute").addEventListener("click",() => {
  get("transport").value = draft.mode;
  get("duration").value = draft.duration;
  get("sheet").showModal();
});
get("canceltrip").addEventListener("click",() => get("sheet").close());
get("trip").addEventListener("submit",event => {
  event.preventDefault();
  draft.mode = get("transport").value;
  draft.duration = get("duration").value;
  save(); refresh(); get("sheet").close();
});
function show(screen,focus) {
  for (const page of ["editor","review","results"]) get(page).hidden = page !== screen;
  get(focus).focus({preventScroll:true});
  window.scrollTo(0,0);
}
get("editor").addEventListener("submit",event => {
  event.preventDefault();
  const facts = [["Life at home",draft.note.trim() || "Open to ideas"],["Daily routines",draft.routines.join(", ") || "No routine preferences"],["Max. budget",money(draft.budget)],["Search area",draft.area],["Commute to work",get("commutesummary").textContent]];
  get("reviewlist").replaceChildren();
  for (const [label,value] of facts) {
    const term = document.createElement("dt"), description = document.createElement("dd");
    term.textContent = label; description.textContent = value;
    get("reviewlist").append(term,description);
  }
  show("review","reviewTitle");
});
for (const id of ["reedit","revise"]) get(id).addEventListener("click",() => show("editor","note"));
const samples = [
  {name:"Cedar courtyard",area:"Portland, OR",price:624000,bike:17,train:23,walk:48,car:12},
  {name:"Garden walk-up",area:"Portland, OR",price:514000,bike:23,train:18,walk:40,car:16},
  {name:"Meadow bungalow",area:"Beaverton, OR",price:598000,bike:28,train:16,walk:43,car:14},
  {name:"Maple corner",area:"Hillsboro, OR",price:530000,bike:12,train:17,walk:22,car:9}
];
get("find").addEventListener("click",() => {
  get("matches").replaceChildren();
  const matches = samples.filter(home => home.area === draft.area && home.price <= Number(draft.budget) && home[draft.mode] <= Number(draft.duration));
  const descriptions = matches.map(home => home.name + " · " + money(home.price) + " · " + home[draft.mode] + " min " + labels[draft.mode].toLowerCase());
  if (!descriptions.length) descriptions.push("No sample homes fit these preferences. Adjust your brief to try again.");
  for (const description of descriptions) {
    const item = document.createElement("li"); item.textContent = description; get("matches").append(item);
  }
  show("results","resultTitle");
});
