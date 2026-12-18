// The panel, Images page: the credits register of an image
await esperar(2500); await hasta(() => document.body.innerText.includes('Origin'), 30000); await esperar(1000);
marco(0, 0, innerWidth, Math.min(document.body.scrollHeight, 900));
