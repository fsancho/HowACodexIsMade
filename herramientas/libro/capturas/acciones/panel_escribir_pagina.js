// The panel, Write page, «On the page» mode: only the page, with a paragraph open to touch it up (double click)
await esperar(4000); await hasta(() => !document.body.innerText.includes('Working'), 30000); await esperar(2000);
pulsar(q('.modos button[data-modo="pagina"]'));
await esperar(4000);
const d = q('#vista').contentDocument;
// a paragraph of the text (not the first one, which is the lead): the first one after the second section
const p = await hasta(() => [...d.querySelectorAll('h2 ~ p')].filter(x => x.querySelector('span[data-l]') && x.textContent.length > 200)[1], 20000);
if (!p) throw new Error('No encuentro un párrafo');
p.scrollIntoView({block: 'center'});
await esperar(800);
p.dispatchEvent(new MouseEvent('dblclick', {bubbles: true, cancelable: true, view: q('#vista').contentWindow}));
await esperar(1500);
marco(0, 0, innerWidth, innerHeight);
