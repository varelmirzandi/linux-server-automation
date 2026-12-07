# Catatan Lab: Docker & Otomasi Ansible

## 1. Docker (Container, Volume, Network & Compose)
- **Setup & Verifikasi:** Instalasi paket resmi Docker, verifikasi versi/info daemon (`docker version`, `docker info`), dan pengujian container dasar.
- **Manajemen Resource:** Pengelolaan siklus hidup container, volume/mount data, jaringan container, serta multi-service orchestration menggunakan Docker Compose.
- **Operasional & Keamanan:** Pemantauan log & health check container, penerapan praktik keamanan dasar, serta pembersihan resource yang tidak terpakai.

## 2. Ansible (Configuration Management & Automation)
- **Struktur Inti:** Pengaturan `inventory`, perintah `ad-hoc`, serta penyusunan `playbook`, `task`, `role`, `variable`, `loop`, `conditional`, template Jinja2, dan `handler`.
- **Alur Kerja Aman:** Uji sintaks/dry-run sebelum eksekusi penuh, jaga idempotency task, dan pastikan perubahan konfigurasi layanan terverifikasi setelah run.
