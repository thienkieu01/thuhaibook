import { createContext, useCallback, useContext, useEffect, useMemo, useState } from 'react';
import { api, getToken, setToken } from '../lib/api.js';

const AuthCtx = createContext(null);
export const useAuth = () => useContext(AuthCtx);

// Chuẩn hóa user từ /auth/me (PascalCase) và /auth/login (camelCase).
const fromMe = (u) => ({
  id: u.UserID, username: u.Username, email: u.Email, phone: u.Phone,
  firstName: u.FirstName, lastName: u.LastName, avatar: u.Avatar, role: u.Role,
  fullName: [u.LastName, u.FirstName].filter(Boolean).join(' ') || u.Username,
});

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(!!getToken());

  const refresh = useCallback(async () => {
    if (!getToken()) { setUser(null); setLoading(false); return null; }
    try {
      const res = await api.me();
      const u = fromMe(res.data);
      setUser(u);
      return u;
    } catch {
      setToken(null); setUser(null);
      return null;
    } finally { setLoading(false); }
  }, []);

  useEffect(() => { refresh(); }, [refresh]);
  useEffect(() => {
    const onExpired = () => { setToken(null); setUser(null); };
    window.addEventListener('thuhai:unauthorized', onExpired);
    return () => window.removeEventListener('thuhai:unauthorized', onExpired);
  }, []);

  const finishAuth = async (res) => { setToken(res.accessToken); return refresh(); };
  const login = async (usernameOrEmail, password) => finishAuth(await api.login({ usernameOrEmail, password }));
  const register = async (data) => finishAuth(await api.register(data));
  const logout = () => { setToken(null); setUser(null); };

  const value = useMemo(() => ({ user, loading, login, register, logout, refresh }), [user, loading, refresh]);
  return <AuthCtx.Provider value={value}>{children}</AuthCtx.Provider>;
}
