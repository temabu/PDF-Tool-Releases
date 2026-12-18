const $ = id => document.getElementById(id);
const qa = sel => [...document.querySelectorAll(sel)];

async function api(url, method = 'GET', body) {
  const res = await fetch(url, {
    method,
    cache: 'no-store',
    headers: method === 'GET' ? {} : { 'Content-Type': 'application/json', 'X-PdfTool': '1' },
    body: body ? JSON.stringify(body) : undefined,
  });
  const data = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(data.error || `Request failed (${res.status})`);
  return data;
}

// ---------- Messages and help ----------
const KINDS = {
  info:  { title: 'Information Only', color: 'green',  icon: '💡' },
  warn:  { title: 'Warning!',         color: 'orange', icon: '⚠' },
  error: { title: 'Error!',           color: 'red',    icon: '⛔' },
  done:  { title: 'Update',           color: 'blue',   icon: '✔' },
};
function showMsg(kind, text, showFolder = false) {
  $('msg').dataset.kind = kind;
  const k = KINDS[kind];
  $('msg-title').textContent = k.title;
  $('msg-icon').textContent = k.icon; $('msg-icon').style.color = k.color;
  $('msg-body').textContent = text;
  $('msg-folder').hidden = !showFolder;
  $('msg').showModal();
}
$('msg-close').onclick = () => $('msg').close();
$('msg-folder').onclick = () => api('/api/open-output', 'POST').catch(e => showMsg('error', e.message));

const HELP = {
  merge: ['Merge Files', 'Here you have one simple and one advanced option:\n\n1. Where you can select up to 5 files which can be merged into a single file in a a particular order that you choose.\n\n2. Where you can select a folder of PDF files (and optionally all subfolders) which can all be merged into a single file based on a particular sort order using file attributes.\n\nNB: With many files, the opportunity for errors is higher, but if they are only warnings, then the job may still complete successfully.\n\nGood luck!'],
  rotate: ['Rotate Pages in a File', 'Here you have one simple option:\n\n1. Where you can select a file where you can then select individual pages to rotate.\n\nThe rotation is angle is always calculated clockwise, so 90 will rotate the page 90 degrees clockwise.\n\nTo rotate a page 90 degrees anticlockwise, choose 270 as the angle.\n\nGood luck!'],
  watermark: ['Watermarks and QR', 'Select a file and apply a standard or custom text watermark to all pages, or add a QR code to one selected page.\n\nFor a QR code, enter an HTTP or HTTPS URL and choose the page, position and size. The square size is a percentage of the shorter page dimension, including its white scanning border. QR codes are always overlaid.\n\nFor text watermarks, the overlay option is suitable for documents with many images, since an underlay may be hidden. For documents with mostly text and no background, underlay may be preferable.\n\nFor PowerPoint files, use a landscape watermark and ensure the PowerPoint template has no solid background.'],
  multifile: ['Multi-File Options (Advanced)', 'With multi-file operating on one or more folders, care must be taken.\n\nOn the merge tab, you may combine multiple files into a single compound file based on attribute order.\n\n1. Here you can insert one or more pages into multiple files in a folder structure.  If you choose to insert somewhere in the middle of a document, those files with fewer pages than the target will be skipped.\n\n2. Apply a standard or custom text watermark to all pages of each PDF, or add a QR code once to the selected page in each PDF. Custom text is sized for each file. QR codes are always overlaid; files without the selected page are skipped and reported.\n\nGood luck!'],
  attachment: ['Attachments', 'Here you have one simple option:\n\n1. Where you can select a folder of PDF files which you wish to insert into another PDF as attachments. This allows the reader of this PDF to ensure they have access to embedded files.\n\nWhen creating PDF files (either Save As or Print To) then any files that have been embedded as objects will not be accessible to the reader.\n\nBy adding these embedded files as attachments, you can ensure that the reader has access to these files.\n\nGood luck!'],
  settings: ['Welcome to the PDF Tool!',
    'Choose the default source and output folders for processing files. Both default to your Documents folder and can be changed as needed.\n\nQPDF is bundled with PDF Tool, so you normally do not need to configure it. To use another version, set QPDF Folder to the folder containing qpdf.exe. If the configured executable cannot be found, the bundled version is used.'],
  insert: ['Insert and Extract Tab',
    'Here you have two options:\n1. Where you can select a single file and choose to extract individual pages as a combined file, or as individual pages. You may also optionally copy the source PDF with the selected pages removed.\n2. Where you can select a second file, and select pages from that file to insert into the first file at the start, end or after a specific page. You may also, optionally, copy the second source file with those pages removed.\nGood luck!'],
  pages: ['Specifying pages',
    'Separate items with commas.\n\n1,3,5      individual pages\n2-6        a range of pages\n z         the last page (e.g. 10-z)\n r2        the 2nd page from the end (r1 = last page)\n6-2        a descending range (reverses the order)\nodd / even every odd or even page (also 1-10:odd, 1-10:even)\n\n"Use as-is" passes what you typed straight to QPDF (after it has been checked). "All pages" selects every page and extracts each as its own file.'],
};
qa('[data-help]').forEach(b => b.onclick = () => {
  const [t, body] = HELP[b.dataset.help];
  $('help-title').textContent = t; $('help-body').textContent = body;
  $('help-body').style.whiteSpace = 'pre-wrap';
  if (b.dataset.help === 'pages') $('help-body').style.fontFamily = 'Consolas, monospace';
  else $('help-body').style.fontFamily = '';
  $('help').showModal();
});
$('help-close').onclick = () => $('help').close();

