import React from 'react';
import { createRoot } from 'react-dom/client';
import { BrowserRouter } from 'react-router-dom';
import './style.css';
import './profile.css';
import './app.css';
import App from './App.jsx';
import { AuthProvider } from './context/Auth.jsx';
import { CartProvider } from './context/Cart.jsx';
import { ToastProvider } from './context/Toast.jsx';

createRoot(document.getElementById('root')).render(
  <React.StrictMode>
    <BrowserRouter>
      <ToastProvider>
        <AuthProvider>
          <CartProvider>
            <App />
          </CartProvider>
        </AuthProvider>
      </ToastProvider>
    </BrowserRouter>
  </React.StrictMode>,
);
