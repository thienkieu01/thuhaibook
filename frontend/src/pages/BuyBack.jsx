import useContact from '../lib/useContact.js';
import { PageBanner } from '../components/Layout.jsx';

const STEPS = [
  ['01', 'Gửi thông tin sách', 'Chụp vài tấm ảnh bìa, gáy và ruột sách, kèm danh sách tên sách, tác giả, năm xuất bản rồi nhắn cho Thư Hải qua Zalo hoặc Messenger.'],
  ['02', 'Thư Hải đánh giá & báo giá', 'Bên mình xem tình trạng, độ hiếm và nhu cầu của từng đầu sách, sau đó báo giá sơ bộ cho bạn trong thời gian sớm nhất.'],
  ['03', 'Hẹn giao nhận sách', 'Nếu bạn đồng ý với giá, hai bên hẹn gửi sách qua đơn vị vận chuyển hoặc mang trực tiếp đến cửa hàng.'],
  ['04', 'Kiểm tra & thanh toán', 'Sau khi kiểm tra sách thực tế, Thư Hải chốt giá cuối và thanh toán cho bạn bằng tiền mặt hoặc chuyển khoản.'],
];

const CRITERIA = [
  ['Tình trạng sách', 'Độ mới của bìa và ruột, có rách, ố vàng, ẩm mốc, quăn gáy hay không.'],
  ['Ghi chú, viết vẽ', 'Sách còn sạch hay có chữ viết, gạch chân, tem nhãn, dấu mộc.'],
  ['Độ hiếm & nhu cầu', 'Ấn bản cũ, sách tuyệt bản hoặc đầu sách nhiều bạn đọc tìm mua sẽ được ưu tiên.'],
  ['Số lượng & thể loại', 'Sách phù hợp với kệ sách của Thư Hải và số lượng bán lại được.'],
];

const CSS = `
.bb-intro{max-width:980px;margin-bottom:40px}.bb-intro .contact-title{text-wrap:balance}
.bb-section{margin-bottom:44px}
.bb-heading{font:500 26px 'Playfair Display',serif;color:var(--wine);margin:0 0 20px}
.bb-steps{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
.bb-steps article,.bb-criteria article{border:1px solid var(--line);border-radius:8px;padding:22px;background:#fbf8f1}
.bb-steps b{display:inline-flex;align-items:center;justify-content:center;width:34px;height:34px;border-radius:50%;background:var(--green);color:#fff;font-size:12px}
.bb-steps h4,.bb-criteria h4{font:600 17px 'Playfair Display',serif;color:var(--wine);margin:14px 0 8px}
.bb-criteria h4{margin-top:0}
.bb-steps p,.bb-criteria p{font-size:13px;line-height:1.7;color:var(--muted);margin:0}
.bb-criteria{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;margin-bottom:16px}
.bb-cta{display:flex;align-items:center;justify-content:space-between;gap:24px;flex-wrap:wrap;background:#e7e2d2;border-radius:10px;padding:28px 32px}
.bb-cta .bb-heading{margin-bottom:8px}
.bb-cta .contact-intro{margin:0}
@media(max-width:1000px){.bb-steps,.bb-criteria{grid-template-columns:repeat(2,1fr)}}
@media(max-width:600px){.bb-steps,.bb-criteria{grid-template-columns:1fr}.bb-cta{padding:22px}}
`;

export default function BuyBack() {
  const info = useContact();
  return (
    <>
      <style>{CSS}</style>
      <PageBanner title="Thu mua sách cũ" crumbs={[[null, 'Thu mua sách cũ']]} />
      <main className="x-main wide">
        <section className="bb-intro">
          <div className="eyebrow"><span></span> THU MUA SÁCH CŨ</div>
          <h2 className="contact-title">Sách bạn đã đọc xong, để Thư Hải giúp nó tìm người đọc tiếp theo</h2>
          <p className="contact-intro">Thư Hải nhận thu mua sách cũ còn đọc được với quy trình đơn giản và minh bạch. Bạn chỉ cần gửi thông tin sách, bên mình sẽ đánh giá và báo giá cho bạn.</p>
        </section>

        <section className="bb-section">
          <h3 className="bb-heading">Quy trình thu mua</h3>
          <div className="bb-steps">
            {STEPS.map(([n, t, d]) => (
              <article key={n}><b>{n}</b><h4>{t}</h4><p>{d}</p></article>
            ))}
          </div>
        </section>

        <section className="bb-section">
          <h3 className="bb-heading">Tiêu chí định giá</h3>
          <div className="bb-criteria">
            {CRITERIA.map(([t, d]) => (
              <article key={t}><h4>{t}</h4><p>{d}</p></article>
            ))}
          </div>
          <p className="muted small">Giá thu mua phụ thuộc vào từng cuốn sách nên Thư Hải sẽ báo giá cụ thể sau khi xem thông tin của bạn.</p>
        </section>

        <section className="bb-cta">
          <div>
            <h3 className="bb-heading">Liên hệ để bán sách</h3>
            <p className="contact-intro">Nhắn cho Thư Hải kèm ảnh sách của bạn để được báo giá.</p>
          </div>
          <div className="row-gap">
            {info?.zaloUrl && <a className="x-btn" href={info.zaloUrl} target="_blank" rel="noreferrer">Chat qua Zalo</a>}
            {info?.messengerUrl && <a className="x-btn ghost" href={info.messengerUrl} target="_blank" rel="noreferrer">Chat qua Messenger</a>}
          </div>
        </section>
      </main>
    </>
  );
}