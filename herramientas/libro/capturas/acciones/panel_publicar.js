// El panel, página Publicar: la lista previa (lo que falta antes de publicar)
await esperar(3000); await hasta(() => document.body.innerText.includes('Save to the repository') && !document.body.innerText.includes('Working'), 60000); await esperar(1000);
const dos = qq('h2, h3').find(h => h.textContent.includes('Save to the repository'));
marco(0, 0, innerWidth, dos.getBoundingClientRect().top + scrollY - 10);
