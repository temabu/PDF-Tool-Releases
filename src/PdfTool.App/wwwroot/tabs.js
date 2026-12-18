// Merge, Rotate, Watermarks, Multi-File, Attachments, Page Help, Log and About tabs.
// Relies on the helpers declared in app.js (api, run, setFile, files, openPicker, ...).

// ---------- Log ----------
function logLine(text) {
  const t = new Date().toLocaleTimeString();
  $('log-body').textContent += `${t}  ${text}\n`;
}
$('log-clear').onclick = () => { $('log-body').textContent = ''; };
$('log-copy').onclick = () => navigator.clipboard?.writeText($('log-body').textContent);

// ---------- Page help ----------
$('ph-body').textContent = HELP.pages[1];
$('ph-back').onclick = () => showTab(phReturn);

// ---------- Shared widgets ----------
const has = p => (files[p]?.pages || 0) > 0;
const val = id => $(id).value.trim();
const enable = (ids, on) => ids.forEach(id => { $(id).disabled = !on; });
function setWithin(el, on) { el.querySelectorAll('input,select,button').forEach(c => { c.disabled = !on; }); }

// A file input: Select File, X, path, View File, drop zone, "does not exist" warning and page count.
function buildFileBox(host) {
  const p = host.dataset.id, label = host.dataset.label;
  host.innerHTML = `
    <div class="row"><label>${label}</label>
      <button id="${p}-pick" class="fb-pick">Select File</button><button id="${p}-clear" class="x" title="Clear">X</button>
      <input id="${p}-path"><button id="${p}-view">View File</button>
      ${host.dataset.order ? `<label for="${p}-order">Order</label><select id="${p}-order"></select>` : ''}</div>
    <div class="drop" id="${p}-drop">Drop the PDF for ${label.toLowerCase()} here from Explorer</div>
    <div class="warn-text" id="${p}-warn" hidden>Please note: This file does not exist! Please re-select.</div>
    <div class="details">File Details: No. of pages: <strong id="${p}-count">0</strong></div>`;
  files[p] = { pages: 0 };
  $(p + '-pick').onclick = () => openPicker('file', '', path => setFile(p, path));
  $(p + '-clear').onclick = () => setFile(p, '');
  $(p + '-path').onchange = () => setFile(p, val(p + '-path'));
  $(p + '-view').onclick = () => openViewer($(p + '-path').value);
  wireDrop(p);
  $(p + '-drop').hidden = false;
}
qa('.fb').forEach(buildFileBox);
function fileCounts(p) { $(p + '-count').textContent = files[p].pages; $(p + '-view').disabled = !has(p); }

// A folder input (folders cannot be dropped, so these always use the picker).
const folders = {};
function wireFolder(p, onChange, defaultPath = () => '', onClear) {
  folders[p] = { ok: false, pdfs: 0 };
  let requestSeq = 0;
  const set = async path => {
    const request = ++requestSeq;
    $(p + '-path').value = path;
    folders[p] = { ok: false, pdfs: 0 };
    $(p + '-warn').hidden = true;
    if (!path) onClear?.();
    onChange();
    if (path) {
      try {
        const info = await api('/api/dirinfo', 'POST', { path });
        if (request !== requestSeq || $(p + '-path').value !== path) return;
        folders[p] = { ok: true, pdfs: info.pdfs };
      } catch {
        if (request !== requestSeq || $(p + '-path').value !== path) return;
        $(p + '-warn').hidden = false;
      }
    }
    onChange();
  };
  $(p + '-pick').onclick = () => openPicker('dir', $(p + '-path').value || defaultPath(), set);
  $(p + '-clear').onclick = () => set('');
  $(p + '-path').onchange = () => set(val(p + '-path'));
  return set;
}

