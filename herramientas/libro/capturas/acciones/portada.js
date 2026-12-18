// The front page: the title and the beginning of the contents
await hasta(() => qq('a.tarjeta').length > 3, 20000); await esperar(1500);
const t = qq('a.tarjeta'), fin = t.find(a => a.textContent.includes('Writing a chapter')) || t[3];
marco(0, 0, innerWidth, fin.getBoundingClientRect().bottom + scrollY + 12);
