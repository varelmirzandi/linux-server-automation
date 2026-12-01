# Linux Server Automation & Hardening

Kumpulan skrip Bash, *playbook* **Ansible**, konfigurasi **Nginx**, contoh **Docker Compose**, serta unit **systemd** untuk otomasi administrasi, *hardening* dasar, *reverse proxy*, dan pemantauan layanan server Linux.

## Struktur Direktori
- `scripts/`
  - `lab-healthcheck.sh` — Pemeriksaan kesehatan lingkungan lab (layanan, *endpoint*, sertifikat TLS, memori).
  - `service-check.sh` — Pengecekan status layanan sistem.
  - `system-health-check.sh` — Pemeriksaan kondisi dasar sistem/sumber daya Linux.
- `ansible/`
  - `site.yml` — *Playbook* utama orkestrasi konfigurasi server.
  - `hardening-basic.yml` — *Playbook* pengamanan dasar sistem dan akses.
- `nginx/`
  - `local-lab.conf` — Konfigurasi *virtual host* / *reverse proxy* untuk lab lokal.
  - `README.md` — Catatan penggunaan konfigurasi Nginx.
- `docker/`
  - `compose.example.yml` — Contoh definisi layanan berbasis Docker Compose.
- `systemd/`
  - `iot-telemetry.service` — Unit layanan `systemd` untuk *daemon* telemetri IoT.

## Panduan Penggunaan Singkat
- **Menjalankan skrip pemeriksaan:** `chmod +x scripts/*.sh && ./scripts/lab-healthcheck.sh`
- **Menjalankan Ansible playbook:** `ansible-playbook ansible/site.yml --check`
- **Validasi konfigurasi Nginx:** `sudo nginx -t`

## Catatan Keamanan & Pemeliharaan
- Simpan kredensial, kunci privat, token, dan alamat sensitif di luar repositori atau pastikan sudah tercakup dalam `.gitignore`.
- Sesuaikan *path*, nama *service*, dan parameter lingkungan sebelum diterapkan ke *host* baru.
