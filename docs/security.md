# Keamanan Dasar MyCloud

## Prinsip Keamanan yang Dipakai

- PostgreSQL hanya berjalan di jaringan internal Docker dan tidak dibuka ke host.
- Nextcloud hanya diakses melalui Nginx.
- Kredensial disimpan di file `.env`, bukan hardcode di `docker-compose.yml`.
- Docker network `cloud_network` membantu isolasi antarservice.
- Port 9090 untuk Prometheus dibuka hanya untuk kebutuhan demo/debugging lokal.

## Rekomendasi UFW

```bash
sudo ufw allow 80/tcp
sudo ufw allow 3000/tcp
sudo ufw allow 9090/tcp
sudo ufw enable
sudo ufw status
```

## Manajemen User di Nextcloud

- Gunakan akun admin hanya untuk administrasi.
- Buat user terpisah untuk pengguna biasa jika diperlukan saat demo.
- Ganti password default setelah `.env` disalin.

## Keamanan Backup

- Simpan hasil backup di folder `backups/`.
- Jangan unggah arsip backup ke tempat publik.
- Jika backup dipindah ke media lain, gunakan storage yang aman.
- Restore dibuat destruktif dan memerlukan konfirmasi eksplisit untuk mengurangi risiko salah operasi.