const MARKS = [
  ['draft', 'DRAFT'], ['review', 'FOR REVIEW'], ['final', 'FINAL'], ['archived', 'ARCHIVED'],
  ['confidential', 'CONFIDENTIAL'], ['mostconfidential', 'MOST CONFIDENTIAL'], ['dontcopy', 'DO NOT COPY'], ['destroy', 'DESTROY'],
  ['approved', 'APPROVED'], ['published', 'PUBLISHED'], ['notfordistribution', 'NOT FOR DISTRIBUTION'],
];
const LANDSCAPE_MARKS = MARKS.map(([id, label]) => [id + '-landscape', label]);
const PPT_MARKS = [['pptdraft', 'DRAFT'], ['pptreview', 'FOR REVIEW'], ['pptfinal', 'FINAL'], ['pptdestroy', 'DESTROY']];
function buildMarks(host) {
  const p = host.dataset.prefix;
  const radios = (list, name) => list.map(([v, t]) => `<label class="check"><input type="radio" name="${name}" value="${v}"> ${t}</label>`).join('');
  const custom = `
    <fieldset class="wm-custom">
      <legend>Custom watermarks</legend>
      <div class="row">
        <label class="check"><input type="radio" name="${p}-mark" value="custom"> Use custom text</label>
        <label class="check"><input type="radio" name="${p}-mark" value="qr"> Current version QR Code.  Create a QR link to the latest version of this document. Place the QR once within the document on a specific page.</label>
      </div>
      <div id="${p}-custom-controls" hidden>
        <label for="${p}-custom-text">Watermark text (up to 300 characters)</label>
        <input id="${p}-custom-text" type="text" maxlength="300" autocomplete="off" placeholder="Enter your watermark text">
        <p class="small">Blue-grey (#607D8B) · 24% opacity · Embedded DejaVu Sans Bold · Transparent background · Centred diagonally · 40° for A4, 28° for 16:9 · PDF 1.4. Longer text is reduced to fit. The first page determines sizing and angle.</p>
      </div>
      <div id="${p}-qr-controls" hidden>
        <div class="row"><label for="${p}-qr-url">URL</label><input id="${p}-qr-url" type="url" placeholder="https://example.com" autocomplete="off"></div>
        <div class="row"><label for="${p}-qr-page">Page</label><input id="${p}-qr-page" class="tiny" type="number" min="1" step="1" value="1"></div>
        <div class="row"><label for="${p}-qr-position">Position</label><select id="${p}-qr-position">
          <option value="top-left">Top left</option><option value="top-right" selected>Top right</option>
          <option value="bottom-left">Bottom left</option><option value="bottom-right">Bottom right</option>
          <option value="centre">Centred</option>
        </select></div>
        <div class="row"><label for="${p}-qr-size">Size</label><select id="${p}-qr-size">
          <option value="small">Small (5%)</option><option value="medium" selected>Medium (10%)</option><option value="large">Large (15%)</option>
        </select></div>
        <p class="small">Square size is based on the shorter page dimension, including a white scanning border. The QR code is always overlaid with a caption beneath it.</p>
        ${p === 'mfw' ? '<p class="small">Applied once to the selected page in each PDF. Files without that page are skipped and reported.</p>' : ''}
      </div>
    </fieldset>`;
  host.innerHTML = `
    <fieldset class="complex"><legend>Select watermark method</legend>
      <label class="check"><input type="radio" name="${p}-method" value="overlay" checked> Overlay - for a PDF with many images.</label>
      <label class="check"><input type="radio" name="${p}-method" value="underlay"> Underlay - for more text based PDF's</label></fieldset>
    <fieldset><legend>Select watermark</legend>
      <div class="marks"><div><strong>Standard watermarks</strong><div class="marks-columns">${radios(MARKS, p + '-mark')}</div></div>
      <div><strong>Landscape watermarks</strong><div class="marks-columns">${radios(LANDSCAPE_MARKS, p + '-mark')}</div></div>
      <div><strong>PowerPoint specific watermarks</strong>${radios(PPT_MARKS, p + '-mark')}</div></div></fieldset>${custom}`;
}
qa('.wm-pick').forEach(buildMarks);
const checked = name => document.querySelector(`[name="${name}"]:checked`)?.value;

