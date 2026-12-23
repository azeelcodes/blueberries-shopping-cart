(function () {
  const storageKey = 'blueberries-theme';
  const root = document.documentElement;

  function readTheme() {
    try {
      return window.localStorage.getItem(storageKey) === 'dark' ? 'dark' : 'light';
    } catch (error) {
      return 'light';
    }
  }

  function applyTheme(theme) {
    root.dataset.theme = theme;
    root.setAttribute('data-bs-theme', theme);
    const toggle = document.getElementById('theme-toggle');
    if (toggle) {
      const dark = theme === 'dark';
      toggle.setAttribute('aria-pressed', String(dark));
      toggle.setAttribute('aria-label', dark ? 'Switch to light theme' : 'Switch to dark theme');
      toggle.innerHTML = dark
        ? '<span aria-hidden="true">&#x2600;</span><span>Light mode</span>'
        : '<span aria-hidden="true">&#x263E;</span><span>Dark mode</span>';
    }
  }

  applyTheme(readTheme());

  function addToggle() {
    if (document.getElementById('theme-toggle')) return;
    const toggle = document.createElement('button');
    toggle.type = 'button';
    toggle.id = 'theme-toggle';
    toggle.className = 'theme-toggle';
    toggle.setAttribute('aria-pressed', String(root.dataset.theme === 'dark'));
    toggle.addEventListener('click', function () {
      const next = root.dataset.theme === 'dark' ? 'light' : 'dark';
      try {
        window.localStorage.setItem(storageKey, next);
      } catch (error) {
        // Theme still works for this page when storage is unavailable.
      }
      applyTheme(next);
    });
    document.body.appendChild(toggle);
    applyTheme(root.dataset.theme || 'light');
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', addToggle, { once: true });
  } else {
    addToggle();
  }
})();
