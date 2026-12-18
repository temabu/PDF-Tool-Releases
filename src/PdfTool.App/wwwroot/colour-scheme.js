const colourSchemeKey = 'pdftool.colourScheme';
const darkModeKey = 'pdftool.darkMode';

function applyColourScheme() {
  const savedScheme = localStorage.getItem(colourSchemeKey);
  const scheme = ['ing', 'alternative', 'windows-light', 'windows-dark'].includes(savedScheme) ? savedScheme : 'alternative';
  const windowsScheme = scheme.startsWith('windows-');
  document.documentElement.dataset.colourScheme = scheme;
  const darkMode = windowsScheme ? scheme === 'windows-dark' : localStorage.getItem(darkModeKey) === 'true';
  document.documentElement.dataset.darkMode = String(darkMode);
  const select = document.getElementById('opt-colour-scheme');
  if (select) select.value = scheme;
  const checkbox = document.getElementById('opt-dark-mode');
  if (checkbox) {
    checkbox.checked = darkMode;
    checkbox.disabled = windowsScheme;
  }
}

applyColourScheme();
window.addEventListener('storage', event => {
  if (event.key === colourSchemeKey || event.key === darkModeKey || event.key === null) applyColourScheme();
});
document.addEventListener('DOMContentLoaded', () => {
  applyColourScheme();
  document.getElementById('opt-colour-scheme')?.addEventListener('change', event => {
    localStorage.setItem(colourSchemeKey, event.target.value);
    applyColourScheme();
  });
  document.getElementById('opt-dark-mode')?.addEventListener('change', event => {
    localStorage.setItem(darkModeKey, String(event.target.checked));
    applyColourScheme();
  });
});
