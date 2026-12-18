import { loadPdfDocument, renderPageToCanvas } from './pdfjs-renderer.js';

const element = id => document.getElementById(id);
const presetInputs = [...document.querySelectorAll('[data-selection]')];
const selectedPages = new Set();
const zoomDialog = element('zoomDialog');
let context;
let totalPages = 0;
let pdfDocument;
let completed = 0;
let failed = 0;
let returning = false;
let zoomSource;
let zoomAnimation;
let zoomClosing = false;
let zoomRenderId = 0;

function setStatus(text, error = false) {
  element('status').textContent = text;
  element('status').classList.toggle('err', error);
}

function matchesPreset(page, preset) {
  return preset === 'all' || (preset === 'odd' && page % 2 === 1) || (preset === 'even' && page % 2 === 0);
}

function toQpdfSelection() {
  const pages = [...selectedPages].sort((a, b) => a - b);
  if (!pages.length) return '';
  if (pages.length === totalPages) return '1-z';
  if (pages.length === Math.ceil(totalPages / 2) && pages.every((p, i) => p === i * 2 + 1)) return '1-z:odd';
  if (pages.length === Math.floor(totalPages / 2) && pages.every((p, i) => p === i * 2 + 2)) return '1-z:even';
  const ranges = [];
  let start = pages[0], end = start;
  for (const page of pages.slice(1)) {
    if (page === end + 1) end = page;
    else {
      ranges.push(start === end ? String(start) : `${start}-${end}`);
      start = end = page;
    }
  }
  ranges.push(start === end ? String(start) : `${start}-${end}`);
  return ranges.join(',');
}

function syncSelection(preferred) {
  document.querySelectorAll('.page-card').forEach(card => {
    const selected = selectedPages.has(Number(card.dataset.page));
    card.classList.toggle('selected', selected);
    card.querySelector('input').checked = selected;
  });
  const matching = presetInputs.filter(input =>
    Array.from({ length: totalPages }, (_, i) => i + 1).every(page =>
      selectedPages.has(page) === matchesPreset(page, input.dataset.selection)));
  const active = matching.find(input => input.dataset.selection === preferred) ||
    matching.find(input => ['none', 'all'].includes(input.dataset.selection)) || matching[0];
  presetInputs.forEach(input => input.checked = input === active);
  const pages = toQpdfSelection();
  element('qpdfPages').value = pages;
  element('copySelection').disabled = returning || !pages;
  setStatus(`QPDF selection: ${pages || 'None (no pages selected)'}`);
}

presetInputs.forEach(input => input.onchange = () => {
  const preset = input.checked ? input.dataset.selection : 'none';
  selectedPages.clear();
  for (let page = 1; page <= totalPages; page++) if (matchesPreset(page, preset)) selectedPages.add(page);
  syncSelection(preset);
});

for (const id of ['landscape', 'shrink']) element(id).onchange = () => {
  const grid = document.querySelector('.selector-grid');
  grid?.classList.toggle(id === 'shrink' ? 'shrunk' : 'landscape', element(id).checked);
};

function updateProgress() {
  element('pageProgress').value = completed;
  element('progressText').textContent =
    `${completed === totalPages ? 'Finished' : 'Creating previews'}: ${completed}/${totalPages} (${Math.round(completed / totalPages * 100)}%) - ${completed - failed} loaded, ${failed} failed`;
}

function createGallery() {
  const grid = document.createElement('div');
  grid.className = 'selector-grid';
  grid.classList.toggle('landscape', element('landscape').checked);
  grid.classList.toggle('shrunk', element('shrink').checked);
  const pending = [];
  const loadNext = () => pending.shift()?.();
  for (let page = 1; page <= totalPages; page++) {
    const card = document.createElement('div');
    card.className = 'page-card';
    card.dataset.page = page;
    const thumbnail = document.createElement('div');
    thumbnail.className = 'thumbnail';
    thumbnail.tabIndex = 0;
    thumbnail.setAttribute('role', 'button');
    thumbnail.setAttribute('aria-label', `Zoom page ${page}`);
    thumbnail.setAttribute('aria-expanded', 'false');
    thumbnail.textContent = `Creating page ${page}...`;
    thumbnail.onclick = () => openZoom(thumbnail, page);
    thumbnail.onkeydown = event => {
      if (event.target === thumbnail && ['Enter', ' '].includes(event.key)) {
        event.preventDefault();
        openZoom(thumbnail, page);
      }
    };
    const info = document.createElement('div');
    info.className = 'page-info';
    const title = document.createElement('strong');
    title.textContent = `Page ${page}`;
    const hint = document.createElement('div');
    hint.className = 'small';
    hint.textContent = 'Click thumbnail to zoom';
    const label = document.createElement('label');
    label.className = 'check';
    const checkbox = document.createElement('input');
    checkbox.type = 'checkbox';
    checkbox.onchange = () => {
      if (checkbox.checked) selectedPages.add(page); else selectedPages.delete(page);
      syncSelection();
    };
    label.append(checkbox, `Select page ${page}`);
    info.append(title, hint, label);
    card.append(thumbnail, info);
    grid.append(card);
    pending.push(async () => {
      try {
        const canvas = document.createElement('canvas');
        canvas.setAttribute('role', 'img');
        canvas.setAttribute('aria-label', `Page ${page}`);
        await renderPageToCanvas(pdfDocument, page, canvas);
        thumbnail.replaceChildren(canvas);
      } catch (error) {
        thumbnail.textContent = `Page ${page}: ${error.message}`;
        thumbnail.classList.add('err');
        failed++;
      } finally {
        completed++;
        updateProgress();
        loadNext();
      }
    });
  }
  element('gallery').replaceChildren(grid);
  presetInputs.forEach(input => input.disabled = false);
  syncSelection();
  loadNext();
  loadNext();
}

