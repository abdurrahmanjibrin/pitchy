# PITCHY Backend REST API (FastAPI + PostgreSQL)

Backend REST API terpisah untuk aplikasi **PITCHY** menggunakan **FastAPI** dan **SQLAlchemy** (mendukung PostgreSQL & SQLite).

## 🚀 Cara Deploy Gratis (100% Free Tier — Cocok untuk Uji Coba 1 User)

### 1. Buat Database PostgreSQL Gratis di Neon.tech
1. Daftar gratis di **https://neon.tech** (tidak perlu kartu kredit).
2. Buat project baru bernama `pitchy-db`.
3. Salin **Connection String** PostgreSQL-nya (contoh: `postgresql://user:pass@ep-xxx.neon.tech/neondb?sslmode=require`).

### 2. Deploy FastAPI Gratis di Render.com
1. Daftar / login di **https://render.com** menggunakan akun GitHub Anda.
2. Klik **New +** -> **Web Service** -> pilih repo `pitchy`.
3. Atur:
   - **Root Directory**: `backend`
   - **Runtime**: `Python 3`
   - **Build Command**: `pip install -r requirements.txt`
   - **Start Command**: `uvicorn main:app --host 0.0.0.0 --port $PORT`
   - **Instance Type**: `Free`
4. Tambahkan **Environment Variable**:
   - Key: `DATABASE_URL`
   - Value: *(tempel Connection String dari Neon.tech)*
5. Klik **Create Web Service**. Dalam ~2 menit, Anda akan mendapatkan URL publik seperti `https://pitchy-api.onrender.com`.
   Cek dokumentasi interaktif Swagger di `https://pitchy-api.onrender.com/docs`.

### 3. Hubungkan ke Aplikasi Flutter PITCHY
Jalankan atau build APK dengan menyertakan URL backend:
```bash
flutter build apk --release --dart-define=API_BASE_URL=https://pitchy-api.onrender.com
```
Atau jalankan secara lokal di komputer untuk testing:
```bash
cd backend
pip install -r requirements.txt
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```
