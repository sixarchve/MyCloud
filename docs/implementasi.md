# Implementasi MyCloud

## Langkah Implementasi

1. Install Docker pada host Linux.
2. Install Docker Compose plugin jika belum tersedia.
3. Buka folder proyek:
   ```bash
   cd /home/aether/Desktop/Project/MyCloud
   ```
4. Salin file environment:
   ```bash
   cp .env.example .env
   ```
5. Edit file `.env` dan ganti semua nilai `change_me`.
6. Jalankan semua service:
   ```bash
   docker compose up -d
   ```
7. Cek status container:
   ```bash
   docker compose ps
   ```
8. Akses Nextcloud melalui browser di `https://localhost` (Abaikan peringatan SSL jika menggunakan cert mandiri).
9. Akses Grafana di `http://localhost:3000`.
10. Akses Prometheus di `http://localhost:9090`.
11. Jalankan healthcheck:
    ```bash
    ./scripts/healthcheck.sh
    ```
12. Jalankan backup:
    ```bash
    ./scripts/backup.sh
    ```