async function openZoom(thumbnail, page) {
  if (!thumbnail.querySelector('canvas')) return setStatus(`Page ${page} preview is not available yet.`, true);
  const renderId = ++zoomRenderId;
  const canvas = document.createElement('canvas');
  canvas.setAttribute('role', 'img');
  canvas.setAttribute('aria-label', `Page ${page}`);
  const zoomThumbnail = element('zoomThumbnail');
  zoomThumbnail.textContent = 'Rendering preview...';
  element('zoomTitle').textContent = `Page ${page} - fitted to 80% of the screen`;
  zoomSource = thumbnail;
  thumbnail.setAttribute('aria-expanded', 'true');
  zoomDialog.showModal();
  if (!matchMedia('(prefers-reduced-motion: reduce)').matches)
    zoomAnimation = zoomDialog.animate([
      { transform: 'scale(0.6666667)', opacity: 0 }, { transform: 'scale(1)', opacity: 1 },
    ], { duration: 220, easing: 'ease-out' });
  try {
    await renderPageToCanvas(pdfDocument, page, canvas, {
      width: Math.max(1, window.innerWidth * 0.8),
      height: Math.max(1, window.innerHeight * 0.8 - 48),
    });
    if (renderId === zoomRenderId && zoomDialog.open) zoomThumbnail.replaceChildren(canvas);
  } catch (error) {
    if (renderId === zoomRenderId && zoomDialog.open)
      zoomThumbnail.textContent = `Could not render page ${page}: ${error.message}`;
  }
}

function closeZoom() {
  if (!zoomDialog.open || zoomClosing) return;
  zoomClosing = true;
  const style = getComputedStyle(zoomDialog);
  const start = { transform: style.transform, opacity: style.opacity };
  zoomAnimation?.cancel();
  if (matchMedia('(prefers-reduced-motion: reduce)').matches) return zoomDialog.close();
  zoomAnimation = zoomDialog.animate([start, { transform: 'scale(0.6666667)', opacity: 0 }],
    { duration: 180, easing: 'ease-in', fill: 'forwards' });
  zoomAnimation.onfinish = () => zoomDialog.close();
}
element('closeZoom').onclick = closeZoom;
element('zoomThumbnail').onclick = closeZoom;
element('zoomThumbnail').onkeydown = event => {
  if (['Enter', ' '].includes(event.key)) { event.preventDefault(); closeZoom(); }
};
zoomDialog.addEventListener('cancel', event => { event.preventDefault(); closeZoom(); });
zoomDialog.addEventListener('keydown', event => {
  if (event.key === 'Escape') { event.preventDefault(); closeZoom(); }
});
zoomDialog.addEventListener('close', () => {
  zoomRenderId++;
  zoomAnimation?.cancel();
  zoomAnimation = null;
  zoomClosing = false;
  zoomSource?.setAttribute('aria-expanded', 'false');
  zoomSource?.focus({ preventScroll: true });
  zoomSource = null;
  element('zoomThumbnail').replaceChildren();
});

element('copySelection').onclick = () => {
  const pages = toQpdfSelection();
  if (!pages || returning) return;
  returning = true;
  element('copySelection').disabled = true;
  setStatus('Returning selection to PDF Tool...');
  parent.postMessage({
    type: 'pdftool-pages-selection', requestId: context.requestId,
    path: context.path, pages, totalPages,
  }, location.origin);
};

async function initialize(data) {
  context = data;
  element('title').textContent = 'Select pages - ' + data.path.split(/[\\/]/).pop();
  try {
    const response = await fetch('/api/page-selection', {
      method: 'POST', headers: { 'Content-Type': 'application/json', 'X-PdfTool': '1' },
      body: JSON.stringify({ path: data.path, pages: data.pages, allPages: data.allPages }),
    });
    const result = await response.json();
    if (!response.ok) throw new Error(result.error || `Request failed (${response.status})`);
    if (!Number.isInteger(result.pages) || result.pages < 1 || !Array.isArray(result.selected))
      throw new Error('Invalid page selection response.');
    totalPages = result.pages;
    pdfDocument = await loadPdfDocument(data.path);
    if (pdfDocument.numPages !== totalPages)
      throw new Error('PDF.js and QPDF reported different page counts.');
    result.selected.forEach(page => selectedPages.add(page));
    element('pageCount').textContent = `${totalPages} pages`;
    element('pageProgress').max = totalPages;
    updateProgress();
    createGallery();
  } catch (error) {
    element('progressText').textContent = 'Could not load the page selection.';
    element('pageProgress').hidden = true;
    setStatus(error.message, true);
  }
}

window.addEventListener('pagehide', () => {
  void pdfDocument?.destroy();
});

window.addEventListener('message', event => {
  if (event.origin !== location.origin || event.source !== parent || !event.data || typeof event.data !== 'object') return;
  const data = event.data;
  if (data.type === 'pdftool-pages-init' && !context && typeof data.path === 'string' && typeof data.requestId === 'string')
    initialize(data);
  if (data.type === 'pdftool-pages-result' && context && data.requestId === context.requestId) {
    returning = false;
    element('copySelection').disabled = !toQpdfSelection();
    if (data.error) setStatus(data.error, true);
    else setStatus(`Applied QPDF selection to PDF Tool: ${data.pages}`);
  }
});
if (parent === window) {
  element('progressText').textContent = 'Open this page from PDF Tool.';
  element('pageProgress').hidden = true;
  setStatus('Use Select pages beside a page-range field in PDF Tool.', true);
} else parent.postMessage({ type: 'pdftool-pages-ready' }, location.origin);
