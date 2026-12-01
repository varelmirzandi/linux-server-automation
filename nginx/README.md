# Nginx Virtual Host & Reverse Proxy Lab

Konfigurasi contoh **Nginx** di lingkungan lokal Ubuntu (`127.0.0.1`) untuk memisahkan *virtual host* berdasarkan `server_name` serta meneruskan trafik ke layanan *backend* melalui `proxy_pass`.

## Berkas di Folder Ini
- `local-lab.conf` — Definisi *virtual host* / *reverse proxy* untuk lingkungan lab lokal.

## Cakupan Konfigurasi
- `portfolio.local` — Melayani situs statis langsung dari *root* `/var/www/html`.
- `iot.local` — Meneruskan trafik (*reverse proxy*) ke layanan *backend* pada `http://127.0.0.1:8080` dengan *header* `Host`, `X-Real-IP`, dan `X-Forwarded-For`.

## Pengujian Singkat
- Uji sintaks & *reload* layanan: `sudo nginx -t && sudo systemctl reload nginx`
- Cek *header* `portfolio.local`: `curl -I http://portfolio.local`
- Cek *header* `iot.local`: `curl -I http://iot.local`
