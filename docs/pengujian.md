# Template Pengujian MyCloud

| No | Pengujian | Tujuan | Langkah/Command | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|---|
| 1 | Validasi docker compose | Memastikan file Compose valid | `docker compose config` | Konfigurasi valid tanpa error | Diisi saat pengujian | Belum diuji |
| 2 | Menjalankan semua container | Memastikan semua service dapat start | `docker compose up -d` | Semua container berjalan | Diisi saat pengujian | Belum diuji |
| 3 | Akses Nextcloud melalui Nginx | Memastikan reverse proxy berjalan | Buka `https://localhost` | Halaman Nextcloud tampil | Diisi saat pengujian | Belum diuji |
| 4 | Login admin Nextcloud | Memastikan akun admin dapat dipakai | Login via browser | Login berhasil | Diisi saat pengujian | Belum diuji |
| 5 | Upload file | Memastikan fungsi upload berjalan | Upload file dari browser | File berhasil diunggah | Diisi saat pengujian | Belum diuji |
| 6 | Download file | Memastikan fungsi download berjalan | Download file dari browser | File berhasil diunduh | Diisi saat pengujian | Belum diuji |
| 7 | PostgreSQL tidak terekspos ke host | Memastikan database internal only | Cek `ss -tulpn` / `docker compose ps` | Tidak ada bind port 5432 | Diisi saat pengujian | Belum diuji |
| 8 | Nextcloud tidak terekspos langsung ke host | Memastikan akses hanya via Nginx | Cek `docker compose ps` | Tidak ada bind port Nextcloud | Diisi saat pengujian | Belum diuji |
| 9 | Akses Grafana | Memastikan UI Grafana berjalan | Buka `http://localhost:3000` | Halaman Grafana tampil | Diisi saat pengujian | Belum diuji |
| 10 | Akses Prometheus | Memastikan UI Prometheus berjalan | Buka `http://localhost:9090` | Halaman Prometheus tampil | Diisi saat pengujian | Belum diuji |
| 11 | Prometheus target aktif | Memastikan target monitoring hidup | Buka `http://localhost:9090/targets` | Target utama status UP | Diisi saat pengujian | Belum diuji |
| 12 | Prometheus Alert bekerja | Memastikan sistem deteksi dini jalan | Hentikan container lalu cek `http://localhost:9090/alerts` | Alert ContainerKilled muncul | Diisi saat pengujian | Belum diuji |
| 13 | Backup berjalan | Memastikan script backup bekerja | `./scripts/backup.sh` | Arsip backup terbentuk | Diisi saat pengujian | Belum diuji |
| 14 | Restore berjalan | Memastikan script restore bekerja | `./scripts/restore.sh <arsip>` | Data berhasil dipulihkan | Diisi saat pengujian | Belum diuji |
| 15 | Healthcheck berjalan | Memastikan script healthcheck bekerja | `./scripts/healthcheck.sh` | Status layanan tampil | Diisi saat pengujian | Belum diuji |
| 16 | Firewall rule dicek | Memastikan rule UFW sesuai | `sudo ufw status` | Rule port demo terlihat | Diisi saat pengujian | Belum diuji |
