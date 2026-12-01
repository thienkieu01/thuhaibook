import { useEffect, useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { useCart } from '../context/Cart.jsx';
import { useToast } from '../context/Toast.jsx';
import { PageBanner } from '../components/Layout.jsx';
import { Cover, Empty, Loading } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';
import { money } from '../lib/format.js';

export default function Cart() {
  const cart = useCart();
  const notify = useToast();
  const nav = useNavigate();
  const [busy, setBusy] = useState('');
  const available = cart.items.filter((i) => i.isAvailable);
  const gone = cart.items.length - available.length;
  useEffect(() => { cart.reload(); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const remove = async (id) => {
    setBusy(id);
    try { await cart.remove(id); notify('Đã bỏ bản sách khỏi giỏ'); } catch (e) { notify(e.message, 'error'); } finally { setBusy(''); }
  };

  return (
    <>
      <PageBanner title="Giỏ hàng" crumbs={[[null, 'Giỏ hàng']]} />
      <main className="x-main wide">
        {cart.loading && cart.items.length === 0 ? <Loading /> : cart.items.length === 0 ? (
          <Empty icon="cart" title="Giỏ hàng đang trống" text="Chọn một bản sách bạn yêu thích để bắt đầu.">
            <Link to="/books" className="acc-btn acc-btn-inline">Khám phá sách</Link>
          </Empty>
        ) : (
          <div className="cart-layout">
            <ul className="cart-list">
              {cart.items.map((i) => (
                <li key={i.copyId} className={i.isAvailable ? '' : 'unavailable'}>
                  <Cover src={i.image} title={i.bookTitle} className="cart-img" />
                  <div className="cart-info">
                    <h3>{i.bookTitle}</h3>
                    <p className="muted">Độ mới {i.conditionPercent}%{i.damageDescription ? ` · ${i.damageDescription}` : ''}</p>
                    {!i.isAvailable && <span className="x-chip bad">Bản sách này đã được bán</span>}
                  </div>
                  <strong>{money(i.price)}</strong>
                  <button className="icon-btn" onClick={() => remove(i.copyId)} disabled={busy === i.copyId} aria-label="Bỏ khỏi giỏ"><Icon n="trash" size={19} /></button>
                </li>
              ))}
            </ul>
            <aside className="summary">
              <h3>Tóm tắt giỏ hàng</h3>
              <div className="sum-row"><span>Số bản sách</span><b>{available.length}</b></div>
              <div className="sum-row"><span>Tạm tính</span><b>{money(cart.subTotal)}</b></div>
              <p className="muted small">Phí giao hàng và dịch vụ đi kèm được tính ở bước thanh toán.</p>
              {gone > 0 && <p className="x-note warn">{gone} bản sách không còn khả dụng, hãy bỏ khỏi giỏ để tiếp tục.</p>}
              <button className="x-btn block" disabled={available.length === 0 || gone > 0} onClick={() => nav('/checkout')}>Tiến hành đặt hàng <Icon n="arrowRight" size={18} /></button>
              <Link to="/books" className="acc-link center">Tiếp tục chọn sách</Link>
            </aside>
          </div>
        )}
      </main>
    </>
  );
}