const changelog = $('changelog');
$('changelog-open').onclick = async () => {
  $('changelog-open').disabled = true;
  try {
    const { text } = await api('/api/changelog');
    $('changelog-body').textContent = text;
    changelog.showModal();
    $('changelog-body').scrollTop = 0;
  } catch (e) {
    showMsg('error', `Unable to load changelog: ${e.message}`);
  } finally {
    $('changelog-open').disabled = false;
  }
};
$('changelog-close').onclick = () => changelog.close();
changelog.addEventListener('close', () => $('changelog-open').focus());
changelog.addEventListener('keydown', event => {
  if (event.key === 'Escape') { event.preventDefault(); changelog.close(); }
});

// ---------- First-run introduction ----------
const welcome = $('welcome');
$('welcome-open').onclick = () => welcome.showModal();
$('welcome-close').onclick = () => welcome.close();
welcome.addEventListener('close', () => localStorage.setItem('pdftool.welcomeSeen', 'true'));
const buildNotice = $('build-notice');
$('build-notice-close').onclick = () => buildNotice.close();
buildNotice.addEventListener('close', () => {
  if (localStorage.getItem('pdftool.welcomeSeen') !== 'true') welcome.showModal();
});
async function showStartupDialogs() {
  const settings = await api('/api/settings');
  if (localStorage.getItem('pdftool.buildSeen') !== settings.buildId) {
    localStorage.setItem('pdftool.buildSeen', settings.buildId);
    buildNotice.showModal();
  } else if (localStorage.getItem('pdftool.welcomeSeen') !== 'true') welcome.showModal();
}

