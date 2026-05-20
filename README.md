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

User mengakses Nextcloud melalui Nginx di jalur aman HTTPS (port 443). Nextcloud berkomunikasi dengan PostgreSQL di jaringan internal Docker. Prometheus mengambil metrik dari dirinya sendiri, Node Exporter, dan cAdvisor. Prometheus juga mengevaluasi *Alert Rules* (seperti `ContainerKilled`) untuk sistem deteksi dini. Grafana membaca data dari Prometheus untuk visualisasi monitoring.

## Kebutuhan Sistem

- Linux dengan Docker aktif
- Docker Compose plugin (`docker compose`)
- Port host tersedia:
  - 80 (HTTP Redirect)
  - 443 (HTTPS)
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

- Nextcloud: https://localhost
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
- cAdvisor memakai mount standar read-only ke beberapa path host (`/`, `/var/run`, `/sys`, `/var/lib/docker`, `/dev/disk`) agar metrik container lebih lengkap untuk demo. Ini cocok untuk lab lokal, bukan konfigurasi paling ketat untuk produksi.

## Demo Checklist

- [ ] `docker compose up -d`
- [ ] `docker compose ps`
- [ ] Akses Nextcloud (Abaikan peringatan SSL self-signed jika muncul)
- [ ] Login admin
- [ ] Upload file
- [ ] Download file
- [ ] Buka Grafana
- [ ] Tampilkan target Prometheus
- [ ] Tampilkan Prometheus Alerts (ContainerKilled demo)
- [ ] Jalankan healthcheck
- [ ] Jalankan backup
- [ ] Jelaskan keamanan dasar

## Checklist Kebutuhan Proyek Akhir

- [x] Docker Compose digunakan
- [x] Nextcloud digunakan
- [x] PostgreSQL digunakan
- [x] Reverse proxy Nginx digunakan (dengan enkripsi HTTPS & HSTS)
- [x] Monitoring Prometheus + Grafana digunakan
- [x] Node Exporter dan cAdvisor disiapkan
- [x] Alert Rules (InstanceDown, ContainerKilled, HighCPU, HighMemory) dikonfigurasi
- [x] Backup otomatis disiapkan lewat script
- [x] Restore disiapkan lewat script
- [x] Healthcheck disiapkan lewat script
- [x] Dokumentasi bahasa Indonesia tersedia
- [x] PostgreSQL tidak diekspos ke host
- [x] Nextcloud tidak diekspos langsung ke host
- [x] Named volume digunakan
- [x] Custom network digunakan