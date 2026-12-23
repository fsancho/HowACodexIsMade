// The Scriptorium (a separate one, with a single codex: capturas.jl): its tabs, the buttons at the top and the card
// of the codex. The codex folder, without the user name («C:\Users\…\…»).
const libro = await hasta(() => q('.libro .acciones') && q('.libro'), 60000); await esperar(1500);
qq('.ruta').forEach(r => r.textContent = r.textContent.replace(/^([A-Za-z]:\\Users\\|\/home\/|\/Users\/)[^\\\/]+/, '$1…'));
marco(0, 0, innerWidth, Math.max(...[libro, q('#icono')].map(e => e.getBoundingClientRect().bottom)) + scrollY + 25);
