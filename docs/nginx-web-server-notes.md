# Catatan Operasional Nginx & Web Server

## 1. Alur Aman Update Konten / Aset Web
1. Jalankan build statis terlebih dahulu agar aset dan chunk terbaru siap.
2. Uji konfigurasi Nginx sebelum reload: `sudo nginx -t`.
3. Sinkronkan file build ke web root (`rsync -av --delete`) lalu `sudo systemctl reload nginx`.
4. Di browser, lakukan *hard refresh* (`Ctrl+Shift+R`) agar perubahan logo, favicon, atau CSS tidak tertahan cache lama.

## 2. Diagnostik Cepat Saat Tampilan / Layanan Bermasalah
- Cek status layanan: `systemctl status nginx --no-pager`
- Pantau log error Nginx: `sudo tail -n 50 /var/log/nginx/error.log`
- Pantau log journal layanan: `journalctl -u nginx.service -n 30 --no-pager`
