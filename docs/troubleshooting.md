# Troubleshooting MyCloud

| Masalah | Kemungkinan Penyebab | Solusi | Command Verifikasi |
|---|---|---|---|
| Port 80 already used | Ada web server lain memakai port 80 | Hentikan service lama atau ganti port host Nginx | `sudo ss -tulpn | grep :80` |
| Port 3000 already used | Ada service lain memakai port 3000 | Hentikan service lama atau ganti port Grafana | `sudo ss -tulpn | grep :3000` |
| Port 9090 already used | Ada service lain memakai port 9090 | Hentikan service lama atau ganti port Prometheus | `sudo ss -tulpn | grep :9090` |
| Docker permission denied | User belum masuk grup docker atau daemon mati | Jalankan dengan user yang punya izin atau aktifkan Docker | `docker info` |
| Nextcloud cannot connect to PostgreSQL | Kredensial salah atau PostgreSQL belum sehat | Cek `.env`, log container, dan healthcheck postgres | `docker compose logs postgres nextcloud` |
| Nginx 502 Bad Gateway | Nextcloud belum siap atau service down | Tunggu boot Nextcloud atau cek log Nginx/Nextcloud | `docker compose logs nginx nextcloud` |
| Grafana cannot connect to Prometheus | Datasource salah atau Prometheus belum jalan | Cek provisioning dan status Prometheus | `docker compose logs grafana prometheus` |
| Prometheus target down | Exporter atau cAdvisor tidak jalan | Cek status target dan log target terkait | `curl -s http://localhost:9090/api/v1/targets` |
| Backup script permission denied | Script belum executable | Beri permission execute pada script | `ls -l scripts/backup.sh` |
| UFW blocks access | Rule firewall belum dibuka | Tambahkan allow untuk 80, 443, 3000, 9090 | `sudo ufw status` |
| Container keeps restarting | Konfigurasi salah, env salah, atau healthcheck gagal | Cek log container dan compose config | `docker compose ps && docker compose logs` |
| .env not found | File `.env` belum dibuat | Salin `.env.example` menjadi `.env` | `ls -la .env .env.example` |
| Alert tidak muncul di Prometheus | File `alert.rules.yml` belum di-mount ke container | Pastikan volume mount ada di `docker-compose.yml` lalu restart prometheus | `docker compose restart prometheus` |
