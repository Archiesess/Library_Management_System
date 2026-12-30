/* ==========================================================
   db.js - Client data & compatibility layer
   ----------------------------------------------------------
   Books are sourced from MySQL via api/*.php. This module
   retains categories, visitors/log_book, librarians, and
   helper utilities while removing hardcoded dummy book seeds.
   ========================================================== */
const DB = (() => {
  const KEY = 'qcpl_db_v1';
  const PK = {
    categories: 'category_id', authors: 'author_id', books: 'book_id',
    book_copies: 'copy_id', qr_codes: 'qr_id', users: 'user_id',
    librarians: 'librarian_id', borrowing_records: 'borrow_id', log_book: 'log_book_id'
  };
  const TABLES = [...Object.keys(PK), 'book_authors'];

  const CATEGORIES = [
    'General Knowledge', 'Fiction', 'Filipino Literature', 'World Literature',
    "Children's Literature", 'Young Adult', 'History', 'Geography', 'Science',
    'Mathematics', 'Technology and Computer Science', 'Religion and Theology',
    'Philosophy', 'Sociology', 'Politics and Government', 'Economics and Business',
    'Education', 'Language and Linguistics', 'Arts and Music',
    'Biography and Autobiography', 'Reference Books', 'Textbooks', 'Filipiniana',
    'Periodicals'
  ];

  /* ---------- small helpers ---------- */
  const pad = (n, w = 2) => String(n).padStart(w, '0');
  const ymd = (d = new Date()) => `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`;
  const stamp = (d = new Date()) => `${ymd(d)}T${pad(d.getHours())}:${pad(d.getMinutes())}:${pad(d.getSeconds())}`;
  const clock = (d = new Date()) => d.toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' });
  const norm = s => String(s ?? '').trim().toLowerCase();
  const digits = s => String(s ?? '').replace(/\D/g, '');
  const fullName = u => (u ? `${u.first_name || ''} ${u.last_name || ''}`.trim() : '');

  function splitName(name) {
    const parts = String(name || '').trim().split(/\s+/).filter(Boolean);
    if (parts.length <= 1) return { first_name: parts[0] || '', last_name: '' };
    const last_name = parts.pop();
    return { first_name: parts.join(' '), last_name };
  }
  function normDate(raw) {
    if (!raw) return '';
    if (/^\d{4}-\d{2}-\d{2}$/.test(raw)) return raw;
    const p = new Date(raw);
    return isNaN(p.getTime()) ? '' : ymd(p);
  }

  /* ---------- storage ---------- */
  const blank = () => { const d = { v: 1, seq: {} }; TABLES.forEach(t => d[t] = []); return d; };
  const save = d => localStorage.setItem(KEY, JSON.stringify(d));
  function insert(d, table, row) {
    d.seq[table] = (d.seq[table] || 0) + 1;
    row[PK[table]] = d.seq[table];
    d[table].push(row);
    return row;
  }
  function load() {
    let d = null;
    try { d = JSON.parse(localStorage.getItem(KEY)); } catch (e) { /* fall through */ }
    if (!d || !d.v) { d = blank(); setup(d); save(d); }
    return d;
  }
  function tx(fn) { const d = load(); const result = fn(d); save(d); return result; }

  function upsertUser(d, data) {
    const email = norm(data.email);
    const phone = digits(data.contact_number);
    const found = d.users.find(u => (email && norm(u.email) === email) || (phone && digits(u.contact_number) === phone));
    const fields = {
      first_name: String(data.first_name || '').trim(),
      last_name: String(data.last_name || '').trim(),
      email: String(data.email || '').trim(),
      contact_number: String(data.contact_number || '').trim(),
      age: data.age === '' || data.age == null ? '' : Number(data.age)
    };
    if (found) { Object.assign(found, fields); return { user: found, isNew: false }; }
    return { user: insert(d, 'users', fields), isNew: true };
  }

  function setup(d) {
    CATEGORIES.forEach(name => insert(d, 'categories', { category_name: name, description: '' }));
    const legacy = k => { try { return JSON.parse(localStorage.getItem(k)); } catch (e) { return null; } };
    const oldVisitors = legacy('library_visitors_log');
    const oldProfile = legacy('librarian_profile');

    insert(d, 'librarians', {
      full_name: (oldProfile && oldProfile.name) || 'Librarian Admin',
      bday: '', email: '', username: 'admin', password_hash: '', is_active: true, date_hired: ''
    });

    (Array.isArray(oldVisitors) ? [...oldVisitors].reverse() : []).forEach(v => {
      const { user } = upsertUser(d, {
        ...splitName(v.name || v.fullName),
        email: v.email,
        contact_number: v.contactNumber || v.idNum,
        age: v.age
      });
      const date = normDate(v.date) || ymd();
      insert(d, 'log_book', { user_id: user.user_id, librarian_id: null, date, time_in: v.timeIn || '' });
    });
  }

  const api = {
    ymd, clock, fullName,

    categories: () => load().categories.map(c => ({ ...c })),
    copies: () => [],
    copy: () => null,
    findBookByIsbn: () => null,
    addBook() {
      throw new Error('Use api/register-book.php to register books in MySQL.');
    },
    removeCopies() {
      return { deleted: 0, withdrawn: 0, blocked: [] };
    },

    lend(qr, user_id, librarian_id) {
      return tx(d => {
        if (!qr || !d.users.some(u => u.user_id === user_id)) return false;
        insert(d, 'borrowing_records', {
          user_id,
          copy_id: qr,
          librarian_id,
          borrow_date: stamp(),
          return_date: null,
          status: 'Borrowed'
        });
        return true;
      });
    },
    setCopyStatus() {
      return true;
    },

    users() {
      const d = load();
      const today = ymd();
      return d.users.map(u => {
        const visit = d.log_book.filter(l => l.user_id === u.user_id && l.date === today).pop();
        return { ...u, name: fullName(u), todayTimeIn: visit ? visit.time_in : '' };
      });
    },
    checkIn(data) {
      if (!/^[0-9]{11}$/.test(String(data.contact_number || ''))) {
        const error = new Error('Contact number must contain exactly 11 digits.');
        error.name = 'ValidationError';
        throw error;
      }
      return tx(d => {
        const { user, isNew } = upsertUser(d, data);
        const date = ymd();
        const time_in = clock();
        const last = d.log_book.filter(l => l.user_id === user.user_id).pop();
        const duplicate = last && last.date === date && last.time_in === time_in;
        if (!duplicate) insert(d, 'log_book', { user_id: user.user_id, librarian_id: null, date, time_in });
        return { user: { ...user, name: fullName(user) }, returning: !isNew };
      });
    },
    visits() {
      const d = load();
      const users = new Map(d.users.map(u => [u.user_id, u]));
      const logs = [...d.log_book].sort((a, b) => a.log_book_id - b.log_book_id);
      return logs.reverse().map(l => {
        const u = users.get(l.user_id) || {};
        return {
          log_book_id: l.log_book_id,
          user_id: l.user_id,
          librarian_id: l.librarian_id,
          date: normDate(l.date),
          timeIn: l.time_in,
          name: fullName(u),
          age: u.age,
          email: u.email || '',
          contactNumber: u.contact_number || '',
          borrowings: [],
          hasUnreturned: false
        };
      });
    },

    currentLibrarian() {
      const d = load();
      let id = null;
      try { id = Number(sessionStorage.getItem('librarian_id')); } catch (e) { /* no session */ }
      return d.librarians.find(l => l.librarian_id === id) || d.librarians.find(l => l.is_active) || d.librarians[0];
    },
    login(username) {
      return tx(d => {
        let l = d.librarians.find(x => norm(x.username) === norm(username));
        if (l && !l.is_active) return { error: 'This account is inactive. Please contact the head librarian.' };
        if (!l) l = insert(d, 'librarians', {
          full_name: username.trim(),
          bday: '',
          email: '',
          username: username.trim(),
          password_hash: '',
          is_active: true,
          date_hired: ymd()
        });
        try { sessionStorage.setItem('librarian_id', String(l.librarian_id)); } catch (e) { /* ignore */ }
        return { librarian: { ...l } };
      });
    },
    updateLibrarian(id, patch) {
      return tx(d => {
        const l = d.librarians.find(x => x.librarian_id === id);
        if (!l) return false;
        ['full_name', 'bday', 'email'].forEach(k => { if (k in patch) l[k] = String(patch[k]).trim(); });
        return true;
      });
    }
  };
  return api;
})();

if (typeof module !== 'undefined') module.exports = DB;
  
