import useContact from '../lib/useContact.js';
import { PageBanner } from '../components/Layout.jsx';
import { Loading } from '../components/ui.jsx';
import Icon from '../components/Icon.jsx';

export default function Contact() {
  const info = useContact();
  return (
    <>
      <PageBanner title="Liên hệ" crumbs={[[null, 'Liên hệ']]} />
      <main className="x-main wide">
        {!info ? <Loading /> : (
          <div className="contact-grid">
            <section>
              <div className="eyebrow"><span></span> {info.storeName?.toUpperCase()}</div>
              <h2 className="contact-title">{info.tagline}</h2>
              <p className="contact-intro">{info.introduction}</p>
              <ul className="contact-list">
                <li><Icon n="phone" size={22} /><div><small>Hotline</small><a href={`tel:${info.hotline}`}>{info.hotline}</a></div></li>
                <li><Icon n="mail" size={22} /><div><small>Email</small><a href={`mailto:${info.email}`}>{info.email}</a></div></li>
                <li><Icon n="pin" size={22} /><div><small>Địa chỉ</small><span>{info.address}</span></div></li>
              </ul>
              <div className="row-gap">
                {info.zaloUrl && <a className="x-btn" href={info.zaloUrl} target="_blank" rel="noreferrer">Nhắn Zalo</a>}
                {info.messengerUrl && <a className="x-btn ghost" href={info.messengerUrl} target="_blank" rel="noreferrer">Messenger</a>}
              </div>
            </section>
            <section className="map-wrap">
              {info.map?.embedUrl && <iframe title="Bản đồ cửa hàng" src={info.map.embedUrl} loading="lazy" referrerPolicy="no-referrer-when-downgrade" />}
            </section>
          </div>
        )}
      </main>
    </>
  );
}