// ---------- Tabs ----------
const STATIC_TABS = ['settings', 'insert', 'merge', 'rotate', 'wm', 'mf', 'at', 'ph', 'log', 'about'];
const tabs = [...STATIC_TABS];
const onShow = {};
let current = 'settings', lastStatic = 'settings', phReturn = 'settings';
function showTab(name) {
  if (name === 'ph' && current !== 'ph') phReturn = current;
  current = name;
  if (STATIC_TABS.includes(name)) lastStatic = name;
  for (const t of tabs) {
    $('tab-' + t).setAttribute('aria-selected', String(t === name));
    $('panel-' + t).hidden = t !== name;
  }
  updateFsel();
  if (name === 'settings') loadSettings().catch(e => {
    $('s-status').className = 'err'; $('s-status').textContent = `Unable to load settings: ${e.message}`;
  }); else loadCounters();
  onShow[name]?.();
}
for (const t of STATIC_TABS) $('tab-' + t).onclick = () => showTab(t);
// PDFs open in an extra tab inside this window.
let viewerSeq = 0;
const pdfViewTabs = new Map();
function refreshResetTabs() {
  qa('.reset-tabs').forEach(button => button.disabled = pdfViewTabs.size === 0);
}
for (const name of STATIC_TABS) {
  const panel = $('panel-' + name);
  let titlebar = panel.querySelector('.titlebar');
  if (!titlebar) {
    titlebar = document.createElement('div'); titlebar.className = 'titlebar';
    const heading = panel.querySelector('h1,h2');
    heading.before(titlebar); titlebar.append(heading);
  }
  const actions = document.createElement('div'); actions.className = 'title-actions';
  const reset = document.createElement('button');
  reset.className = 'reset-tabs'; reset.textContent = 'Reset Tabs'; reset.disabled = true;
  reset.onclick = () => [...pdfViewTabs.values()].forEach(view => view.close());
  actions.append(reset);
  const help = titlebar.querySelector('.help');
  if (help) actions.append(help);
  titlebar.append(actions);
}
function openViewer(path) {
  const file = path.split(/[\\/]/).pop();
  const view = openViewTab(file, '/api/file?path=' + encodeURIComponent(path));
  pdfViewTabs.set(view.id, view);
  refreshResetTabs();
  return view;
}
function openViewTab(title, url, returnTab, onClose) {
  const id = 'v' + (++viewerSeq);
  const tab = document.createElement('button');
  tab.id = 'tab-' + id; tab.setAttribute('role', 'tab'); tab.className = 'closable';
  tab.append(document.createTextNode(title));
  const cx = document.createElement('span'); cx.className = 'cx'; cx.textContent = '✕'; cx.title = 'Close';
  tab.append(cx);
  const panel = document.createElement('div');
  panel.id = 'panel-' + id; panel.setAttribute('role', 'tabpanel');
  const frame = document.createElement('iframe'); frame.title = title;
  frame.src = url;
  panel.append(frame);
  $('viewer-tabs').append(tab); $('viewer-panels').append(panel);
  tabs.push(id);
  const close = () => {
    if (!tabs.includes(id)) return;
    tab.remove(); panel.remove(); tabs.splice(tabs.indexOf(id), 1);
    pdfViewTabs.delete(id); refreshResetTabs();
    onClose?.(); showTab(returnTab || lastStatic);
  };
  tab.onclick = e => {
    if (e.target === cx) {
      close();
    } else showTab(id);
  };
  showTab(id);
  return { id, frame, close };
}
// ---------- Options (kept in this browser) ----------
const OPTS = { grid: ['opt-grid', false], simple: ['opt-simple', true], retain: ['opt-retain', true] };
function opt(name) {
  const v = localStorage.getItem('pdftool.' + name);
  return v === null ? OPTS[name][1] : v === 'true';
}
for (const [name, [id]] of Object.entries(OPTS)) {
  $(id).checked = opt(name);
  $(id).onchange = () => {
    localStorage.setItem('pdftool.' + name, $(id).checked);
    if (name === 'simple') applySimple();
  };
}
function applySimple() {
  const simple = opt('simple');
  document.body.classList.toggle('simple', simple);
  if (typeof tabsSimple === 'function') tabsSimple(simple);
  if (simple) {
    // Hidden choices fall back to their defaults.
    $('f1-name').value = $('f2-name').value = '';
    $('f1-asis').checked = $('f2-asis').checked = false;
    $('rl-leave').checked = $('ac-leave').checked = true;
    $('f2-all').checked = false; $('f2-pageno').value = '';
    if (['before', 'after'].includes(loc())) document.querySelector('[name=loc][value=end]').checked = true;
  }
}

