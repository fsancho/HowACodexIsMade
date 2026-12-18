// El panel, página Contenido: las partes y los capítulos (hasta la Parte II)
await esperar(2500); await hasta(() => document.body.innerText.includes('Part II'), 30000); await esperar(800);
const fila = qq('*').find(e => e.children.length === 0 && e.textContent.trim() === 'Writing_a_Chapter');
marco(0, 0, innerWidth, fila.getBoundingClientRect().bottom + scrollY + 20);
