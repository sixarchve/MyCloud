# Monitoring MyCloud

## Peran Tiap Komponen

### Prometheus
Prometheus mengumpulkan metrik dari target yang sudah didefinisikan pada `prometheus.yml`.

### Grafana
Grafana menampilkan data dari Prometheus dalam bentuk dashboard yang lebih mudah dibaca saat demo.

### Node Exporter
Node Exporter mengumpulkan metrik host seperti CPU, RAM, disk, dan jaringan.

### cAdvisor
cAdvisor mengumpulkan metrik container Docker seperti aktivitas container dan statistik dasar resource.

## Cara Membuka Dashboard

1. Buka `http://localhost:3000`
2. Login dengan user/password Grafana dari `.env`
3. Buka dashboard `MyCloud Docker Monitoring`

## Metrik Demo yang Berguna

- CPU usage
- RAM usage
- Network traffic
- Jumlah container aktif

## Sistem Peringatan (Alerts)

Prometheus telah dikonfigurasi dengan `alert.rules.yml` untuk mendeteksi masalah secara otomatis:
- **InstanceDown**: Peringatan kritis jika ada target/exporter yang tidak bisa dihubungi Prometheus selama lebih dari 1 menit.
- **HighCPUUsage**: Peringatan jika CPU host di atas 80%.
- **HighMemoryUsage**: Peringatan jika RAM host hampir penuh (>90%).
- **ContainerKilled**: Peringatan kritis jika ada container `mycloud-` yang tiba-tiba berhenti atau hilang dari pantauan cAdvisor.

Anda bisa melihat status peringatan aktif di `http://localhost:9090/alerts`.

## Skenario Demo Monitoring

1. Buka Grafana.
2. Buka Nextcloud di tab lain.
3. Upload file kecil ke Nextcloud.
4. Kembali ke Grafana.
5. Tunjukkan perubahan grafik CPU, RAM, atau traffic jaringan.
6. Buka Prometheus Targets di `http://localhost:9090/targets` untuk menunjukkan target aktif.
