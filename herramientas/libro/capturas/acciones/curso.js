// The page of a course: its details and its path
await hasta(() => document.body.innerText.includes('WORKSHOP'), 20000); await esperar(2000);
marco(0, 0, innerWidth, Math.min(document.body.scrollHeight, 1300));