// ---------- Picker (server-side: browsers never expose real file paths) ----------
let pickCb, pickMode, pickPath, gridFiles = [];
async function openPicker(mode, start, cb) {
  pickMode = mode; pickCb = cb;
  const grid = mode === 'file' && opt('grid');
  $('pk-title').textContent = mode === 'file' ? 'Select a PDF' : 'Select a folder';
  $('pk-choose').hidden = mode === 'file';
  $('pk-filter-row').hidden = !grid;
  $('pk-filter').value = '';
  if (grid) await loadGrid(); else await listDir(start);
  $('picker').showModal();
}
async function loadGrid() {
  try {
    const d = await api('/api/pdfs');
    gridFiles = d.files;
    $('pk-path').textContent = `All PDF files under ${d.root}` + (gridFiles.length >= 5000 ? ' (first 5000)' : '');
    renderGrid();
  } catch (e) { $('pk-path').textContent = e.message; }
}
function renderGrid() {
  const f = $('pk-filter').value.toLowerCase();
  const ul = $('pk-list'); ul.replaceChildren();
  const browseItem = document.createElement('li'), browseButton = document.createElement('button');
  browseButton.textContent = 'Browse folders (including parent folders)';
  browseButton.onclick = () => {
    $('pk-filter-row').hidden = true;
    listDir('');
  };
  browseItem.append(browseButton); ul.append(browseItem);
  for (const x of gridFiles.filter(x => x.rel.toLowerCase().includes(f))) {
    const li = document.createElement('li'), b = document.createElement('button');
    b.textContent = '📄 ' + x.rel; b.onclick = () => { $('picker').close(); pickCb(x.path); };
    li.append(b); ul.append(li);
  }
}
$('pk-filter').oninput = renderGrid;
async function listDir(path) {
  try {
    const d = await api(`/api/browse?mode=${pickMode}&path=${encodeURIComponent(path || '')}`);
    pickPath = d.path;
    $('pk-path').textContent = d.path || 'Drives';
    const ul = $('pk-list'); ul.replaceChildren();
    const add = (label, fn) => {
      const li = document.createElement('li'), b = document.createElement('button');
      b.textContent = label; b.onclick = fn; li.append(b); ul.append(li);
    };
    if (d.path && d.parent) add('⬆ ..', () => listDir(d.parent));
    else if (d.path && pickMode !== 'file') add('⬆ Drives', () => listDir(''));
    const join = n => d.path ? d.path.replace(/[\\/]+$/, '') + '\\' + n : n;
    for (const n of d.dirs) add('📁 ' + n, () => listDir(join(n)));
    for (const n of d.files) add('📄 ' + n, () => { $('picker').close(); pickCb(join(n)); });
  } catch (e) { $('pk-path').textContent = e.message; }
}
$('pk-choose').onclick = () => { if (pickPath) { $('picker').close(); pickCb(pickPath); } };
$('pk-cancel').onclick = () => $('picker').close();

// ---------- Settings ----------
async function loadSettings() {
  const s = await api('/api/settings');
  $('s-qpdf').value = s.qpdf_path || (s.qpdfFound ? s.qpdfExe.replace(/[\\/][^\\/]+$/, '') : '');
  $('s-source').value = s.source_path || s.sourceRoot;
  $('s-output').value = s.output_path || s.outputRoot;
  $('s-qpdf-msg').hidden = s.qpdfFound;
  $('s-source-msg').hidden = !s.source_path || s.sourceExists;
  $('s-output-msg').hidden = !s.output_path || s.outputExists;
  if ($('s-status').className === 'err') $('s-status').textContent = '';
}
qa('[data-pick]').forEach(b => b.onclick = () => {
  const inp = $(b.dataset.pick);
  openPicker('dir', inp.value, p => inp.value = p);
});
$('s-save').onclick = async () => {
  try {
    await api('/api/settings', 'PUT', { qpdf_path: $('s-qpdf').value, source_path: $('s-source').value, output_path: $('s-output').value });
    $('s-status').className = 'okc'; $('s-status').textContent = 'Settings saved.';
    await loadSettings();
  } catch (e) { $('s-status').className = 'err'; $('s-status').textContent = e.message; }
};
async function loadCounters() {
  try {
    const s = await api('/api/settings'), c = s.counters || {};
    const set = (id, v) => { const e = $(id); if (e) e.textContent = Number(v || 0); };
    set('jobs1', s.extracts); set('jobs2', s.copies); set('jobs-mg', c.merges); set('jobs-rt', c.rotates);
    set('jobs-wm', c.watermarks); set('jobs-mfi', c.multifileinsert); set('jobs-mfw', c.multifilewatermark); set('jobs-mfqr', c.multifileqr); set('jobs-at', c.attachments);
  } catch { }
}
// ---------- Insert & Extract ----------
const files = { f1: { pages: 0 }, f2: { pages: 0 } };
const mode = () => document.querySelector('[name=action]:checked')?.value;
const loc = () => document.querySelector('[name=loc]:checked')?.value;
const setEn = (ids, on) => ids.forEach(id => $(id).disabled = !on);

