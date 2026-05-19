# Konfigurasi Penting

## `docker-compose.yml`

File ini adalah pusat orkestrasi semua service. Di sini didefinisikan image, port, environment, volume, network, dependency, dan healthcheck. Konfigurasi ini penting karena memastikan Nextcloud dan PostgreSQL tetap internal, sementara hanya Nginx, Grafana, dan Prometheus yang terekspos.

## `nginx/default.conf`

File ini mengatur reverse proxy ke Nextcloud. Konfigurasi ini penting agar akses user selalu melalui satu entry point. Selain itu, parameter upload besar dan proxy timeout diperlukan karena Nextcloud sering dipakai untuk upload file ukuran besar.

## `monitoring/prometheus.yml`

File ini menentukan target scrape Prometheus. Penting karena tanpa target yang benar, Grafana tidak akan punya data untuk divisualisasikan.

## Grafana datasource provisioning

Datasource provisioning membuat Grafana langsung terhubung ke Prometheus saat container pertama kali berjalan. Ini menghemat waktu setup manual saat demo.

## `.env`

File `.env` menyimpan parameter sensitif dan variabel yang bisa diganti tanpa mengubah file konfigurasi utama. Ini penting untuk menjaga fleksibilitas dan menghindari hardcode kredensial.

## `scripts/backup.sh`

Script ini penting untuk menunjukkan aspek administrasi server: backup database dan data aplikasi. Script juga menangani retensi backup agar file lama tidak menumpuk.

## `scripts/healthcheck.sh`

Script ini penting untuk troubleshooting cepat. Semua service utama bisa diperiksa dari satu command, termasuk endpoint web, status Compose, disk, dan memori.
