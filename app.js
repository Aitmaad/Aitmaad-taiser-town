const views = [...document.querySelectorAll('.view')];
const notice = document.getElementById('notice');
let noticeTimer;

function showView(name) {
  views.forEach(view => view.classList.toggle('active', view.id === `${name}-view`));
  window.scrollTo({ top: 0, behavior: 'smooth' });
}

document.querySelectorAll('[data-open]').forEach(button => {
  button.addEventListener('click', () => showView(button.dataset.open));
});

document.querySelectorAll('[data-back]').forEach(button => {
  button.addEventListener('click', () => showView('home'));
});

document.querySelectorAll('[data-notice]').forEach(button => {
  button.addEventListener('click', () => {
    notice.textContent = `${button.dataset.notice} will be added in the next development step.`;
    notice.classList.add('show');
    clearTimeout(noticeTimer);
    noticeTimer = setTimeout(() => notice.classList.remove('show'), 2800);
  });
});
