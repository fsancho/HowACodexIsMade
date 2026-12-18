// The Scriptorium, Maintenance tab: the status of each codex and the actions on the ticked ones (the folder,
// without the user name)
await esperar(5000); await hasta(() => !/Calculating|Loading|Checking/.test(document.body.innerText), 180000); await esperar(2000);
qq('*').forEach(e => { if (e.children.length === 0 && /[A-Za-z]:\\Users\\[^\\]+/.test(e.textContent)) e.textContent = e.textContent.replace(/([A-Za-z]:\\Users\\)[^\\…]+/g, '$1…'); });
const h = qq('h2, h3').find(x => /into the system/.test(x.textContent));
const caja = h ? (h.closest('section, .caja') || h) : null;
marco(0, 0, innerWidth, caja ? caja.getBoundingClientRect().top + scrollY - 4 : Math.min(document.body.scrollHeight, 900));
