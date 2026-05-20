# Topologi MyCloud

## Diagram Topologi

```text
[User Browser]
      |
      v
[Host Machine]
 Port 80/443      Port 3000        Port 9090
   |               |                |
   v               v                v
[Nginx]        [Grafana]       [Prometheus]
   |               |                |
   v               |                |
[Nextcloud]        |                |
   |               |                |
   v               v                v
[PostgreSQL]   [Prometheus] <- [Node Exporter]
                         \ <- [cAdvisor]

[Backup Script] -> [Nextcloud Data + PostgreSQL Dump]
```

## Penjelasan Alur Trafik

- User mengakses Nextcloud melalui browser ke `https://localhost`.
- Request masuk ke Nginx pada port 443 (atau di-redirect dari port 80).
- Nginx meneruskan request ke container Nextcloud di jaringan internal Docker.
- Nextcloud menyimpan metadata, user, dan data relasional ke PostgreSQL.
- Prometheus mengambil metrik dari dirinya sendiri, Node Exporter, dan cAdvisor.
- Grafana membaca data dari Prometheus lalu menampilkan visualisasi dashboard.
- Script backup membuat dump PostgreSQL dan arsip data Nextcloud ke folder `backups/`.
