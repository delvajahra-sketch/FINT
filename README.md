# FINTECH INSIGHT — Vercel + Supabase

## Isi project
- `index.html` — aplikasi dashboard.
- `supabase-schema.sql` — tabel database dan Row Level Security (RLS).
- `vercel.json` — konfigurasi deploy statis.

## 1. Siapkan Supabase
1. Buat project di https://supabase.com/dashboard.
2. Buka **SQL Editor**, tempel seluruh isi `supabase-schema.sql`, lalu jalankan.
3. Buka **Project Settings → API** (atau **Data API / API Keys** pada tampilan terbaru).
4. Salin **Project URL** dan **anon/public key**.
5. Buka `index.html`, cari `SUPABASE_URL` dan `SUPABASE_ANON_KEY`, lalu ganti dua nilai `GANTI_...` dengan milik project.
6. Aktifkan Email provider pada **Authentication → Providers → Email**. Atur email confirmation sesuai kebutuhan.

> Gunakan hanya anon/public key di browser. Jangan pernah memasukkan `service_role` key ke `index.html` atau repository publik. RLS membatasi setiap akun hanya dapat membaca dan mengubah baris miliknya sendiri.

## 2. Deploy ke Vercel
1. Upload folder project ini ke repository GitHub.
2. Masuk ke https://vercel.com/new dan import repository tersebut.
3. Framework preset: **Other**. Build command dan output directory dapat dikosongkan; root project berisi `index.html`.
4. Klik **Deploy**.

Alternatif: gunakan Vercel CLI dari folder project dengan `vercel` lalu ikuti instruksi.

## 3. Gunakan aplikasi
- Buka URL Vercel.
- Daftar akun dengan email dan password, lalu konfirmasi email jika diminta.
- Login. Data peminjam dan pengaturan akan dimuat dan disimpan otomatis ke Supabase.
- Setiap akun memiliki satu kumpulan data privat.

## Catatan
- Data awal di aplikasi adalah contoh yang perlu diverifikasi. Masukkan status galbay, tanggal, pokok pinjaman, dan bunga yang benar.
- Proyeksi PUTAR/BACK mengasumsikan pembayaran penuh dan belum otomatis mengurangi arus kas jika peminjam galbay.
- Supabase free tier dan kebijakan retensi/backup perlu diperiksa sebelum dipakai untuk operasional penting.
