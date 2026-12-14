const fs = require('fs');
const path = require('path');
const BASE = 'http://127.0.0.1:9222';
const OUT = process.argv[4] || path.join(__dirname, 'grabbed.json');
const WAIT = parseInt(process.argv[3] || '12000', 10);
const sleep = ms => new Promise(r => setTimeout(r, ms));
async function j(p) { const r = await fetch(BASE + p); return await r.json(); }

const PIDS = JSON.parse(process.argv[2] || '[]');

const HOOK = `
window.__res = [];
(function(){
  var X = XMLHttpRequest.prototype, so = X.open, ss = X.send;
  X.open = function(m,u){ this.__u = String(u); return so.apply(this, arguments); };
  X.send = function(b){
    var self = this;
    this.addEventListener('load', function(){
      try {
        if (self.__u.indexOf('get_live_info') >= 0) window.__res.push(String(self.responseText));
      } catch(e) {}
    });
    return ss.apply(this, arguments);
  };
})();
`;

(async () => {
  const t = (await j('/json')).find(x => x.type === 'page');
  const ws = new WebSocket(t.webSocketDebuggerUrl);
  let id = 0; const pend = {};
  const send = (m, p) => new Promise(r => { const i = ++id; pend[i] = r; ws.send(JSON.stringify({ id: i, method: m, params: p || {} })); });
  await new Promise(r => ws.addEventListener('open', r));
  ws.addEventListener('message', ev => { let m; try { m = JSON.parse(ev.data); } catch(e){ return; } if (m.id && pend[m.id]) { pend[m.id](m); delete pend[m.id]; } });
  await send('Page.enable'); await send('Runtime.enable');
  await send('Page.addScriptToEvaluateOnNewDocument', { source: HOOK });

  const results = [];
  for (const pid of PIDS) {
    await send('Page.navigate', { url: 'https://www.yangshipin.cn/tv/home?pid=' + pid });
    await sleep(WAIT);
    let r = await send('Runtime.evaluate', { expression: 'JSON.stringify(window.__res||[])', returnByValue: true });
    let arr = [];
    try { arr = JSON.parse(r.result.result.value); } catch(e) {}
    let ok = null;
    for (const s of arr) {
      try {
        const o = JSON.parse(s);
        if (o.code === 0 && o.data && o.data.playurl) { ok = o; break; }
      } catch(e) {}
    }
    if (ok) {
      const d = ok.data;
      const url = d.playurl + '&revoi=' + '' + (d.extended_param || '');
      results.push({ pid, ok: true, cnlid: d.cnlid, defn: d.defn, backurl: d.backurl_list && d.backurl_list[0] && d.backurl_list[0].url, playurl: url, raw: d.playurl, ext: d.extended_param });
      console.log('OK   ' + pid + ' -> cnlid=' + d.cnlid + ' defn=' + d.defn);
    } else {
      const code = arr.length ? (JSON.parse(arr[arr.length - 1]).code + ' ' + JSON.parse(arr[arr.length - 1]).msg) : 'no request';
      results.push({ pid, ok: false, err: code });
      console.log('FAIL ' + pid + ' -> ' + code);
    }
  }
  fs.writeFileSync(OUT, JSON.stringify(results, null, 1), 'utf8');
  console.log('SAVED ' + results.filter(x => x.ok).length + '/' + PIDS.length);
  ws.close(); process.exit(0);
})();
