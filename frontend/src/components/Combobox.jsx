import { useEffect, useMemo, useRef, useState } from 'react';

const norm = (t) => String(t || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').replace(/Đ/g, 'D').toLowerCase();

// Ô chọn có tìm kiếm: bấm để xổ toàn bộ danh sách, gõ để lọc (không cần dấu), chỉ nhận giá trị có trong danh sách.
export default function Combobox({ value, onChange, options, placeholder, disabled, required, emptyText = 'Không tìm thấy kết quả' }) {
  const [q, setQ] = useState(value || '');
  const [open, setOpen] = useState(false);
  const [hi, setHi] = useState(0);
  const listRef = useRef(null);
  useEffect(() => { setQ(value || ''); }, [value]);

  const typed = q !== (value || '');
  const list = useMemo(() => {
    const t = norm(q);
    return !t || !typed ? options : options.filter((o) => norm(o).includes(t));
  }, [q, typed, options]);

  useEffect(() => { setHi(Math.max(0, list.indexOf(value))); }, [list, value, open]);
  useEffect(() => {
    if (open) listRef.current?.querySelector('.hi')?.scrollIntoView({ block: 'nearest' });
  }, [hi, open]);

  const commit = (o) => { onChange(o); setQ(o); setOpen(false); };
  const onBlur = () => {
    setOpen(false);
    if (!typed) return;
    const exact = options.find((o) => norm(o) === norm(q));
    if (exact) commit(exact);
    else if (!q.trim()) { onChange(''); setQ(''); }
    else setQ(value || '');
  };
  const onKey = (e) => {
    if (e.key === 'ArrowDown') { e.preventDefault(); setOpen(true); setHi((i) => Math.min(list.length - 1, i + 1)); }
    else if (e.key === 'ArrowUp') { e.preventDefault(); setHi((i) => Math.max(0, i - 1)); }
    else if (e.key === 'Enter' && open) { e.preventDefault(); if (list[hi]) commit(list[hi]); }
    else if (e.key === 'Escape') { setOpen(false); setQ(value || ''); }
  };

  return (
    <div className={`cb ${disabled ? 'disabled' : ''}`}>
      <input
        role="combobox" aria-expanded={open} aria-autocomplete="list" autoComplete="off"
        value={q} placeholder={placeholder} disabled={disabled} required={required}
        onChange={(e) => { setQ(e.target.value); setOpen(true); }}
        onFocus={(e) => { setOpen(true); e.target.select(); }}
        onClick={() => setOpen(true)}
        onBlur={onBlur} onKeyDown={onKey}
      />
      <span className="cb-caret" aria-hidden="true" />
      {open && !disabled && (
        <ul className="cb-list" role="listbox" ref={listRef}>
          {list.length === 0 && <li className="cb-empty">{emptyText}</li>}
          {list.map((o, i) => (
            <li key={o} role="option" aria-selected={o === value} className={`${i === hi ? 'hi' : ''} ${o === value ? 'sel' : ''}`}
              onMouseDown={(e) => e.preventDefault()} onClick={() => commit(o)} onMouseEnter={() => setHi(i)}>{o}</li>
          ))}
        </ul>
      )}
    </div>
  );
}
