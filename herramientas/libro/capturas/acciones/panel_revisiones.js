// El panel, página Revisiones: lo que espera al autor, por tipos (aquí, nada pendiente)
await esperar(3000); await hasta(() => !document.body.innerText.includes('Working'), 30000); await esperar(1000);
const ok = qq('*').find(e => e.children.length === 0 && /Nothing left to review/.test(e.textContent));
marco(0, 0, innerWidth - 16, ok ? ok.getBoundingClientRect().bottom + scrollY + 30 : 340);
