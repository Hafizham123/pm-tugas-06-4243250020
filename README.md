# Tugas Rutin 6 - Aplikasi Wisata Sumatera Utara (Responsif & Multi-Screen)

## (a) Identitas Mahasiswa
* **Nama:** Hafizham Mufti Siregar
* **NIM:** 4243250020
* **Kelas:** PSIK 24D
* **Mata Kuliah:** Pemrograman Mobile

---

## (b) Tangkapan Layar Responsif (Ponsel & Tablet)

### 1. Halaman Daftar — Ponsel
<img width="714" height="1599" alt="WhatsApp Image 2026-12-09 at 08 19 06 (1)" src="https://github.com/user-attachments/assets/78f632a3-e8cf-40bf-a4ab-2dac04931cc8" />


### 2. Halaman Detail — Ponsel 
<img width="720" height="1612" alt="WhatsApp Image 2026-12-09 at 08 19 06" src="https://github.com/user-attachments/assets/aa9ffe7a-b883-417f-a92d-bda81d6b7945" />


### 3. Halaman Daftar — Tablet / Layar Lebar 
<img width="2752" height="2064" alt="localhost_59522_(iPad Pro 13) (1)" src="https://github.com/user-attachments/assets/19564dff-60f9-4565-948f-70f49f5dbe40" />


### 4. Halaman Detail — Tablet / Layar Lebar (>= 700 dp)
<img width="2752" height="2064" alt="localhost_59522_(iPad Pro 13) (2)" src="https://github.com/user-attachments/assets/b16e517e-272b-484f-9866-222d293f59db" />


---

## (c) Penjelasan Keputusan Layout Responsif

Aplikasi ini menerapkan tiga titik batas lebar layar (breakpoints) untuk menyesuaikan tata letak secara otomatis. Pada kerangka utama `KerangkaNavigasiAdaptif` di `lib/main.dart`, batas 840 dp dipilih menggunakan `MediaQuery.sizeOf(context).width` karena keputusan navigasi bergantung pada ukuran jendela aplikasi secara keseluruhan; layar di bawah 840 dp memakai `NavigationBar` di bawah, sedangkan layar $\ge$ 840 dp beralih ke `NavigationRail` di samping kiri.

Sebaliknya, pada `HalamanDaftarDestinasi` dan `HalamanDetailDestinasi`, widget `LayoutBuilder` lebih tepat digunakan karena ukuran yang diukur adalah ruang konten bersih yang tersisa setelah dikurangi lebar `NavigationRail`. Pada halaman daftar, `LayoutBuilder` membagi grid menjadi 2 kolom untuk ponsel (< 600 dp), 3 kolom untuk tablet (600–1023 dp), dan 4 kolom untuk layar lebar ($\ge$ 1024 dp). Sementara itu, pada halaman detail digunakan batas 700 dp untuk mengubah susunan elemen dari vertikal (`Column`) menjadi berdampingan (`Row`) agar area baca tetap proporsional tanpa ruang kosong berlebihan.

---

## (d) Pernyataan Penggunaan AI
Dalam pengerjaan tugas ini, saya menggunakan bantuan asisten AI (Gemini) untuk memverifikasi kesesuaian konfigurasi `GoRouter` (path parameter dan `StatefulShellRoute`), merancang tata letak adaptif `LayoutBuilder` serta `MediaQuery`, dan menyusun dokumentasi. Seluruh kode telah diuji dengan `flutter analyze` dan diuji coba pada berbagai ukuran layar secara mandiri.
