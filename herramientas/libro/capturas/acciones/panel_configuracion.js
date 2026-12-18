// El panel, página Configuración: el principio de libro.toml (nunca la parte de llm.toml, que es de cada persona)
await esperar(2500); await hasta(() => document.body.innerText.includes('Title'), 30000); await esperar(800);
const edicion = qq('label, td, th, span, div').find(e => e.children.length === 0 && e.textContent.trim() === 'Edition');
let caja = edicion; while (caja.parentElement && !/Title/.test(caja.textContent)) caja = caja.parentElement;
marco(0, 0, innerWidth, caja.getBoundingClientRect().bottom + scrollY + 20);
