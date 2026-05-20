# Konfigurasi Penting

## `docker-compose.yml`

File ini adalah pusat orkestrasi semua service. Di sini didefinisikan image, port, environment, volume, network, dependency, dan healthcheck. Konfigurasi ini penting karena memastikan Nextcloud dan PostgreSQL tetap internal, sementara hanya Nginx, Grafana, dan Prometheus yang terekspos.

## `nginx/default.conf`

File ini mengatur reverse proxy ke Nextcloud dan mengelola jalur aman **HTTPS**. Konfigurasi ini penting agar akses user dienkripsi, serta meneruskan header `X-Forwarded` ke Nextcloud. Selain itu, parameter upload besar dan proxy timeout diperlukan karena Nextcloud sering dipakai untuk upload file ukuran besar.

## `monitoring/prometheus.yml`

File ini menentukan target scrape Prometheus dan memuat file `alert.rules.yml`. Penting karena tanpa target yang benar, Grafana tidak akan punya data untuk divisualisasikan.

## `monitoring/alert.rules.yml`

File ini mendefinisikan aturan peringatan (Alert Rules) yang dievaluasi Prometheus setiap siklus. Terdapat empat aturan aktif: **InstanceDown**, **HighCPUUsage**, **HighMemoryUsage**, dan **ContainerKilled**. Aturan `ContainerKilled` memanfaatkan data cAdvisor untuk mendeteksi jika ada container `mycloud-` yang mati, dan akan berstatus *Firing* jika kondisi berlangsung lebih dari 1 menit.

## Grafana datasource provisioning

Datasource provisioning membuat Grafana langsung terhubung ke Prometheus saat container pertama kali berjalan. Ini menghemat waktu setup manual saat demo.

## `.env`

File `.env` menyimpan parameter sensitif dan variabel yang bisa diganti tanpa mengubah file konfigurasi utama. Ini penting untuk menjaga fleksibilitas dan menghindari hardcode kredensial.

## `scripts/backup.sh`

Script ini penting untuk menunjukkan aspek administrasi server: backup database dan data aplikasi. Script juga menangani retensi backup agar file lama tidak menumpuk.

## `scripts/healthcheck.sh`

Script ini penting untuk troubleshooting cepat. Semua service utama bisa diperiksa dari satu command, termasuk endpoint web, status Compose, disk, dan memori.
