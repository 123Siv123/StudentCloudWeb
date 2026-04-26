/* StudentCloud — app.js  |  Minimal JS utilities */

// ── Sidebar Toggle ────────────────────────────────────────────────
(function() {
  const shell   = document.querySelector('.app-shell');
  const sidebar = document.querySelector('.sidebar');
  const toggle  = document.querySelector('.navbar__toggle');

  if (!toggle || !shell || !sidebar) return;

  const isMobile = () => window.innerWidth <= 768;
  const STORAGE_KEY = 'sc_sidebar_collapsed';

  if (!isMobile() && localStorage.getItem(STORAGE_KEY) === '1') {
    shell.classList.add('sidebar-collapsed');
  }

  toggle.addEventListener('click', () => {
    if (isMobile()) {
      sidebar.classList.toggle('mobile-open');
    } else {
      const collapsed = shell.classList.toggle('sidebar-collapsed');
      localStorage.setItem(STORAGE_KEY, collapsed ? '1' : '0');
    }
  });

  document.addEventListener('click', (e) => {
    if (isMobile() && sidebar.classList.contains('mobile-open')) {
      if (!sidebar.contains(e.target) && !toggle.contains(e.target)) {
        sidebar.classList.remove('mobile-open');
      }
    }
  });
})();

// ── User Menu Dropdown ─────────────────────────────────────────────
(function() {
  const menus = document.querySelectorAll('.user-menu');
  menus.forEach(menu => {
    const trigger = menu.querySelector('.user-menu__trigger');
    if (!trigger) return;
    trigger.addEventListener('click', (e) => {
      e.stopPropagation();
      menus.forEach(m => { if (m !== menu) m.classList.remove('open'); });
      menu.classList.toggle('open');
    });
  });
  document.addEventListener('click', () => {
    menus.forEach(m => m.classList.remove('open'));
  });
})();

// ── Sort helper (table headers with data-sort) ─────────────────────
(function() {
  const params = new URLSearchParams(window.location.search);
  const sortField = params.get('sort');
  const sortDir   = params.get('dir') || 'asc';

  document.querySelectorAll('th[data-sort]').forEach(th => {
    const field = th.dataset.sort;
    let dir = 'asc';
    if (field === sortField) {
      dir = sortDir === 'asc' ? 'desc' : 'asc';
      th.classList.add(sortDir === 'asc' ? 'sort-asc' : 'sort-desc');
    }
    th.style.cursor = 'pointer';
    th.addEventListener('click', () => {
      const url = new URL(window.location.href);
      url.searchParams.set('sort', field);
      url.searchParams.set('dir', dir);
      url.searchParams.set('page', '1');
      window.location.href = url.toString();
    });
  });
})();