const F1_IDS = ['f1-pick', 'f1-clear', 'f1-path', 'f1-view'];
const EX_IDS = ['f1-pages', 'f1-all', 'f1-asis', 'f1-name', 'f1-sep', 'rl-leave', 'rl-remove', 'go1'];
const CP_IDS = ['f2-pick', 'f2-clear', 'f2-path', 'f2-view', 'f2-pages', 'f2-all', 'f2-asis', 'f2-pageno', 'f2-name', 'ac-leave', 'ac-remove'];

function refresh() {
  const m = mode(), has1 = files.f1.pages > 0;
  setEn(F1_IDS, !!m);
  setEn(EX_IDS, m === 'extract' && has1);
  setEn(CP_IDS, m === 'copy');
  $('go2').disabled = !(m === 'copy' && has1 && files.f2.pages > 0 && loc());
  qa('[name=loc]').forEach(r => r.disabled = m !== 'copy');
  qa('.q').forEach(b => b.disabled = !m);
  updateFsel();
  $('f1-view').disabled = !has1; $('f2-view').disabled = !(files.f2.pages > 0);
  if (m === 'extract' && has1) allPagesState('f1');
  if (m === 'copy') allPagesState('f2');
  qa('.f1-count').forEach(e => e.textContent = files.f1.pages);
  qa('.f1-max').forEach(e => e.textContent = files.f1.pages);
  $('f2-count').textContent = $('f2-max').textContent = files.f2.pages;
  if (typeof refreshPageSelectors === 'function') refreshPageSelectors();
}
// "All pages" locks the page box and "Use as-is".
function allPagesState(p) {
  const all = $(p + '-all').checked;
  $(p + '-pages').disabled = all; $(p + '-asis').disabled = all;
  if (all) { $(p + '-pages').value = ''; $(p + '-asis').checked = false; }
}
$('f1-all').onchange = () => { if ($('f1-all').checked) $('f1-sep').checked = true; allPagesState('f1'); };
$('f1-sep').onchange = () => { if (!$('f1-sep').checked) { $('f1-all').checked = false; allPagesState('f1'); } };
$('f2-all').onchange = () => allPagesState('f2');
qa('[name=loc]').forEach(r => r.onchange = refresh);

qa('[name=action]').forEach(r => r.onchange = () => {
  // Switching action resets the tab to its defaults, as the original does.
  for (const id of ['f1-path', 'f2-path', 'f1-pages', 'f2-pages', 'f2-pageno', 'f1-name', 'f2-name']) $(id).value = '';
  for (const id of ['f1-sep', 'f1-all', 'f2-all', 'f1-asis', 'f2-asis']) $(id).checked = false;
  $('rl-leave').checked = $('ac-leave').checked = true;
  document.querySelector('[name=loc][value=end]').checked = true;
  files.f1.pages = files.f2.pages = 0;
  ['f1', 'f2'].forEach(p => $(p + '-warn').hidden = true);
  refresh();
});

const fileHooks = {};
const fileClearHooks = {};
const fileRequests = {};
function resetControls(container) {
  container.querySelectorAll('input,select').forEach(control => {
    if (control.type === 'radio' || control.type === 'checkbox') control.checked = false;
    else control.value = '';
  });
}
fileClearHooks.f1 = () => resetControls($('blk-extract'));
fileClearHooks.f2 = () => resetControls($('blk-copy'));
async function setFile(p, path) {
  const request = fileRequests[p] = (fileRequests[p] || 0) + 1;
  files[p] ??= { pages: 0 };
  $(p + '-path').value = path;
  $(p + '-warn').hidden = true;
  files[p].pages = 0;
  if (!path) fileClearHooks[p]?.();
  (fileHooks[p] || refresh)();
  if (path) {
    try {
      const info = await api('/api/pdfinfo', 'POST', { path });
      if (fileRequests[p] !== request || $(p + '-path').value !== path) return;
      files[p].pages = info.pages;
    } catch {
      if (fileRequests[p] !== request || $(p + '-path').value !== path) return;
      $(p + '-warn').hidden = false;
    }
  }
  (fileHooks[p] || refresh)();
}
for (const p of ['f1', 'f2']) {
  $(p + '-pick').onclick = () => openPicker('file', '', path => setFile(p, path));
  $(p + '-clear').onclick = () => setFile(p, '');
  $(p + '-path').onchange = () => setFile(p, $(p + '-path').value.trim());
  $(p + '-view').onclick = () => openViewer($(p + '-path').value);
}

