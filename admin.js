/* Shared logic for every admin page: sidebar, header, data access, and profile.
   Data comes from db.js (tables that match the ERD) - load db.js before this file. */
const BRANCH = 'QCPL - Roxas Branch';

/* ---------- helpers ---------- */
const $ = id => document.getElementById(id);
const esc = value => String(value ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const param = name => new URLSearchParams(location.search).get(name) || '';

/* ---------- data (each call reads the latest tables) ---------- */
const getBooks = () => DB.copies();            /* one row per physical copy, joined with its title, authors, category and QR */
const getVisits = () => DB.visits();           /* one row per Log_book entry, with that visit's borrowed books */
const currentLibrarianId = () => (window.__DBAH_PROFILE__ && window.__DBAH_PROFILE__.librarian_id) || DB.currentLibrarian().librarian_id;

/* Changes a copy's status; a borrowed copy's open Borrowing_records row is closed too */
const setBookStatus = (qr, status) => DB.setCopyStatus(qr, status);
/* Records a loan: Borrowing_records(user_id, copy_id, librarian_id, borrow_date, status) */
const lendBook = (qr, userId) => DB.lend(qr, userId, currentLibrarianId());

/* ---------- shared UI pieces ---------- */
const statusBadge = status => {
  const color = {
    Available: 'green',
    Returned: 'green',
    Clear: 'green',
    Borrowed: 'yellow',
    'Has Unreturned Book': 'yellow',
    Damaged: 'red',
    Missing: 'red'
  }[status] || 'gray';
  return `<span class="badge ${color}">${esc(status)}</span>`;
};
const bookLink = qr => 'qr-scanner.html?book=' + encodeURIComponent(qr);

/* One visitor row (one Log_book entry), used by both the Dashboard and the Log Book */
function visitorRow(v, showDate) {
  const pills = v.borrowings.map(b => {
    const done = b.status !== 'Borrowed';
    return `<a class="book-pill ${done ? 'closed' : ''}" href="${bookLink(b.qr)}">[${esc(b.qr)}] ${esc(b.title)} (${done ? esc(b.status) : 'Borrowed ' + esc(b.borrowedAt)})</a>`;
  }).join('') || '<small>None</small>';

  return `<tr>
    ${showDate ? `<td>${esc(v.date || '--')}</td>` : ''}
    <td><strong>${esc(v.name)}</strong><br><small>${esc(v.email || 'No email')}</small></td>
    <td>${esc(v.contactNumber || '--')}<br><small>${v.age ? esc(v.age) + ' yrs old' : '--'}</small></td>
    <td>${esc(v.timeIn || '--')}</td>
    <td>${pills}</td>
    <td>${statusBadge(v.hasUnreturned ? 'Has Unreturned Book' : 'Clear')}</td>
  </tr>`;
}

/* QR labels hold only the Book ID so the scanner can read them */
const qrInstances = new WeakMap();
function renderBookQr(container, book) {
  if (typeof QRCodeStyling === 'undefined') throw new Error('QR code library is unavailable.');
  container.replaceChildren();
  const qr = new QRCodeStyling({
    width: 260,
    height: 260,
    margin: 24,
    type: 'canvas',
    data: book.qr,
    image: 'logo.png',
    qrOptions: {
      errorCorrectionLevel: 'H'
    },
    dotsOptions: {
      type: 'rounded',
      gradient: {
        type: 'linear',
        rotation: 0.785,
        colorStops: [
          { offset: 0, color: '#1e3a8a' },
          { offset: 1, color: '#2563eb' }
        ]
      }
    },
    cornersSquareOptions: {
      type: 'extra-rounded',
      color: '#1e3a8a'
    },
    cornersDotOptions: {
      type: 'dot',
      color: '#2563eb'
    },
    backgroundOptions: {
      color: '#ffffff'
    },
    imageOptions: {
      crossOrigin: 'anonymous',
      margin: 2,
      imageSize: 0.2,
      hideBackgroundDots: true
    }
  });
  qr.append(container);
  qrInstances.set(container, qr);
}

function downloadBookQr(container, book) {
  const qr = qrInstances.get(container);
  if (!qr) throw new Error('Generate the book QR code before downloading it.');
  qr.download({ name: book.qr.replace(/\s+/g, '-') + '-QR', extension: 'png' });
}

function printBookQr() {
  window.print();
}

/* Prints one label per copy on a single A4 sheet (used after registering several copies) */
function printLabelSheet(books) {
  let sheet = $('printSheet');
  if (!sheet) {
    sheet = document.createElement('div');
    sheet.id = 'printSheet';
    document.body.appendChild(sheet);
  }
  sheet.replaceChildren();
  books.forEach(b => {
    const label = document.createElement('div');
    label.className = 'sheet-label';
    label.innerHTML = '<span class="qr-branch-tag">QCPL \u2013 Roxas Branch</span><div class="sheet-qr"></div><span class="qr-id-label">BOOK ID</span><p class="qr-id-value">' + esc(b.qr) + '</p>';
    sheet.appendChild(label);
    renderBookQr(label.querySelector('.sheet-qr'), b);
  });
  document.body.classList.add('print-sheet');
  const done = () => { document.body.classList.remove('print-sheet'); window.removeEventListener('afterprint', done); };
  window.addEventListener('afterprint', done);
  setTimeout(() => window.print(), 700);   /* let the logos finish drawing */
}


/* ---------- profile (the signed-in row of the librarian table) ---------- */
const getProfile = () => window.__DBAH_PROFILE__ || DB.currentLibrarian();
const initials = name => String(name || '').trim().split(/\s+/).map(n => n[0]).join('').slice(0, 2).toUpperCase() || 'LB';

function applyProfileToDom(p) {
  if (!p) return;
  window.__DBAH_PROFILE__ = p;
  document.querySelectorAll('[data-p="name"]').forEach(el => { el.textContent = p.full_name || 'Librarian'; });
  document.querySelectorAll('[data-p="role"]').forEach(el => { el.textContent = 'Librarian'; });
  document.querySelectorAll('[data-p="email"]').forEach(el => { el.textContent = p.email || ''; });
  document.querySelectorAll('[data-p="initials"]').forEach(el => { el.textContent = initials(p.full_name); });
  document.dispatchEvent(new CustomEvent('dbah:profile-loaded', { detail: p }));
}

async function fetchDbProfile() {
  try {
    const res = await fetch('api/get-profile.php', { cache: 'no-store' });
    const data = await res.json().catch(() => null);
    if (res.ok && data && data.ok && data.librarian) {
      applyProfileToDom(data.librarian);
      return data.librarian;
    }
  } catch (err) {
    // Keep fallback profile if offline/unavailable
  }
  return getProfile();
}

function showProfile() {
  applyProfileToDom(getProfile());
  fetchDbProfile();
}

/* ---------- sidebar and page header ---------- */
(function buildShell() {
  const body = document.body;
  const content = document.querySelector('.content');
  if (!body || !body.dataset.page || !content) return;

  const page = body.dataset.page;
  const icon = paths => `<svg viewBox="0 0 24 24">${paths}</svg>`;
  const links = [
    ['dashboard', 'dashboard.html', 'Dashboard', '<rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/>'],
    ['inventory', 'inventory.html', 'Book Inventory', '<path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>'],
    ['add-book', 'add-book.html', 'Register New Book', '<circle cx="12" cy="12" r="9"/><path d="M12 8v8M8 12h8"/>'],
    ['qr-scanner', 'qr-scanner.html', 'QR Scanner &amp; Borrow', '<path d="M3 7V5a2 2 0 0 1 2-2h2M17 3h2a2 2 0 0 1 2 2v2M21 17v2a2 2 0 0 1-2 2h-2M7 21H5a2 2 0 0 1-2-2v-2M7 12h10"/>'],
    ['visitors-log', 'visitors-logadmin.html', 'Visitors Log Book', '<path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/>'],
    ['reports', 'report.html', 'Reports &amp; Analytics', '<path d="M18 20V10M12 20V4M6 20v-6"/>'],
    ['profile', 'profile.html', 'My Profile', '<circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/>']
  ];

  body.insertAdjacentHTML('afterbegin', `
    <aside class="sidebar">
      <div>
        <div class="brand">
          <img src="logo.png" alt="" onerror="this.style.display='none'">
          <div><b>${BRANCH}</b><small>Library Management System</small></div>
        </div>
        <div class="nav-label">Menu</div>
        <nav class="nav-list">
          ${links.map(([key, href, text, paths]) => `<a class="nav-link ${key === page ? 'active' : ''}" href="${href}">${icon(paths)}${text}</a>`).join('')}
        </nav>
        <div class="nav-label">Entrance Kiosk</div>
        <nav class="nav-list">
          <a class="nav-link" href="visitor-login.html" target="_blank">${icon('<path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4M10 17l5-5-5-5M15 12H3"/>')}Visitor Check-In<span class="ext-tag">Kiosk</span></a>
        </nav>
      </div>
      <a class="profile-card ${page === 'profile' ? 'active' : ''}" href="profile.html">
        <div class="avatar" data-p="initials"></div>
        <div><b data-p="name"></b><small data-p="role"></small></div>
      </a>
    </aside>
    <div class="overlay"></div>`);

  const { title, subtitle } = body.dataset;
  const actions = $('pageActions');
  content.insertAdjacentHTML('afterbegin', `
    <header class="topbar">
      <div class="topbar-left">
        <button class="menu-btn" aria-label="Open menu">${icon('<path d="M3 6h18M3 12h18M3 18h18"/>')}</button>
        <div><h1>${esc(title)}</h1><p>${esc(subtitle)}</p></div>
      </div>
    </header>`);
  if (actions) document.querySelector('.topbar').appendChild(actions);

  document.querySelector('.menu-btn').addEventListener('click', () => body.classList.add('nav-open'));
  document.querySelector('.overlay').addEventListener('click', () => body.classList.remove('nav-open'));
  showProfile();
  window.addEventListener('storage', showProfile);
})();