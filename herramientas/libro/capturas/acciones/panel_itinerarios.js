// The panel, Paths page: the map's catalogue, with the example path and its linking text
await esperar(3000); await hasta(() => !document.body.innerText.includes('Working'), 30000); await esperar(1000);
const h = qq('h2, h3').find(x => /Add a path/i.test(x.textContent));
marco(0, 0, innerWidth - 16, h.getBoundingClientRect().top + scrollY - 8);
