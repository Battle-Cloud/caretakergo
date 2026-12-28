/* Floor-by-floor building builder with a live drawing. floors[0] is the ground floor. */
$(function () {
  const $f = $('#bld'), cfg = $f.data('cfg'), floors = cfg.floors, names = Object.assign({}, cfg.units, cfg.spaces);
  const color = { single: '#0ea5e9', bedsitter: '#14b8a6', one_bed: '#22c55e', two_bed: '#84cc16', three_bed: '#eab308', penthouse: '#a855f7', shop: '#f97316', office: '#ef4444', other: '#64748b', parking: '#94a3b8', store: '#a8a29e', caretaker: '#ec4899', common: '#cbd5e1' };
  const esc = (s) => $('<i>').text(s == null ? '' : s).html().replace(/"/g, '&quot;');
  const q = (k) => $f.find('[name=q_' + k + ']').val();
  let open = 0, dirty = false;
  const floorName = (i) => i ? 'Floor ' + i : 'Ground floor';
  const unitNo = (i, j) => q('style') === 'letters' ? (i < 26 ? '' : 'A') + String.fromCharCode(65 + i % 26) + (j + 1) : q('style') === 'numbers' ? String((i + 1) * 100 + j + 1) : (i || 'G') + String(j + 1).padStart(2, '0');
  function freeNo(i) { const used = new Set(floors.flatMap((f) => f.items.map((u) => String(u.no).toUpperCase()))); let j = 0; while (used.has(unitNo(i, j))) j++; return unitNo(i, j); }
  const blank = (i) => ({ no: freeNo(i), type: q('type'), rent: +q('rent'), deposit: +q('dep') });
  const isSpace = (t) => t in cfg.spaces;
  /* copy a floor's layout onto another, keeping the target's existing ids and numbers position by position */
  function copyTo(src, t) {
    const old = floors[t].items, kept = old.filter((u) => u.id);
    floors[t].items = [];
    src.items.forEach((s) => {
      const x = Object.assign({}, s); delete x.id;
      if (!isSpace(x.type)) { const k = kept.shift(); if (k) { x.id = k.id; x.no = k.no; } else x.no = freeNo(t); }
      floors[t].items.push(x);
    });
    floors[t].items.push(...kept); // never drop saved units silently
  }
  function draw() {
    let h = '<div style="height:10px;background:#475569;border-radius:8px 8px 0 0"></div>';
    for (let i = floors.length - 1; i >= 0; i--) {
      const f = floors[i];
      h += '<div data-b="open" data-i="' + i + '" style="cursor:pointer;border:2px solid ' + (i === open ? 'rgb(var(--ny-accent))' : '#47556955') + ';border-top-width:4px;padding:3px"><div class="text-[10px] font-bold text-muted">' + esc(f.name) + '</div><div style="display:flex;gap:3px;min-height:34px">'
        + f.items.map((u) => '<div title="' + esc(u.no + ' · ' + names[u.type]) + '" style="flex:1 0 34px;min-width:0;overflow:hidden;border-radius:3px;text-align:center;font-size:10px;line-height:1.3;padding:3px 1px;color:#0f172a;background:' + color[u.type] + (isSpace(u.type) ? '66;border:1px dashed #475569' : 'cc') + '"><b>' + esc(u.no) + '</b><div style="white-space:nowrap">' + esc(names[u.type]) + '</div></div>').join('') + '</div></div>';
    }
    $('#bld-draw').html(floors.length ? h + '<div style="height:6px;background:#475569"></div>' : '<p class="text-sm text-muted p-6 text-center">Your building will appear here.</p>');
    const units = floors.flatMap((f) => f.items).filter((u) => !isSpace(u.type));
    $('#bld-sum').text(floors.length + ' floors · ' + units.length + ' rentable units · ' + NY.money(units.reduce((a, u) => a + (+u.rent || 0), 0)) + ' a month');
  }
  const opts = (sel) => [['Rented out', cfg.units], ['Not billed', cfg.spaces]].map(([l, o]) => '<optgroup label="' + l + '">' + Object.entries(o).map(([k, v]) => '<option value="' + k + '"' + (k === sel ? ' selected' : '') + '>' + esc(v) + '</option>').join('') + '</optgroup>').join('');
  const inp = (k, v, label, extra) => '<input class="ny-input !py-1.5" data-k="' + k + '" value="' + esc(v) + '" aria-label="' + label + '" placeholder="' + label + '" ' + (extra || '') + '>';
  const btn = (a, label, extra) => '<button type="button" class="ny-chip" data-b="' + a + '" ' + (extra || '') + '>' + label + '</button>';
  function editor() {
    let h = '';
    for (let i = floors.length - 1; i >= 0; i--) {
      const f = floors[i];
      h += '<div class="ny-panel p-3" data-floor="' + i + '"><button type="button" class="flex w-full justify-between text-left font-bold" data-b="open" data-i="' + i + '"><span data-title>' + esc(f.name) + '</span><span class="text-muted text-sm">' + f.items.length + ' spaces ' + (i === open ? '▲' : '▼') + '</span></button>';
      if (i === open) {
        h += '<div class="mt-2 space-y-2">' + inp('name', f.name, 'Floor name', 'maxlength="30"')
          + f.items.map((u, j) => '<div class="grid grid-cols-2 sm:grid-cols-[1fr_1.4fr_1fr_1fr_auto] gap-1.5 border-t border-line pt-2" data-u="' + j + '">' + inp('no', u.no, 'Name / number', 'maxlength="20"')
            + '<select class="ny-select !py-1.5" data-k="type" aria-label="Type">' + opts(u.type) + '</select>'
            + (isSpace(u.type) ? '<span class="col-span-2 text-xs text-muted self-center">Not billed</span>' : inp('rent', u.rent, 'Rent', 'type="number" min="0"') + inp('deposit', u.deposit, 'Deposit', 'type="number" min="0"'))
            + btn('del', '✕', 'aria-label="Remove"') + '</div>').join('')
          + '<div class="flex flex-wrap gap-2 pt-1">' + btn('add', '+ Add space') + btn('same', 'Give all the first one’s type and rent') + btn('dup', 'Duplicate floor above') + btn('rmfloor', 'Remove floor') + '</div>'
          + '<div class="flex flex-wrap items-center gap-2 text-sm">Copy this layout to floors <select class="ny-select !w-auto !py-1" data-from>' + floors.map((x, n) => '<option value="' + n + '">' + esc(x.name) + '</option>').join('') + '</select> to <select class="ny-select !w-auto !py-1" data-to>' + floors.map((x, n) => '<option value="' + n + '"' + (n === floors.length - 1 ? ' selected' : '') + '>' + esc(x.name) + '</option>').join('') + '</select>' + btn('copy', 'Copy') + '</div></div>';
      }
      h += '</div>';
    }
    $('#bld-floors').html(h);
  }
  const render = () => { editor(); draw(); };
  $f.on('input change', '[data-k]', function () {
    const i = +$(this).closest('[data-floor]').data('floor'), j = $(this).closest('[data-u]').data('u'), k = $(this).data('k'); dirty = true;
    if (j === undefined) { floors[i].name = this.value; $(this).closest('[data-floor]').find('[data-title]').text(this.value); }
    else { const u = floors[i].items[j]; u[k] = this.value; if (k === 'type') { if (!isSpace(u.type) && !u.rent) { u.rent = +q('rent'); u.deposit = +q('dep'); } return render(); } }
    draw();
  });
  $f.on('click', '[data-b]', function () {
    const a = $(this).data('b'), $card = $(this).closest('[data-floor]'), i = +($card.data('floor') || 0), f = floors[i];
    if (a === 'open') { const n = +$(this).data('i'); open = $card.length && open === n ? -1 : n; return render(); }
    const sure = (m) => window.confirm(m);
    if (a === 'quick') {
      if (floors.some((x) => x.items.some((u) => u.id))) return NY.toast('This building already has units. Edit the floors below, or copy one floor to others.', 'error');
      if (floors.length && !sure('Replace the floors you have drawn?')) return;
      floors.length = 0;
      for (let n = 0; n < Math.min(60, +q('floors') || 1); n++) { floors.push({ name: floorName(n), items: [] }); for (let j = 0; j < Math.min(80, +q('per') || 1); j++) floors[n].items.push(blank(n)); }
      open = 0;
    } else if (a === 'floor') { floors.push({ name: floorName(floors.length), items: [] }); open = floors.length - 1; }
    else if (a === 'add') f.items.push(blank(i));
    else if (a === 'del') { const j = $(this).closest('[data-u]').data('u'); f.items.splice(j, 1); }
    else if (a === 'same') { const s = f.items.find((u) => !isSpace(u.type)); if (s) f.items.forEach((u) => { if (!isSpace(u.type)) Object.assign(u, { type: s.type, rent: s.rent, deposit: s.deposit }); }); }
    else if (a === 'dup') { floors.splice(i + 1, 0, { name: floorName(i + 1), items: [] }); while (floors.some((x, n) => n !== i + 1 && x.name === floors[i + 1].name)) floors[i + 1].name += ' (new)'; copyTo(f, i + 1); open = i + 1; }
    else if (a === 'rmfloor') { if (!sure('Remove ' + f.name + ' and everything on it?')) return; floors.splice(i, 1); open = Math.max(0, i - 1); }
    else if (a === 'copy') {
      const from = +$card.find('[data-from]').val(), to = +$card.find('[data-to]').val();
      for (let n = Math.min(from, to); n <= Math.max(from, to); n++) if (n !== i) copyTo(f, n);
      NY.toast('Copied. Check the drawing, then save.');
    }
    dirty = true; render();
  });
  // runs before the site-wide data-ajax handler, which sends the form
  $f.on('submit', () => { $f.find('[name=layout]').val(JSON.stringify(floors)); dirty = false; });
  window.addEventListener('beforeunload', (e) => { if (dirty) e.preventDefault(); });
  render();
});
// Enter inside a field must not save a half-finished building
$('#bld').on('keydown', 'input', (e) => { if (e.key === 'Enter') e.preventDefault(); });
