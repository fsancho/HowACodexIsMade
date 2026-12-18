// El panel, página Itinerarios: el catálogo del mapa, con el itinerario de ejemplo y su texto de enlace
await esperar(3000); await hasta(() => !document.body.innerText.includes('Working'), 30000); await esperar(1000);
const h = qq('h2, h3').find(x => /Add a path/i.test(x.textContent));
marco(0, 0, innerWidth - 16, h.getBoundingClientRect().top + scrollY - 8);
