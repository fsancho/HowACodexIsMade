// The panel, Courses page: the details of the course and its path
await esperar(2500); await hasta(() => document.body.innerText.includes('Path'), 30000); await esperar(1000);
const fin = qq('button').find(b => b.textContent.includes('Group like the parts'));
marco(0, 0, innerWidth, fin.getBoundingClientRect().bottom + scrollY + 25);