function watermarkOptions(p) {
  const mark = checked(p + '-mark');
  return {
    method: checked(p + '-method') || (opt('simple') ? 'overlay' : undefined), mark,
    customText: mark === 'custom' ? val(p + '-custom-text') : null,
    qrUrl: mark === 'qr' ? val(p + '-qr-url') : null,
    qrPage: mark === 'qr' ? Number($(p + '-qr-page').value) : null,
    qrPosition: mark === 'qr' ? val(p + '-qr-position') : null,
    qrSize: mark === 'qr' ? val(p + '-qr-size') : null,
  };
}
function refreshMarks(p, active, maxPage) {
  const options = watermarkOptions(p), custom = options.mark === 'custom', qr = options.mark === 'qr';
  $(p + '-custom-controls').hidden = !custom;
  $(p + '-custom-text').disabled = !active || !custom;
  $(p + '-qr-controls').hidden = !qr;
  setWithin($(p + '-qr-controls'), active && qr);
  let validQrUrl = false;
  if (qr) {
    try {
      const url = new URL(options.qrUrl);
      validQrUrl = ['http:', 'https:'].includes(url.protocol) && !url.username && !url.password;
    } catch (e) {
      if (!(e instanceof TypeError)) throw e;
    }
  }
  return (options.mark === 'qr' || !!options.method) && !!options.mark &&
    (!custom || (options.customText.length > 0 && options.customText.length <= 300 && !/[\u0000-\u001f\u007f-\u009f]/.test(options.customText))) &&
    (!qr || (validQrUrl && Number.isInteger(options.qrPage) && options.qrPage >= 1 &&
      ['top-left', 'top-right', 'bottom-left', 'bottom-right', 'centre'].includes(options.qrPosition) &&
      ['small', 'medium', 'large'].includes(options.qrSize) && (maxPage === undefined || options.qrPage <= maxPage)));
}

// ---------- Merge ----------
const MG = ['mg1', 'mg2', 'mg3', 'mg4', 'mg5'];
const mergeOrders = Object.fromEntries(MG.map((p, i) => [p, i + 1]));
const mgActive = () => MG.slice(0, opt('simple') ? 2 : 5);
function renderOrders() {
  const n = opt('simple') ? 2 : 5;
  if (MG.slice(0, n).some(p => mergeOrders[p] > n))
    MG.forEach((p, i) => mergeOrders[p] = i + 1);
  MG.forEach((p, i) => {
    const sel = $(p + '-order');
    sel.replaceChildren(...Array.from({ length: n }, (_, k) => new Option(k + 1, k + 1)));
    sel.value = i < n ? mergeOrders[p] : '';
  });
}
const setMgFolder = wireFolder('mgf', () => refreshMerge());
function refreshMerge() {
  const folder = $('mg-usefolder').checked;
  for (const p of MG) {
    enable([p + '-pick', p + '-clear', p + '-path', p + '-order'], !folder);
    $(p + '-view').disabled = folder || !has(p);
    fileCounts(p);
  }
  enable(['mgf-pick', 'mgf-clear', 'mgf-path', 'mgf-sub', 'mgf-rev'], folder);
  qa('[name=mgf-order]').forEach(r => r.disabled = !folder);
  const used = mgActive().filter(has).map(p => $(p + '-order').value);
  const clash = !folder && new Set(used).size !== used.length;
  $('mg-clash').hidden = !clash;
  $('mg-go').disabled = folder ? !folders.mgf.ok : !(used.length >= 2 && !clash);
}
for (const p of MG) {
  fileHooks[p] = refreshMerge;
  $(p + '-order').onchange = () => {
    const next = Number($(p + '-order').value), previous = mergeOrders[p];
    const other = MG.find(id => id !== p && mergeOrders[id] === next);
    mergeOrders[p] = next;
    if (other) mergeOrders[other] = previous;
    renderOrders(); refreshMerge();
  };
}
$('mg-usefolder').onchange = refreshMerge;
$('mg-go').onclick = () => {
  if ($('mg-usefolder').checked)
    return run('/api/merge-folder', { folder: val('mgf-path'), recursive: $('mgf-sub').checked, orderBy: checked('mgf-order'), reverse: $('mgf-rev').checked }, $('mg-go'));
  const list = mgActive().filter(has).sort((a, b) => $(a + '-order').value - $(b + '-order').value).map(p => $(p + '-path').value);
  run('/api/merge', { files: list }, $('mg-go'));
};

