const pageSelectorFields = {
  f1: { field: 'f1-pages', file: 'f1', tab: 'insert', available: () => mode() === 'extract' },
  f2: { field: 'f2-pages', file: 'f2', tab: 'insert', available: () => mode() === 'copy' },
  rt: { field: 'rt-pages', file: 'rt', tab: 'rotate', available: () => true },
  mf: { field: 'mf-pages', file: 'mfs', tab: 'mf', available: () => checked('mf-act') === 'insert' },
};
const pageSelectorTabs = new Map();

function pageSelectorAvailable(config) {
  return config.available() && files[config.file]?.pages > 0 &&
    !(document.body.classList.contains('simple') && $(config.field).classList.contains('complex'));
}

function refreshPageSelectors() {
  for (const [key, config] of Object.entries(pageSelectorFields))
    $(key + '-select-pages').disabled = !pageSelectorAvailable(config);
}

for (const [key, config] of Object.entries(pageSelectorFields)) {
  $(key + '-select-pages').onclick = () => {
    if (!pageSelectorAvailable(config))
      return showMsg('error', 'Choose a PDF file before selecting pages.');
    const path = $(config.file + '-path').value;
    const entry = {
      config, path, pages: $(config.field).value,
      allPages: $(key + '-all')?.checked || false,
      total: files[config.file].pages,
    };
    const view = openViewTab('Select pages - ' + path.split(/[\\/]/).pop(),
      'page-selector.html', config.tab, () => pageSelectorTabs.delete(view.id));
    entry.view = view;
    pageSelectorTabs.set(view.id, entry);
  };
}

window.addEventListener('message', event => {
  if (event.origin !== location.origin || !event.data || typeof event.data !== 'object') return;
  const entry = [...pageSelectorTabs.values()].find(item => item.view.frame.contentWindow === event.source);
  if (!entry) return;
  const data = event.data;
  const reply = message => event.source.postMessage({ ...message, requestId: entry.view.id }, location.origin);
  if (data.type === 'pdftool-pages-ready') {
    reply({ type: 'pdftool-pages-init', path: entry.path, pages: entry.pages, allPages: entry.allPages });
    return;
  }
  if (data.type !== 'pdftool-pages-selection' || data.requestId !== entry.view.id) return;
  const { config } = entry;
  const fail = error => {
    reply({ type: 'pdftool-pages-result', error });
    showMsg('error', error);
  };
  if (!pageSelectorAvailable(config) || $(config.file + '-path').value !== entry.path ||
      files[config.file].pages !== entry.total || data.totalPages !== entry.total)
    return fail('The source file or operation has changed. Reopen Select pages for the current file.');
  if (data.path !== entry.path || typeof data.pages !== 'string' ||
      !/^(?:1-z(?::odd|:even)?|\d+(?:-\d+)?(?:,\d+(?:-\d+)?)*)$/.test(data.pages))
    return fail('The page selector did not return a valid QPDF selection.');
  const prefix = config.field.replace('-pages', '');
  const all = $(prefix + '-all');
  if (all) {
    all.checked = false;
    all.dispatchEvent(new Event('change', { bubbles: true }));
  }
  const field = $(config.field);
  field.value = data.pages;
  field.dispatchEvent(new Event('input', { bubbles: true }));
  field.dispatchEvent(new Event('change', { bubbles: true }));
  refreshAll();
  entry.pages = data.pages;
  entry.allPages = false;
  reply({ type: 'pdftool-pages-result', pages: data.pages });
  showTab(config.tab);
  field.focus({ preventScroll: true });
  field.select();
});

refreshPageSelectors();
