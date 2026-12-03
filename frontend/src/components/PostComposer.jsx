import { useEffect, useState } from 'react';
import { api } from '../lib/api.js';
import { useToast } from '../context/Toast.jsx';
import { Field } from './ui.jsx';

// Form viết bài blog. Nếu có `bookId` thì cố định theo sách; nếu có `books` thì cho chọn.
export default function PostComposer({ bookId, books, onDone, onCancel }) {
  const notify = useToast();
  const [book, setBook] = useState(bookId || '');
  const [bookList, setBookList] = useState(books || []);

useEffect(() => {
    let active = true;
    api.blogBooks()
      .then((res) => {
        if (!active) return;
        const list = Array.isArray(res?.data) ? res.data : [];
        if (list.length > 0) setBookList(list);
      })
      .catch(() => {
        if (active && Array.isArray(books)) setBookList(books);
      });
    return () => { active = false; };
  }, []);
  const [content, setContent] = useState('');
  const [urls, setUrls] = useState('');
  const [busy, setBusy] = useState(false);

  const submit = async (e) => {
    e.preventDefault(); setBusy(true);
    const imageUrls = urls.split(/\s*[\n,]\s*/).map((s) => s.trim()).filter(Boolean);
    try {
      const res = await api.createPost({ bookId: book || undefined, content: content.trim(), imageUrls: imageUrls.length ? imageUrls : undefined });
      notify(res.message || 'Đã đăng bài thành công');
      setContent(''); setUrls('');
      onDone?.(res.data);
    } catch (err) { notify(err.message, 'error'); } finally { setBusy(false); }
  };

  const options = bookList.length > 0 ? bookList : (books || []);

  return (
    <form className="composer" onSubmit={submit}>
      {!bookId && (
  <Field label="Cuốn sách bạn muốn chia sẻ" required>
    <div className="acc-control acc-select">
      <select value={book} onChange={(e) => setBook(e.target.value)} required>
        <option value="">Chọn sách…</option>
        {options.map((b) => <option key={b.BookID} value={b.BookID}>{b.Title}</option>)}
      </select>
    </div>
  </Field>
)}
      <Field label="Nội dung" required>
        <textarea rows={4} value={content} onChange={(e) => setContent(e.target.value)} placeholder="Bạn nghĩ gì về cuốn sách này?" required />
      </Field>
      <Field label="Ảnh đính kèm" hint="(đường dẫn, mỗi dòng một ảnh — không bắt buộc)">
        <textarea rows={2} value={urls} onChange={(e) => setUrls(e.target.value)} placeholder="https://…" />
      </Field>
      <div className="row-gap">
        <button className="x-btn" disabled={busy}>{busy ? 'Đang đăng…' : 'Đăng bài'}</button>
        {onCancel && <button type="button" className="x-btn ghost" onClick={onCancel}>Hủy</button>}
      </div>
    </form>
  );
}
