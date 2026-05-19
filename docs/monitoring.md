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

## Skenario Demo Monitoring

1. Buka Grafana.
2. Buka Nextcloud di tab lain.
3. Upload file kecil ke Nextcloud.
4. Kembali ke Grafana.
5. Tunjukkan perubahan grafik CPU, RAM, atau traffic jaringan.
6. Buka Prometheus Targets di `http://localhost:9090/targets` untuk menunjukkan target aktif.
