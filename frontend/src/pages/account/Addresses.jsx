import { useState } from 'react';
import { api } from '../../lib/api.js';
import useAsync from '../../lib/useAsync.js';
import { useToast } from '../../context/Toast.jsx';
import { Empty, ErrorBox, Loading } from '../../components/ui.jsx';
import Icon from '../../components/Icon.jsx';

export default function Addresses() {
  const notify = useToast();
  const { data, error, loading, reload } = useAsync(() => api.addresses(), []);
  const [text, setText] = useState('');
  const [editing, setEditing] = useState(null); // địa chỉ cũ đang sửa
  const [busy, setBusy] = useState(false);

  const run = async (fn, ok) => {
    setBusy(true);
    try { await fn(); notify(ok); setText(''); setEditing(null); reload(); } catch (e) { notify(e.message, 'error'); } finally { setBusy(false); }
  };
  const submit = (e) => {
    e.preventDefault();
    const v = text.trim(); if (!v) return;
    editing ? run(() => api.updateAddress(editing, v), 'Đã cập nhật địa chỉ') : run(() => api.addAddress(v), 'Đã thêm địa chỉ');
  };

  if (loading) return <Loading />;
  if (error) return <ErrorBox error={error} onRetry={reload} />;
  const list = data.data || [];

  return (
    <>
      <form className="addr-form" onSubmit={submit}>
        <div className="acc-control"><input value={text} onChange={(e) => setText(e.target.value)} placeholder="Số nhà, đường, phường, quận, TP. Hồ Chí Minh" required /></div>
        <button className="x-btn" disabled={busy}>{editing ? 'Lưu địa chỉ' : 'Thêm địa chỉ'}</button>
        {editing && <button type="button" className="x-btn ghost" onClick={() => { setEditing(null); setText(''); }}>Hủy</button>}
      </form>
      {list.length === 0 ? <Empty icon="pin" title="Chưa có địa chỉ nào được lưu" text="Thêm địa chỉ giao hàng để đặt sách nhanh hơn ở những lần sau." /> : (
        <ul className="addr-list">
          {list.map((a) => (
            <li key={a}>
              <Icon n="pin" size={20} /><span>{a}</span>
              <button className="icon-btn" aria-label="Sửa" onClick={() => { setEditing(a); setText(a); }}><Icon n="edit" size={18} /></button>
              <button className="icon-btn" aria-label="Xóa" onClick={() => confirm('Xóa địa chỉ này?') && run(() => api.deleteAddress(a), 'Đã xóa địa chỉ')}><Icon n="trash" size={18} /></button>
            </li>
          ))}
        </ul>
      )}
    </>
  );
}
