# Дипломын судалгааны ажлын хавсралт

**BorgBackup, Restic хэрэгслүүдийг ашиглан серверийн өгөгдлийг шифрлэх, давхардал арилгах (Deduplication) автомат нөөцлөлтийн систем ажиллуулах**

Энд бакалаврын судалгааны ажлын туршилтын нэмэлт зураг, хэмжилтийн лог бүртгэлийг ангилан байршуулсан. D1, D2, D3 нь тайланд ашигласан өгөгдлийн багцын тэмдэглэгээ юм.

## Хавсралтын агуулга

### Нөөцлөх, сэргээх гүйцэтгэл

[Директорыг нээх](01-performance/)

| Зураг | Тайлбар |
|---|---|
| [app-borg-d1-t3.png](01-performance/app-borg-d1-t3.png) | BorgBackup — D1, шинэ файл нэмсэн нөөцлөлт (T3) |
| [app-restic-d2-t2.png](01-performance/app-restic-d2-t2.png) | Restic — D2, өөрчлөлтгүй давтан нөөцлөлт (T2) |
| [app-restic-d2-t3.png](01-performance/app-restic-d2-t3.png) | Restic — D2, шинэ файл нэмсэн нөөцлөлт (T3) |
| [app-restic-d2-compression.png](01-performance/app-restic-d2-compression.png) | Restic — D2, өгөгдлийг шахах горимын статистик (T4) |
| [app-borg-d2-encryption.png](01-performance/app-borg-d2-encryption.png) | BorgBackup — D2, шифрлэлтийн нөлөөллийн хэмжилт (T6) |
| [app-tar-d2-ssh.png](01-performance/app-tar-d2-ssh.png) | Tar/Gzip — D2, SSH холболттой нөөцлөлт |
| [app-borg-d3-t3.png](01-performance/app-borg-d3-t3.png) | BorgBackup — D3, T3 нөөцлөлт |
| [app-restic-d3-stats.png](01-performance/app-restic-d3-stats.png) | Restic — D3, хадгалсан өгөгдлийн хэмжээ |
| [app-restic-d3-restore.png](01-performance/app-restic-d3-restore.png) | Restic — D3, өгөгдөл сэргээх хэмжилт (T5) |
| [app-tar-d3-restore.png](01-performance/app-tar-d3-restore.png) | Tar/Gzip — D3, өгөгдөл сэргээх хэмжилт (T5) |

### Нөөц өгөгдлийн хамгаалалт

[Директорыг нээх](02-protection/)

| Зураг | Тайлбар |
|---|---|
| [app-borg-rollback-check.png](02-protection/app-borg-rollback-check.png) | BorgBackup — өмнөх төлөвт буцаасны дараах шалгалт |
| [app-minio-object-versions.png](02-protection/app-minio-object-versions.png) | MinIO — объектын хувилбарууд, устгах тэмдэглэгээ |
| [app-restic-rollback-check.png](02-protection/app-restic-rollback-check.png) | Restic — өмнөх төлөвт сэргээсний дараах шалгалт |

### Автомат нөөцлөлт

[Директорыг нээх](03-automation/)

| Зураг | Тайлбар |
|---|---|
| [app-borg-flock.png](03-automation/app-borg-flock.png) | BorgBackup — давхар ажиллуулахаас сэргийлэх түгжээний шалгалт |
| [app-restic-flock.png](03-automation/app-restic-flock.png) | Restic — давхар ажиллуулахаас сэргийлэх түгжээний шалгалт |
| [app-retention-five.png](03-automation/app-retention-five.png) | Сүүлийн таван нөөцийг хадгалах бодлогын үр дүн |
| [app-borg-retention-log.png](03-automation/app-borg-retention-log.png) | BorgBackup — хадгалалтын бодлогын лог бүртгэл |
| [app-restic-retention-log.png](03-automation/app-restic-retention-log.png) | Restic — хадгалалтын бодлогын лог бүртгэл |

### Файлын агуулга өөрчлөх туршилт (T7)

[Директорыг нээх](04-file-modification/)

| Зураг | Тайлбар |
|---|---|
| [app-t7-modified-files.png](04-file-modification/app-t7-modified-files.png) | Өөрчлөлт оруулсан файлын бүртгэл |
| [app-t7-storage-stats.png](04-file-modification/app-t7-storage-stats.png) | Өөрчлөлтийн дараах хадгалсан өгөгдлийн хэмжээ |
| [app-t7-verify.png](04-file-modification/app-t7-verify.png) | Сэргээсэн файлын бүрэн бүтэн байдлын шалгалт |

### Үндсэн серверийн доголдлын туршилт

[Директорыг нээх](05-disaster-recovery/)

| Зураг | Тайлбар |
|---|---|
| [app-recovery-server-spec.png](05-disaster-recovery/app-recovery-server-spec.png) | Сэргээх серверийн үзүүлэлт |
| [app-recovery-server-network.png](05-disaster-recovery/app-recovery-server-network.png) | Сэргээх серверийн сүлжээний тохиргоо, холболтын шалгалт |

### Bash скриптүүд

[Директорыг нээх](06-scripts/)

| Файл | Тайлбар |
|---|---|
| [borg-backup.png](06-scripts/borg-backup.png) | BorgBackup — нөөцлөх скриптийн эхний хэсэг |
| [borg-backup-2.png](06-scripts/borg-backup-2.png) | BorgBackup — нөөцлөх скриптийн үргэлжлэл |
| [borg_backup.sh](06-scripts/borg_backup.sh) | BorgBackup — хоёр зургаас нэгтгэсэн Bash эх код |
| [restic-backup.png](06-scripts/restic-backup.png) | Restic — нөөцлөх скрипт |
| [restic_backup.sh](06-scripts/restic_backup.sh) | Restic — нөөцлөх скриптийн эх код |
| [borg-maintenance.png](06-scripts/borg-maintenance.png) | BorgBackup — хадгалалтын бодлого хэрэгжүүлэх скрипт |
| [borg_maintenance.sh](06-scripts/borg_maintenance.sh) | BorgBackup — хадгалалтын бодлого хэрэгжүүлэх скриптийн эх код |
| [restic-maintenance.png](06-scripts/restic-maintenance.png) | Restic — хадгалалтын бодлого хэрэгжүүлэх скрипт |
| [restic_maintenance.sh](06-scripts/restic_maintenance.sh) | Restic — хадгалалтын бодлого хэрэгжүүлэх скриптийн эх код |

