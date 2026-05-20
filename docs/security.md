# Keamanan Dasar MyCloud

## Prinsip Keamanan yang Dipakai

- Lalu lintas menuju Nextcloud dienkripsi penuh menggunakan **HTTPS** via SSL/TLS.
- Nginx dikonfigurasi dengan kebijakan keamanan ketat termasuk HSTS (`Strict-Transport-Security`).
- Konfigurasi *Trusted Proxies* diterapkan agar Nextcloud mempercayai Reverse Proxy dan menghindari *IP spoofing*.
- PostgreSQL hanya berjalan di jaringan internal Docker dan tidak dibuka ke host.
- Nextcloud hanya diakses melalui Nginx (yang meneruskan trafik secara aman).
- Kredensial disimpan di file `.env`, bukan hardcode di `docker-compose.yml`.
- Docker network `cloud_network` membantu isolasi antarservice.
- Port 9090 untuk Prometheus dibuka hanya untuk kebutuhan demo/debugging lokal.
- cAdvisor memakai mount standar read-only ke beberapa path host (`/`, `/var/run`, `/sys`, `/var/lib/docker`, `/dev/disk`) agar metrik container lebih lengkap. Ini meningkatkan visibilitas monitoring, tetapi memberi container cAdvisor akses baca lebih luas ke host. Gunakan hanya untuk lab/demo lokal.

## Rekomendasi UFW

```bash
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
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
