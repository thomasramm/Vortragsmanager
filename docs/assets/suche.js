const menu = document.querySelector('aside details');
const mobile = window.matchMedia('(max-width: 800px)');
function adaptMenu() { menu.open = !mobile.matches; }
adaptMenu();
mobile.addEventListener('change', adaptMenu);

const search = document.querySelector('#suche');
const input = search.querySelector('input');
const items = Array.from(search.querySelectorAll('li'), item => ({
  item, text: (item.textContent + ' ' + item.dataset.text).toLowerCase()
}));
function filterChapters() {
  const query = input.value.toLowerCase().trim();
  const words = query.split(/\s+/);
  let count = 0;
  for (const {item, text} of items) {
    item.hidden = !query || !words.every(word => text.includes(word));
    if (!item.hidden) count++;
  }
  search.querySelector('p').textContent = query ? count + ' Kapitel gefunden' : '';
}
input.addEventListener('input', filterChapters);
filterChapters();
search.hidden = false;
