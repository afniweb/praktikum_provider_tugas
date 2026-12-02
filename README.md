# praktikum_provider_tugas — Pertemuan 6 (SQLite & Provider)

Aplikasi *Daftar Tugas Mahasiswa* berbasis Flutter yang menerapkan persistensi data lokal menggunakan *SQLite* (sqflite, path, path_provider), manajemen state *Provider*, operasi CRUD, serta simulasi sinkronisasi status tugas.

## Fitur Utama
- *CRUD Tugas*: Tambah tugas baru, tampilkan daftar tugas, ubah status selesai/belum selesai, dan hapus tugas.
- *Persistensi Lokal SQLite*: Data tugas dan statusnya tetap tersimpan setelah aplikasi ditutup dan dibuka kembali.
- *Status & Simulasi Sinkronisasi: Setiap tugas memiliki indikator status sinkronisasi (Belum tersinkron / Tersinkron) dan tombol **Sinkronkan* untuk memperbarui status is_synced menjadi 1.

## Skema Tabel SQLite (tasks)
| Kolom | Tipe Data | Keterangan |
| :--- | :--- | :--- |
| id | INTEGER PRIMARY KEY AUTOINCREMENT | ID unik tugas |
| title | TEXT | Judul/nama tugas |
| is_done | INTEGER | Status selesai (1 = selesai, 0 = belum) |
| updated_at | TEXT | Waktu pembaruan terakhir |
| is_synced | INTEGER | Status sinkronisasi (0 = belum, 1 = tersinkron) |

## Struktur Folder Utama (lib/)
- database_helper.dart — Inisialisasi database SQLite dan pembuatan tabel tasks.
- task.dart — Model data tugas.
- task_repository.dart — Operasi akses database (insertTask, getAllTasks/getTasks, updateTaskStatus, deleteTask, markAsSynced/syncAllTasks).
- task_provider.dart — State management dengan ChangeNotifier yang menghubungkan UI dengan repository.
- main.dart — Antarmuka aplikasi Daftar Tugas Mahasiswa.

## Cara Menjalankan
1. Pastikan dependensi terpasang:
   ```bash
   flutter pub get