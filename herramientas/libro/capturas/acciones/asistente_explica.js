// «Explain this to me» on the definition of the mean, with the RECORDED answer of a real model
// (grabadas/asistente_explica.toml, replayed by the fake model: it takes as long as the real one did)
await hasta(() => q('.asis-boton'), 20000); await esperar(1500);
const def = qq('.admonition').find(d => /Arithmetic mean/.test(d.querySelector('.admonition-title')?.textContent || ''));
def.scrollIntoView({block: 'center'}); await esperar(500);
const p = def.querySelector('p[data-src-line]');
const r = document.createRange(); r.selectNodeContents(p);
getSelection().removeAllRanges(); getSelection().addRange(r);
document.dispatchEvent(new MouseEvent('mouseup', {bubbles: true}));
// (the bubble is ready once the selection stays still: until then, pressing it does nothing)
pulsar(await hasta(() => !q('.asis-flotantes').hidden && q('.asis-flotantes [data-que="explicar"]:not([hidden])'), 10000));
await hasta(() => q('.asis-panel .asis-seguir'), 180000); await esperar(1500);
getSelection().removeAllRanges();
// (the panel, tall enough for the explanation, its sources and the buttons to follow up: with its usual height,
//  they are seen by scrolling in it)
const pn = q('.asis-panel'), zona = q('.asis-panel .asis-zona');
zona.scrollTop = 0;
const fin = q('.asis-panel .asis-seguir').getBoundingClientRect().bottom - zona.getBoundingClientRect().top + 14;
pn.style.maxHeight = (pn.offsetHeight - zona.clientHeight + fin) + 'px';
await esperar(500);
marcoDe(pn, {izq: 12, der: 12, arr: 12, aba: 12});
