# 🧹 rapi.in — Sistem Pemesanan Jasa Kebersihan Kos

**rapi.in** adalah aplikasi web untuk memesan jasa kebersihan kamar kos dan kamar mandi secara online. Aplikasi ini dibuat dengan **Java (JSP & Servlet)** tanpa framework tambahan, sebagai **Tugas Besar Mata Kuliah Pemrograman Berorientasi Objek (PBO)**, Program Studi S1 Teknologi Informasi, Telkom University (2025/2026).

> *A boarding-house cleaning service booking web app built with Java JSP & Servlet and MySQL — an Object-Oriented Programming course project at Telkom University.*

🔗 **Live demo (versi PHP):** https://rapiin.great-site.net — login `demo@rapiin.com` / `demo123` (customer) atau `admin@rapiin.com` / `admin123` (admin).

Repo ini berisi dua versi:
- **`/` (root)** — versi asli tugas besar: **Java JSP & Servlet**.
- **`php/`** — versi **PHP native (PDO)** dengan tampilan, alur, dan model OOP (`User` → `Customer`/`Admin`) yang sama, dibuat agar aplikasi bisa di-hosting gratis di shared hosting PHP. Versi inilah yang dipakai untuk demo online.

![Halaman utama rapi.in](docs/screenshots/01-home.jpg)

---

## ✨ Fitur

### Customer
- Registrasi dan login akun
- Katalog layanan: **Cleaning Kamar Kos** dan **Cleaning Kamar Mandi**
- Pilihan jenis cleaning (**Standar** / **Intensif**) dan durasi pengerjaan, dengan **harga dihitung otomatis**
- Halaman pembayaran QRIS (demo) dan penyimpanan order ke database
- **Riwayat order**
- **Notifikasi status order** yang dipicu oleh pembaruan dari admin

### Admin
- Dashboard ringkasan: total customer, jumlah order hari ini, dan pendapatan hari ini
- **Kelola user**: tambah, ubah, dan hapus akun
- **Kelola order**: memperbarui status order (memicu notifikasi ke customer)
- **Cetak laporan harian** dalam format PDF (iText)

---

## 🧱 Penerapan Konsep OOP

| Konsep | Implementasi |
|---|---|
| **Encapsulation** | Data model (`User`, `Order`, dll.) tidak diakses langsung dari luar, melainkan lewat getter. |
| **Inheritance** | `Customer` dan `Admin` mewarisi atribut dan perilaku dasar dari `User`. |
| **Polymorphism** | `Customer` dan `Admin` meng-*override* `getRole()` sehingga keduanya bisa diperlakukan sebagai `User` dengan perilaku berbeda. |
| **Abstraction** | `User` adalah `abstract class` dengan method abstrak `getRole()` yang wajib diimplementasikan oleh peran konkret. |

---

## 🛠️ Teknologi

| Bagian | Teknologi |
|---|---|
| Bahasa | Java |
| Web | JSP, Servlet (Java EE 8, anotasi `@WebServlet`) |
| Frontend | HTML, CSS, Bootstrap 5, JavaScript |
| Database | MySQL / MariaDB |
| Server | Apache Tomcat 8.5 / 9 |
| Library | MySQL Connector/J 8.0.31, Gson 2.10.1, iTextPDF 5.5.13 |
| Tools | Apache NetBeans, Visual Studio Code, XAMPP |

---

## 📸 Tampilan Aplikasi

| Login | Pilih Layanan |
|---|---|
| ![Login](docs/screenshots/03-login.jpg) | ![Pilih layanan](docs/screenshots/05-pilih-layanan.jpg) |

| Order (harga otomatis) | Pembayaran |
|---|---|
| ![Order kamar kos](docs/screenshots/06-order-kamar-kost.jpg) | ![Pembayaran](docs/screenshots/07-pembayaran.jpg) |

| Riwayat Order | Dashboard Admin |
|---|---|
| ![Riwayat order](docs/screenshots/08-riwayat-order.jpg) | ![Dashboard admin](docs/screenshots/09-dashboard-admin.jpg) |

| Kelola User | Kelola Order |
|---|---|
| ![Kelola user](docs/screenshots/10-kelola-user.jpg) | ![Kelola order](docs/screenshots/11-kelola-order.jpg) |

> QR di halaman pembayaran adalah **QR dummy** untuk keperluan demo, bukan QR pembayaran asli.

---

## 🔄 Alur Aplikasi

**Customer:** Home → Register → Login → Dashboard → Pilih Layanan → Order → Pembayaran → Order tersimpan → Riwayat & Notifikasi

**Admin:** Login → Dashboard → Kelola User / Kelola Order → Update Status (memicu notifikasi) → Cetak Laporan

---

## 🚀 Cara Menjalankan

1. **Siapkan database**
   - Jalankan MySQL (misalnya lewat XAMPP).
   - Buat database `db_rapiin`, lalu impor `database/db_rapiin.sql`.
2. **Buka project**
   - Buka folder ini di **Apache NetBeans** (*Java with Ant → Java Web*), lalu pilih server **Apache Tomcat**.
   - Library sudah tersedia di `web/WEB-INF/lib`.
3. **Konfigurasi koneksi (opsional)**
   - Default koneksi: `jdbc:mysql://localhost:3306/db_rapiin`, user `root`, tanpa password (XAMPP).
   - Bisa diganti lewat environment variable `DB_URL`, `DB_USER`, dan `DB_PASS`.
4. **Run** project, lalu buka `http://localhost:8080/rapi_in/`.

### Akun demo

| Peran | Email | Password |
|---|---|---|
| Admin | `admin@rapiin.com` | `admin123` |
| Customer | `demo@rapiin.com` | `demo123` |

---

### Versi PHP (`php/`)

1. Buat database MySQL, lalu impor `php/database.sql`.
2. Atur koneksi di `php/config.php` (default: XAMPP `localhost`, user `root`, tanpa password).
3. Salin isi folder `php/` ke `htdocs` (XAMPP) atau ke folder `htdocs` di hosting, lalu buka di browser.

> Pada versi PHP, laporan harian ditampilkan sebagai halaman siap cetak (bisa disimpan sebagai PDF lewat dialog print browser), menggantikan iText di versi Java.

---

## 📌 Batasan

Project ini dibuat untuk keperluan akademik, sehingga:
- Password masih disimpan dalam bentuk teks biasa (belum di-hash).
- Pembayaran belum terhubung ke payment gateway sungguhan.
- Petugas kebersihan belum memiliki akun sendiri, dan belum ada fitur rating/ulasan.

---

## 👥 Tim Pengembang

Kelompok 6 — Pemrograman Berorientasi Objek, S1 Teknologi Informasi, Telkom University

- **Lu'luil Maknun** — Ketua Tim
- Revandi Akbar
- Wirdatul Ahya
- Faqih Alghifari
- Adam Atthariq Yusuf
