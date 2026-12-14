const fs = require('fs');
const path = require('path');
const D = __dirname + path.sep;
const chans = JSON.parse(fs.readFileSync(D + 'channels.json', 'utf8'));
const cand = ['refresh.json', 'part1.json', 'part2.json', 'part3.json', 'weishi1.json', 'weishi2.json'];
const byPid = {};
for (const f of cand) {
  if (!fs.existsSync(D + f)) continue;
  const arr = JSON.parse(fs.readFileSync(D + f, 'utf8'));
  for (const x of arr) if (x.ok && !byPid[x.pid]) byPid[x.pid] = x;
}
const order = chans.map(c => c.pid).filter(p => byPid[p]);
const nameOf = {}; chans.forEach(c => nameOf[c.pid] = c.name);

// 台名沿用 App 内置台单里的全名（CCTV1综合/CCTV2财经…），避免自动刷新后台名变短，
// 导致 App 里“记忆多源”按台名记忆的线路失效。
try {
  const builtin = process.env.YS_BUILTIN || path.join(D, 'ysp_builtin.m3u');
  if (fs.existsSync(builtin)) {
    let pending = null;
    for (const ln of fs.readFileSync(builtin, 'utf8').split(/\r?\n/)) {
      if (ln.startsWith('#EXTINF')) {
        const m = ln.match(/,(.*)$/);
        pending = m ? m[1].trim() : null;
      } else if (ln && pending) {
        const m = ln.match(/[?&]pid=([0-9]{6,})/);
        if (m && nameOf[m[1]]) nameOf[m[1]] = pending;
        pending = null;
      }
    }
  }
} catch (e) {}

const lines = ['#EXTM3U'];
const meta = [];
for (const pid of order) {
  const g = byPid[pid];
  const name = nameOf[pid];
  const group = /卫视|教育/.test(name) ? '卫视' : '央视';
  lines.push(`#EXTINF:-1 tvg-name="${name}" group-title="${group}",${name}`);
  lines.push(g.playurl);
  meta.push({ name, group, pid, cnlid: g.cnlid, defn: g.defn, url: g.playurl });
}
fs.writeFileSync(D + 'ysp_live.m3u', lines.join('\n') + '\n', 'utf8');
fs.writeFileSync(D + 'live_meta.json', JSON.stringify(meta, null, 1), 'utf8');
const t = new Date().toLocaleString('zh-CN');
console.log(`[${t}] 已生成 ${meta.length} 个频道：央视 ${meta.filter(m => m.group === '央视').length}，卫视 ${meta.filter(m => m.group === '卫视').length}`);
