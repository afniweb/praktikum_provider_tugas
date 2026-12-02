# Daftar Tugas Mahasiswa (Provider)

Aplikasi Flutter *Daftar Tugas Mahasiswa* yang menggunakan state management *Provider* untuk mata kuliah Advanced Mobile Programming (Tugas Praktikum 3: Manajemen State dengan Provider).

## Fitur Utama
- Menampilkan daftar tugas mahasiswa secara reaktif.
- Menambah tugas baru melalui dialog input.
- Menandai tugas selesai atau belum selesai menggunakan checkbox.
- Menghapus tugas dari daftar.
- Menampilkan ringkasan jumlah tugas selesai dan belum selesai.

## Struktur Proyek (lib/)
- lib/main.dart — Konfigurasi ChangeNotifierProvider dan antarmuka utama (TaskScreen) serta dialog tambah tugas.
- lib/task.dart — Model data tugas (id, title, isDone).
- lib/task_provider.dart — State management berbasis ChangeNotifier (addTask, toggleTask, deleteTask, serta perhitungan jumlah tugas selesai dan belum selesai).

## Cara Menjalankan
1. Pastikan Flutter SDK dan emulator Android / perangkat fisik sudah siap.
2. Masuk ke folder proyek:
   ```bash
   cd D:\FlutterProjects\praktikum_provider_tugas