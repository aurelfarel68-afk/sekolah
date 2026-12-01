# sekolah

Game web **Awas PR!** — tangkap gorengan kantin dan nilai 100, hindari tumpukan PR.

## Hosting di Vercel

Proyek ini sudah siap langsung di-deploy ke [Vercel](https://vercel.com):

1. Import repository GitHub ini di Vercel (**Add New > Project**).
2. Biarkan pengaturan **Framework Preset** di **Other** (sudah diatur melalui `vercel.json`) dan klik **Deploy**.
3. Game langsung berjalan menggunakan penyimpanan skor lokal (`localStorage`).

### Opsional: Mengaktifkan Papan Skor Online (Supabase)

1. Jalankan isi [supabase_setup.sql](supabase_setup.sql) di **SQL Editor** proyek Supabase Anda.
2. Di Vercel, buka **Project Settings > Environment Variables** lalu tambahkan:
   - `SUPABASE_URL`: URL proyek Supabase (`https://xxxx.supabase.co`)
   - `SUPABASE_ANON_KEY`: `anon` public key dari **Project Settings > API**
   - `SUPABASE_TABLE` *(opsional)*: nama tabel (default: `scores`)
3. Redeploy proyek di Vercel. Endpoint `/api/config` akan otomatis menyalurkan konfigurasi ke game.
