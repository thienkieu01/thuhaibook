import { createContext, useCallback, useContext, useEffect, useMemo, useState } from 'react';
import { api } from '../lib/api.js';
import { useAuth } from './Auth.jsx';

const CartCtx = createContext(null);
export const useCart = () => useContext(CartCtx);

export function CartProvider({ children }) {
  const { user } = useAuth();
  const [items, setItems] = useState([]);
  const [subTotal, setSubTotal] = useState(0);
  const [loading, setLoading] = useState(false);

  const apply = (res) => { setItems(res.data.items || []); setSubTotal(res.data.subTotal || 0); };

  const reload = useCallback(async () => {
    if (!user) { setItems([]); setSubTotal(0); return; }
    setLoading(true);
    try { apply(await api.cart()); } catch { /* giữ giỏ cũ */ } finally { setLoading(false); }
  }, [user]);

  useEffect(() => { reload(); }, [reload]);

  const add = async (copyId) => apply(await api.addToCart(copyId));
  const remove = async (copyId) => apply(await api.removeFromCart(copyId));

  const value = useMemo(() => ({
    items, subTotal, loading, count: items.length, reload, add, remove,
    has: (copyId) => items.some((i) => i.copyId === copyId),
  }), [items, subTotal, loading, reload]);
  return <CartCtx.Provider value={value}>{children}</CartCtx.Provider>;
}
