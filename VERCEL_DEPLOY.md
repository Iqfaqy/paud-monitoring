# Panduan Deploy ke Vercel

Project PHP ini sudah dikonfigurasi agar dapat dijalankan di **Vercel** menggunakan runtime `vercel-php@0.8.0` (PHP 8.4) melalui router `api/index.php` dan `vercel.json`.

## 1. Siapkan Database MySQL Cloud
Vercel tidak menyediakan database MySQL bawaan. Anda harus menggunakan layanan MySQL eksternal (misalnya **TiDB Cloud**, **Aiven**, **Railway**, atau **Clever Cloud**):

1. Buat database MySQL baru (misalnya `paud_monitoring`).
2. Import file `paud_monitoring.sql` ke database tersebut.

## 2. Deploy ke Vercel
Anda bisa deploy lewat **GitHub + Vercel Dashboard** atau **Vercel CLI** (`npx vercel`):

1. Push project ini ke GitHub (atau jalankan `npx vercel` di folder project).
2. Di Vercel Dashboard -> **Project Settings** -> **Environment Variables**, tambahkan variabel berikut:
   - `DB_HOST` : Host database MySQL cloud Anda
   - `DB_PORT` : Port database (umumnya `3306` atau `4000` untuk TiDB Cloud)
   - `DB_USER` : Username database
   - `DB_PASS` : Password database
   - `DB_NAME` : Nama database (mis. `paud_monitoring`)
   - `DB_SSL` : Isi `true` jika database cloud mewajibkan SSL (seperti TiDB Cloud / Aiven), atau kosongkan / `false` jika tidak
   - `FONNTE_TOKEN` : *(Opsional)* Token API Fonnte WhatsApp Anda
3. Lakukan **Redeploy** setelah menambahkan Environment Variables.

## 3. Catatan Penting Serverless Vercel
- **Session Login**: Sudah otomatis disimpan ke tabel `sessions` di MySQL (tabel dibuat otomatis saat pertama kali diakses) agar login tidak hilang antar serverless instance.
- **Upload File (`uploads/`)**: Filesystem Vercel bersifat *read-only*. File gambar lama di folder `uploads/` tetap tampil, tetapi fitur upload foto baru (`parenting`, `kegiatan pembelajaran`, `laporan perkembangan semester`) tidak bisa menyimpan file secara permanen ke disk lokal Vercel tanpa object storage eksternal (seperti Cloudinary / AWS S3 / Vercel Blob).
- **Cron Reminder WA (`cron/reminder_whatsapp.php`)**: `run_reminder.bat` hanya untuk Windows lokal. Untuk menjalankan reminder otomatis di cloud, gunakan layanan cron eksternal atau Vercel Cron Jobs.
