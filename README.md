# Linux Server Automation & Hardening

Kumpulan skrip Bash, *playbook* **Ansible**, konfigurasi **Nginx**, contoh **Docker Compose**, serta unit **systemd** untuk otomasi administrasi, *hardening* dasar, *reverse proxy* / *static web sync*, dan pemantauan layanan server Linux.

## Struktur Direktori
- `scripts/`
  - `lab-healthcheck.sh` — Pemeriksaan kesehatan lingkungan lab (layanan, *endpoint*, TLS, memori).
  - `service-check.sh` — Pengecekan status layanan sistem.
  - `system-health-check.sh` — Pemeriksaan kondisi dasar sistem dan sumber daya Linux.
  - `sync-static-web.sh` — Validasi konfigurasi Nginx (`nginx -t`), sinkronisasi *static build* (`rsync --delete`), dan *reload* layanan.
- `ansible/`
  - `site.yml` & `hardening-basic.yml` — *Playbook* orkestrasi dan *hardening* dasar server.
  - `inventory.example.ini` — Contoh *inventory* target *host*.
- `nginx/`
  - `local-lab.conf` & `portfolio-local.conf.example` — Contoh konfigurasi *virtual host* / *reverse proxy* dan *static site* lokal.
- `docker/` — `compose.example.yml` untuk definisi layanan berbasis Docker Compose.
- `systemd/` — `iot-telemetry.service` untuk manajemen *daemon* telemetri.
- `config/` — `lab.env.example` untuk variabel target layanan dan ambang peringatan.
- `docs/` — Catatan operasional Nginx/web server (`nginx-web-server-notes.md`) dan rangkuman Docker & Ansible (`docker-ansible-lab-notes.md`).

## Panduan Penggunaan Singkat
- Salin berkas `*.example` ke berkas konfigurasi lokal (yang diabaikan Git) lalu sesuaikan parameter *host*/layanan.
- Uji skrip sebelum otomatisasi penuh: `chmod +x scripts/*.sh && ./scripts/lab-healthcheck.sh`.
- Uji *playbook* Ansible secara *check/dry-run* terlebih dahulu: `ansible-playbook -i ansible/inventory.example.ini ansible/site.yml --check`.