// ---------- Rotate ----------
function refreshRotate() {
  const f = has('rt');
  enable(['rt-clear', 'rt-all', 'rt-angle'], f);
  $('rt-pages').disabled = !f || $('rt-all').checked;
  if ($('rt-all').checked) $('rt-pages').value = '';
  fileCounts('rt');
  qa('.rt-max').forEach(e => e.textContent = files.rt.pages);
  $('rt-go').disabled = !(f && $('rt-angle').value && ($('rt-all').checked || val('rt-pages')));
  if (typeof refreshPageSelectors === 'function') refreshPageSelectors();
}
fileHooks.rt = refreshRotate;
fileClearHooks.rt = () => resetControls($('panel-rotate'));
['rt-all', 'rt-angle'].forEach(id => $(id).onchange = refreshRotate);
$('rt-pages').oninput = refreshRotate;
$('rt-go').onclick = () => run('/api/rotate', {
  path: $('rt-path').value, pages: $('rt-pages').value, allPages: $('rt-all').checked, angle: Number($('rt-angle').value), retain: opt('retain'),
}, $('rt-go'));
qa('#panel-rotate .q').forEach(b => b.disabled = false);

// ---------- Watermarks ----------
function refreshWm() {
  fileCounts('wm');
  $('wm-clear').disabled = !has('wm');
  $('wm-qr-page').max = files.wm.pages || 1;
  const valid = refreshMarks('wm', true, files.wm.pages);
  $('wm-go').disabled = !(has('wm') && valid);
}
fileHooks.wm = refreshWm;
fileClearHooks.wm = () => resetControls($('panel-wm'));
qa('#panel-wm input[type=radio]').forEach(r => r.onchange = refreshWm);
$('wm-custom-text').oninput = refreshWm;
['wm-qr-url', 'wm-qr-page', 'wm-qr-position', 'wm-qr-size'].forEach(id => $(id).oninput = refreshWm);
$('wm-go').onclick = () => run('/api/watermark', {
  path: $('wm-path').value, ...watermarkOptions('wm'), retain: opt('retain'),
}, $('wm-go'));

// ---------- Multi-File ----------
function resetMultiFile() {
  resetControls($('panel-mf'));
  files.mfs.pages = 0;
  folders.mfo = { ok: false, pdfs: 0 };
  ['mfs', 'mfo'].forEach(p => $(p + '-warn').hidden = true);
}
const setMf = wireFolder('mf', () => refreshMf(), () => $('s-source').value, resetMultiFile);
const setMfo = wireFolder('mfo', () => refreshMf());
function refreshMf() {
  const act = checked('mf-act'), over = $('mf-over').checked;
  // Output folder, root and rename only apply when originals are kept.
  enable(['mfo-pick', 'mfo-clear', 'mfo-path', 'mf-root', 'mf-ren'], !over);
  if (over) { $('mf-root').checked = false; $('mf-ren').checked = false; }
  const ren = $('mf-ren').checked && !over;
  enable(['mf-rpre', 'mf-rsuf', 'mf-rtext'], ren);
  setWithin($('mf-insert'), act === 'insert');
  setWithin($('mf-wm'), act === 'watermark');
  const loc = checked('mf-loc');
  $('mf-pageno').disabled = act !== 'insert' || !['before', 'after'].includes(loc);
  $('mf-asis').disabled = act !== 'insert';
  fileCounts('mfs');
  $('mfs-clear').disabled = act !== 'insert';
  $('mfs-view').disabled = act !== 'insert' || !has('mfs');
  const n = parseInt($('mf-pageno').value, 10);
  const insertOk = act === 'insert' && has('mfs') && (!['before', 'after'].includes(loc) || n >= 1);
  const validMark = refreshMarks('mfw', act === 'watermark');
  const wmOk = act === 'watermark' && validMark;
  $('mf-go').disabled = !(folders.mf.ok && (insertOk || wmOk));
  if (typeof refreshPageSelectors === 'function') refreshPageSelectors();
}
fileHooks.mfs = () => {
  if (!val('mfs-path') && checked('mf-act') === 'insert')
    document.querySelector('[name="mf-act"][value="insert"]').checked = false;
  refreshMf();
};
$('mfs-path').oninput = () => {
  files.mfs.pages = 0;
  fileHooks.mfs();
};
qa('#panel-mf input[type=radio],#panel-mf input[type=checkbox]').forEach(e => e.onchange = refreshMf);
document.querySelector('[name="mf-act"][value="insert"]').onchange = () => {
  qa('[name=mfw-mark]').forEach(r => r.checked = false);
  refreshMf();
};
$('mf-pageno').oninput = refreshMf;
['mfw-custom-text', 'mfw-qr-url', 'mfw-qr-page', 'mfw-qr-position', 'mfw-qr-size'].forEach(id => $(id).oninput = refreshMf);
$('mf-go').onclick = () => {
  const act = checked('mf-act'), over = $('mf-over').checked;
  if (over && !confirm('The original files in the folder will be replaced. Continue?')) return;
  const n = parseInt($('mf-pageno').value, 10);
  run('/api/multifile', {
    folder: val('mf-path'), recursive: $('mf-sub').checked, overwrite: over, outputFolder: val('mfo-path'), useAsRoot: $('mf-root').checked,
    rename: $('mf-ren').checked, renameMode: checked('mf-rm'), renameText: $('mf-rtext').value.trim(),
    action: act, source: act === 'insert' ? $('mfs-path').value : null, pages: $('mf-pages').value, asIs: $('mf-asis').checked,
    location: checked('mf-loc'), pageNo: Number.isNaN(n) ? null : n,
    ...watermarkOptions('mfw'), retain: opt('retain'),
  }, $('mf-go'));
};

