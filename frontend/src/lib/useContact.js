import { useEffect, useState } from 'react';
import { api } from './api.js';

let cache = null;
// Thông tin liên hệ chỉ cần tải một lần cho cả ứng dụng.
export default function useContact() {
  const [info, setInfo] = useState(cache);
  useEffect(() => {
    if (cache) return;
    api.contact().then((r) => { cache = r.data; setInfo(cache); }).catch(() => {});
  }, []);
  return info;
}
