# MyCloud: Implementasi Private Cloud Storage Lokal Berbasis Docker dengan Reverse Proxy, Monitoring, Security, dan Backup Otomatis

## Deskripsi Proyek

MyCloud adalah proyek administrasi sistem server lokal berbasis Docker Compose yang membangun layanan private cloud storage menggunakan Nextcloud. Proyek ini menampilkan integrasi deployment layanan, reverse proxy, monitoring, keamanan dasar, backup otomatis, restore, troubleshooting, dan dokumentasi untuk demonstrasi kelas.

## Use Case

Proyek ini cocok untuk demo local private cloud pada skala kecil, pembelajaran administrasi server, dan simulasi integrasi beberapa service dalam satu host Linux.

## Fitur

- Nextcloud sebagai private cloud storage lokal
- PostgreSQL sebagai database backend
- Nginx sebagai reverse proxy
- Prometheus untuk pengumpulan metrik
- Grafana untuk visualisasi metrik
- Node Exporter untuk metrik host
- cAdvisor untuk metrik container
- Script backup database dan data Nextcloud
- Script restore dengan konfirmasi destruktif
- Script healthcheck untuk pengecekan layanan
- Dokumentasi lengkap dalam bahasa Indonesia

## Technology Stack

- Docker Compose
- Nextcloud
- PostgreSQL
- Nginx
- Prometheus
- Grafana
- Node Exporter
- cAdvisor
- Bash

## Ringkasan Arsitektur

User mengakses Nextcloud melalui Nginx di port 80. Nextcloud berkomunikasi dengan PostgreSQL di jaringan internal Docker. Prometheus mengambil metrik dari dirinya sendiri, Node Exporter, dan cAdvisor. Grafana membaca data dari Prometheus untuk dashboard monitoring.

## Kebutuhan Sistem

- Linux dengan Docker aktif
- Docker Compose plugin (`docker compose`)
- Port host tersedia:
  - 80
  - 3000
  - 9090
- RAM dan storage cukup untuk menjalankan 7 container

## Langkah Setup

1. Masuk ke folder proyek:
   ```bash
   cd /home/aether/Desktop/Project/MyCloud
   ```
2. Salin file environment:
   ```bash
   cp .env.example .env
   ```
3. Edit `.env` lalu ganti nilai `change_me`.
4. Jalankan semua service:
   ```bash
   docker compose up -d
   ```
5. Cek status container:
   ```bash
   docker compose ps
   ```

## Cara Menjalankan

```bash
docker compose up -d
```

## Cara Menghentikan

```bash
docker compose down
```

## Cara Backup

```bash
./scripts/backup.sh
```

## Cara Restore

```bash
./scripts/restore.sh backups/mycloud-backup-YYYYmmdd-HHMMSS.tar.gz
```

## Cara Healthcheck

```bash
./scripts/healthcheck.sh
```

## URL Akses

- Nextcloud: http://localhost
- Grafana: http://localhost:3000
- Prometheus: http://localhost:9090

## Catatan Keamanan

- PostgreSQL tidak diekspos ke host.
- Nextcloud tidak diekspos langsung ke host, hanya melalui Nginx.
- Kredensial disimpan di `.env`.
- Port 9090 diekspos hanya untuk demo/debugging lokal.
- Gunakan UFW bila host dipakai di jaringan bersama.

## Catatan Monitoring

- Prometheus mengumpulkan metrik host dan container.
- Grafana memakai datasource Prometheus otomatis.
- Dashboard menampilkan CPU, RAM, traffic jaringan, dan jumlah container aktif.
- Jika metrik cAdvisor terbatas, hal ini wajar karena proyek sengaja tidak memasang forbidden mount seperti `/`, `/rootfs`, atau `/var/lib/docker`.

## Demo Checklist

- [ ] `docker compose up -d`
- [ ] `docker compose ps`
- [ ] Buka Nextcloud
- [ ] Login admin
- [ ] Upload file
- [ ] Download file
- [ ] Buka Grafana
- [ ] Tampilkan target Prometheus
- [ ] Jalankan healthcheck
- [ ] Jalankan backup
- [ ] Jelaskan keamanan dasar

## Checklist Kebutuhan Proyek Akhir

- [x] Docker Compose digunakan
- [x] Nextcloud digunakan
- [x] PostgreSQL digunakan
- [x] Reverse proxy Nginx digunakan
- [x] Monitoring Prometheus + Grafana digunakan
- [x] Node Exporter dan cAdvisor disiapkan
- [x] Backup otomatis disiapkan lewat script
- [x] Restore disiapkan lewat script
- [x] Healthcheck disiapkan lewat script
- [x] Dokumentasi bahasa Indonesia tersedia
- [x] PostgreSQL tidak diekspos ke host
- [x] Nextcloud tidak diekspos langsung ke host
- [x] Named volume digunakan
- [x] Custom network digunakan
- [x] Tidak ada real secret dalam repository
- [x] Tidak ada `.gitignore`
- [x] Tidak ada `docs/laporan.md`