// ---------- Attachments ----------
const setAtf = wireFolder('atf', () => refreshAt());
const atNames = () => [...$('at-list').selectedOptions].map(o => o.value);
function refreshAt() {
  const f = has('at'), n = $('at-list').options.length, remove = $('at-remove').checked;
  fileCounts('at'); $('at-clear').disabled = !f;
  $('at-n').textContent = n;
  $('at-remove').disabled = !f || n === 0;
  if ($('at-remove').disabled) $('at-remove').checked = false;
  $('at-list').disabled = n === 0;
  $('at-extract').disabled = atNames().length === 0;
  enable(['atf-pick', 'atf-clear', 'atf-path'], f && !remove);
  $('atf-n').textContent = folders.atf.pdfs;
  $('at-go').disabled = !f || (remove ? atNames().length === 0 : !(folders.atf.ok && folders.atf.pdfs > 0));
}
fileHooks.at = async () => {
  $('at-list').replaceChildren();
  if (has('at')) {
    try { (await api('/api/attachments', 'POST', { path: $('at-path').value })).names.forEach(n => $('at-list').add(new Option(n, n))); }
    catch (e) { showMsg('error', e.message); }
  }
  refreshAt();
};
$('at-remove').onchange = refreshAt;
$('at-list').onchange = refreshAt;
$('at-extract').onclick = () => run('/api/attachments/extract', { path: $('at-path').value, names: atNames() }, $('at-extract'));
$('at-go').onclick = () => run('/api/attachments/run', {
  path: $('at-path').value, remove: $('at-remove').checked, names: atNames(), folder: val('atf-path'),
}, $('at-go'));

// ---------- Simple mode and start-up ----------
function tabsSimple(simple) {
  if (!$('mg1-path')) return;
  renderOrders();
  if (simple) {
    for (const p of MG.slice(2)) if (has(p)) setFile(p, '');
    $('mf-over').checked = false; $('mf-root').checked = false;
    $('mf-pages').value = ''; $('mf-asis').checked = false; $('mf-pageno').value = '';
    if (['before', 'after'].includes(checked('mf-loc'))) document.querySelector('[name=mf-loc][value=end]').checked = true;
    for (const prefix of ['wm', 'mfw']) document.querySelector(`[name=${prefix}-method][value=overlay]`).checked = true;
    if (/^pptdraft|^pptreview|^pptfinal|^pptdestroy/.test(checked('wm-mark') || '')) document.querySelector('[name=wm-mark]:checked').checked = false;
    if (/^ppt/.test(checked('mfw-mark') || '')) document.querySelector('[name=mfw-mark]:checked').checked = false;
  }
  refreshAll();
}
function refreshAll() {
  refresh(); refreshMerge(); refreshRotate(); refreshWm(); refreshMf(); refreshAt();
}
applySimple();
refreshAll();
showTab('settings');
showStartupDialogs().catch(e => showMsg('error', `Unable to check application updates: ${e.message}`));
