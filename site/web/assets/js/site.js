(function () {
  const basePath = window.__JOURNEY_BASE_PATH__ || '/';

  function withBasePath(path) {
    if (!path || path.startsWith('http') || path.startsWith('#')) {
      return path;
    }
    if (basePath === '/') {
      return path.startsWith('/') ? path : `/${path}`;
    }
    return `${basePath}${path.replace(/^\/+/, '')}`;
  }

  function normalize(value) {
    return (value || '').toLowerCase().replace(/\s+/g, ' ').trim();
  }

  function score(document, query) {
    const title = normalize(document.title);
    const description = normalize(document.description);
    const text = normalize(document.text);

    if (title === query) return 1000;
    if (title.includes(query)) return 700;
    if (description.includes(query)) return 450;
    if (text.includes(query)) return 150;
    return 0;
  }

  function escapeHtml(value) {
    return String(value).replace(/[&<>"']/g, (character) => {
      return {
        '&': '&amp;',
        '<': '&lt;',
        '>': '&gt;',
        '"': '&quot;',
        "'": '&#39;',
      }[character];
    });
  }

  function setupMenu() {
    const button = document.querySelector('[data-menu-toggle]');
    if (!button) return;

    button.addEventListener('click', () => {
      document.body.classList.toggle('nav-open');
    });
  }

  function setupSidenavCollapse() {
    const button = document.querySelector('[data-sidenav-collapse]');
    const storageKey = 'journey:sidenav-collapsed';
    if (!button) return;

    function setCollapsed(collapsed) {
      document.body.classList.toggle('sidenav-collapsed', collapsed);
      button.setAttribute('aria-expanded', String(!collapsed));
      button.setAttribute(
        'aria-label',
        collapsed ? 'Expand navigation' : 'Collapse navigation',
      );
      try {
        window.localStorage.setItem(storageKey, collapsed ? 'true' : 'false');
      } catch (error) {
        // Ignore storage failures; the control still works for this page view.
      }
    }

    try {
      setCollapsed(window.localStorage.getItem(storageKey) === 'true');
    } catch (error) {
      setCollapsed(false);
    }

    button.addEventListener('click', () => {
      setCollapsed(!document.body.classList.contains('sidenav-collapsed'));
    });
  }

  function setupSearchShortcut() {
    const input = document.querySelector('.header-search input[name="q"]');
    if (!input) return;

    document.addEventListener('keydown', (event) => {
      if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === 'k') {
        event.preventDefault();
        input.focus();
        input.select();
      }
    });
  }

  function setupSearchFocusState() {
    const form = document.querySelector('.header-search');
    if (!form) return;

    form.addEventListener('focusin', () => {
      document.body.classList.add('search-focused');
    });

    form.addEventListener('focusout', () => {
      window.setTimeout(() => {
        if (!form.contains(document.activeElement)) {
          document.body.classList.remove('search-focused');
        }
      }, 0);
    });
  }

  async function setupSearch() {
    const page = document.querySelector('[data-search-page]');
    if (!page) return;

    const input = document.querySelector('.header-search input[name="q"]');
    const results = document.getElementById('search-results');
    const status = document.getElementById('search-status');
    const params = new URLSearchParams(window.location.search);
    const initialQuery = params.get('q') || '';

    if (input) {
      input.value = initialQuery;
    }

    let index = [];
    try {
      const response = await fetch(withBasePath('/search-index.json'));
      index = await response.json();
    } catch (error) {
      status.textContent = 'Search index could not be loaded.';
      return;
    }

    function render(queryValue) {
      const query = normalize(queryValue);
      results.innerHTML = '';

      if (!query) {
        status.textContent = 'Use the header search to find documentation.';
        return;
      }

      const matches = index
        .map((document) => ({ document, rank: score(document, query) }))
        .filter((entry) => entry.rank > 0)
        .sort((a, b) => b.rank - a.rank)
        .slice(0, 20);

      status.textContent = matches.length === 1
        ? '1 result'
        : `${matches.length} results`;

      results.innerHTML = matches.map(({ document }) => {
        const section = document.week
          ? `${escapeHtml(document.section)} - Week ${escapeHtml(document.week)}`
          : escapeHtml(document.section);
        return `
          <li class="search-result">
            <a href="${withBasePath(document.url)}">
              <span class="search-result-section">${section}</span>
              <strong>${escapeHtml(document.title)}</strong>
              <span>${escapeHtml(document.description || '')}</span>
            </a>
          </li>`;
      }).join('');
    }

    const form = input ? input.form : null;
    if (form) {
      form.addEventListener('submit', (event) => {
        event.preventDefault();
        const query = input.value.trim();
        const nextUrl = query
          ? `${withBasePath('/search/')}?q=${encodeURIComponent(query)}`
          : withBasePath('/search/');
        window.history.replaceState(null, '', nextUrl);
        render(query);
      });

      input.addEventListener('input', () => render(input.value));
    }

    render(initialQuery);
  }

  setupMenu();
  setupSidenavCollapse();
  setupSearchShortcut();
  setupSearchFocusState();
  setupSearch();
}());
