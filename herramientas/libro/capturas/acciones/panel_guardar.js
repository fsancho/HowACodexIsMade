// The panel, Publish page: «Save to the repository» (what has changed and the commit message)
await esperar(3000); await hasta(() => document.body.innerText.includes('Save to the repository') && !document.body.innerText.includes('Working'), 60000); await esperar(1500);
const hs = qq('h2, h3'), i = hs.findIndex(h => h.textContent.includes('Save to the repository'));
const y = hs[i].getBoundingClientRect().top + scrollY - 12;
marco(0, y, innerWidth, Math.min(hs[i + 1].getBoundingClientRect().top + scrollY - 10 - y, 900));
