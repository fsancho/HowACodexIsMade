// The panel, References page: a reference with its verification
await esperar(2500); await hasta(() => !document.body.innerText.includes('Working') && document.body.innerText.includes('references'), 30000); await esperar(1000);
marco(0, 0, innerWidth, Math.min(document.body.scrollHeight, 900));