async function run(url, body, btn) {
  btn.disabled = true;
  try {
    const r = await api(url, 'POST', body);
    const text = (r.warning ? 'Completed with warnings - please check the file(s) for completeness.\n\n' : 'Processing has completed!\n\n') +
      r.files.join('\n') + `\n\nOutput folder: ${r.outputFolder}` + (r.messages.length ? '\n\n' + r.messages.join('\n') : '');
    showMsg(r.warning ? 'warn' : 'done', text, true);
    if (r.logEntries?.length) r.logEntries.forEach(entry => logLine(`: ${entry}`));
    else logLine(`: ${r.files.join(', ')}`);
    loadCounters();
  } catch (e) { logLine(`: ERROR ${e.message}`); showMsg('error', e.message); }
  finally { refreshAll(); }
}

$('go1').onclick = () => {
  if (!$('f1-path').value) return showMsg('error', 'Oh dear! The file 1 selection has not been made!');
  if (!$('f1-all').checked && !$('f1-pages').value.trim()) return showMsg('error', 'Oh dear! The page selection has not been made!');
  run('/api/extract', {
    path: $('f1-path').value, pages: $('f1-pages').value, allPages: $('f1-all').checked, asIs: $('f1-asis').checked,
    separate: $('f1-sep').checked, removeCopy: $('rl-remove').checked, name: $('f1-name').value,
  }, $('go1'));
};

$('go2').onclick = () => {
  if (!$('f2-path').value) return showMsg('error', 'Oh dear! The file 2 selection has not been made!');
  if (!$('f1-path').value) return showMsg('error', 'Oh dear! The file 1 selection has not been made!');
  const l = loc();
  const n = parseInt($('f2-pageno').value, 10);
  if ((l === 'before' || l === 'after') && !(n >= 2))
    return showMsg('error', 'Please add a page number (less than the file 1 filesize and larger than 1) as to where to insert the copied pages!');
  run('/api/insert', {
    file1: $('f1-path').value, file2: $('f2-path').value, pages: $('f2-pages').value, allPages: $('f2-all').checked,
    asIs: $('f2-asis').checked, location: l, pageNo: Number.isNaN(n) ? null : n, removeCopy: $('ac-remove').checked, name: $('f2-name').value,
  }, $('go2'));
};

// ---------- Drag and drop file selection ----------
const fsel = () => document.querySelector('[name=fsel]:checked').value;
// Drag and drop is only offered once an action is chosen on Insert & Extract; other tabs always offer it.
function updateFsel() {
  const locked = current === 'insert' && !mode();
  qa('[name=fsel]').forEach(r => r.disabled = locked);
  document.body.classList.toggle('fdrop', fsel() === 'drop' && !locked);
}
function applyFsel() {
  $('f2-drop').classList.toggle('off', mode() !== 'copy');
  updateFsel();
}
qa('[name=fsel]').forEach(r => r.onchange = applyFsel);
qa('[name=action]').forEach(r => r.addEventListener('change', applyFsel));
qa('.drop').forEach(z => z.hidden = false);
function wireDrop(p) {
  const z = $(p + '-drop');
  z.ondragover = e => { e.preventDefault(); z.classList.add('over'); };
  z.ondragleave = () => z.classList.remove('over');
  z.ondrop = async e => {
    e.preventDefault(); z.classList.remove('over');
    const f = e.dataTransfer.files[0];
    if (!f) return;
    if (!/\.pdf$/i.test(f.name)) return showMsg('error', 'Please drop a PDF file.');
    try {
      const hit = await api(`/api/resolve?name=${encodeURIComponent(f.name)}&size=${f.size}&modified=${f.lastModified}`);
      if (hit.path) return await setFile(p, hit.path);
      const res = await fetch('/api/upload?name=' + encodeURIComponent(f.name), { method: 'POST', headers: { 'X-PdfTool': '1' }, body: f });
      const d = await res.json();
      if (!res.ok) throw new Error(d.error);
      await setFile(p, d.path);
    } catch (err) { showMsg('error', err.message); }
  };
}
for (const p of ['f1', 'f2']) wireDrop(p);// Stop the window navigating to a PDF dropped outside a drop zone.
window.addEventListener('dragover', e => e.preventDefault());
window.addEventListener('drop', e => e.preventDefault());


