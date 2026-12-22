// Paints Habits' own picture for Duskfall 2.1: Northern lights, short (Ev's pick of Dec 22 2026).
//   node tools/duskfall-art/render.cjs            (needs Playwright with Chromium)
// Writes app/res/drawable-nodpi/dusk_lights.webp (1080 wide, for a 392dp screen: 300dp tall, fading out from
// 150dp) and dusk_lights_frost.webp (the small blurred copy cards show where they sit on the picture, since
// Android views can't blur what is behind them). The painting code is the one from the opening screen lab.
const { chromium } = require('playwright');
const fs = require('fs'), path = require('path');
const OUT = path.join(__dirname, '../../app/res/drawable-nodpi');

function paintInPage() {
  const TEAL = [58, 208, 194], BLUE = [106, 120, 232], LILAC = [197, 139, 224];
  const hue = t => { t = Math.max(0, Math.min(1, t)); const a = t < .55 ? TEAL : BLUE, b = t < .55 ? BLUE : LILAC, k = t < .55 ? t / .55 : (t - .55) / .45; return a.map((v, i) => Math.round(v + (b[i] - v) * k)); };
  const rgba = (c, a) => `rgba(${c[0]},${c[1]},${c[2]},${a})`;
  const W = 784, H = 1040, c = document.createElement('canvas'); c.width = W; c.height = H; const x = c.getContext('2d');
  // the lights alone, on clear: the app draws its own dusk sky behind
  const SW = 196, SH = 260, s = document.createElement('canvas'); s.width = SW; s.height = SH; const q = s.getContext('2d'); q.globalCompositeOperation = 'lighter';
  const bands = [{ y: 96, a: 16, f: .031, ph: .6, h: 74, al: .5, o: 0 }, { y: 66, a: 11, f: .047, ph: 2.4, h: 52, al: .36, o: .18 }, { y: 128, a: 13, f: .026, ph: 4.1, h: 60, al: .3, o: -.12 }];
  for (const b of bands) for (let i = 0; i < SW; i++) {
    const y0 = b.y + b.a * Math.sin(i * b.f + b.ph) + 5 * Math.sin(i * .11 + b.ph * 2);
    const n = .5 + .5 * Math.sin(i * 1.7 + b.ph * 3) * Math.sin(i * .53 + b.ph);
    const k = (.45 + .55 * Math.pow(.5 + .5 * Math.sin(i * .035 + b.ph * 1.3), 1.4)) * (.72 + .28 * n);
    const col = hue(i / SW + b.o), h = b.h * (.75 + .25 * Math.sin(i * .06 + b.ph));
    const gr = q.createLinearGradient(0, y0 - h, 0, y0 + 7); gr.addColorStop(0, rgba(col, 0)); gr.addColorStop(.82, rgba(col, b.al * k)); gr.addColorStop(.93, rgba(col, b.al * k * .8)); gr.addColorStop(1, rgba(col, 0));
    q.fillStyle = gr; q.fillRect(i, y0 - h, 1, h + 7);
  }
  const m = document.createElement('canvas'); m.width = W / 2; m.height = H / 2; const mq = m.getContext('2d'); mq.imageSmoothingQuality = 'high'; mq.drawImage(s, 0, 0, W / 2, H / 2);
  let g = x.createLinearGradient(0, 0, 0, H); g.addColorStop(0, '#04091A'); g.addColorStop(.55, '#0D1529'); g.addColorStop(1, '#0B1224'); x.fillStyle = g; x.fillRect(0, 0, W, H);
  x.save(); x.globalCompositeOperation = 'screen'; x.imageSmoothingQuality = 'high'; x.drawImage(m, 0, 0, W, H); x.restore();
  g = x.createLinearGradient(0, 0, 0, 250); g.addColorStop(0, 'rgba(4,9,26,.62)'); g.addColorStop(1, 'rgba(4,9,26,0)'); x.fillStyle = g; x.fillRect(0, 0, W, 250);   // dim behind the title

  // Short: the top 300 of 520 lab points, fading out from 150. Scale 784 -> 1080.
  const out = (w, blur) => {
    const hpx = Math.round(w * 600 / 784), o = document.createElement('canvas'); o.width = w; o.height = hpx; const oc = o.getContext('2d');
    oc.imageSmoothingQuality = 'high';
    if (blur) oc.filter = `blur(${blur}px) saturate(1.35)`;
    oc.drawImage(c, 0, 0, W, 600, blur ? -blur * 2 : 0, blur ? -blur * 2 : 0, w + (blur ? blur * 4 : 0), hpx + (blur ? blur * 4 : 0));
    oc.filter = 'none';
    oc.globalCompositeOperation = 'destination-in';
    const f = oc.createLinearGradient(0, 0, 0, hpx); f.addColorStop(0, '#000'); f.addColorStop(.5, '#000'); f.addColorStop(1, 'rgba(0,0,0,0)');
    oc.fillStyle = f; oc.fillRect(0, 0, w, hpx);
    return o.toDataURL('image/webp', .92);
  };
  return { art: out(1080, 0), frost: out(270, 13) };
}

(async () => {
  const b = await chromium.launch(); const p = await b.newPage();
  const r = await p.evaluate(paintInPage);
  fs.mkdirSync(OUT, { recursive: true });
  for (const [k, n] of [['art', 'dusk_lights.webp'], ['frost', 'dusk_lights_frost.webp']]) {
    fs.writeFileSync(path.join(OUT, n), Buffer.from(r[k].split(',')[1], 'base64'));
    console.log(n, fs.statSync(path.join(OUT, n)).size, 'bytes');
  }
  await b.close();
})();
