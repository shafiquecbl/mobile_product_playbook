const board = document.querySelector('.board');
const finishes = [
  ['filled', 'Filled'],
  ['outlined', 'Outlined'],
  ['ruled', 'Flat & ruled'],
  ['glass', 'Frosted overlay'],
];

for (const [finish, name] of finishes) {
  const study = document.querySelector('#specimen').content.firstElementChild.cloneNode(true);
  const phone = study.querySelector('.phone');
  const dialog = study.querySelector('dialog');
  const review = study.querySelector('.review');
  const commit = study.querySelector('.commit');
  const back = study.querySelector('.back');
  const error = study.querySelector('.error');
  const result = study.querySelector('.result');

  study.querySelector('.finish-name').textContent = name;
  phone.dataset.finish = finish;
  const titleId = 'review-' + finish;
  study.querySelector('.sheet-title').id = titleId;
  dialog.setAttribute('aria-labelledby', titleId);

  let interruptNextAttempt = true;
  let confirmedTime = '';
  const selectedTime = () => study.querySelector('.slot input:checked').value;
  for (const radio of study.querySelectorAll('.slot input')) {
    radio.name = 'visit-' + finish;
  }

  function describeBooking() {
    result.textContent = confirmedTime ? '✓ Reserved for ' + confirmedTime + ' on 12 June.' : '';
    review.firstChild.textContent = confirmedTime ? 'Review change ' : 'Review entry ';
  }

  review.addEventListener('click', () => {
    study.querySelector('.trip').textContent = 'Saturday, 12 June at ' + selectedTime();
    error.hidden = true;
    commit.textContent = 'Confirm time';
    dialog.showModal();
    commit.focus();
  });

  back.addEventListener('click', () => dialog.close());

  dialog.addEventListener('keydown', event => {
    if (event.key !== 'Tab') return;
    if (event.shiftKey && document.activeElement === commit) {
      event.preventDefault();
      back.focus();
    } else if (!event.shiftKey && document.activeElement === back) {
      event.preventDefault();
      commit.focus();
    }
  });

  dialog.addEventListener('close', () => review.focus());

  commit.addEventListener('click', () => {
    if (interruptNextAttempt) {
      interruptNextAttempt = false;
      error.textContent = 'We couldn’t reserve this time. ' + selectedTime() + ' is still selected.';
      error.hidden = false;
      commit.textContent = 'Try again';
      return;
    }
    confirmedTime = selectedTime();
    describeBooking();
    dialog.close();
  });
  board.append(study);
}

for (const setting of document.querySelectorAll('.settings input')) {
  setting.addEventListener('change', () => document.body.classList.toggle(setting.id, setting.checked));
}
