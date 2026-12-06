# PLAN — P-000 (Self-Test Lab v3.2)

- Spec: `specs/p-000.md`
- Profil Chain: `S` (`planner` → `executor` → `verifier` [sesi baru] → `scribe`)
- Branch kerja: `feat/p-000`
- Lokasi aplikasi: `p-000/` (terpisah dari dokumen tata kelola di root `lab-kit`)
- Budget: ±20 request agy Starter · ±30 menit Codespaces

## 1. Tugas Berurut

### Tugas untuk `executor` (branch `feat/p-000`)
1. **T1 — Inisialisasi project Vite + React + TypeScript di `p-000/`**
   - Buat branch `feat/p-000` dari `main`.
   - Buat kerangka aplikasi Vite (`react-ts`) di direktori `p-000/`.
   - Pasang dependensi test DOM untuk Vitest (`vitest`, `@testing-library/react`, `@testing-library/jest-dom`, `jsdom`) agar test komponen dapat berjalan tanpa browser penuh.
   - Tambahkan skrip `typecheck` (`tsc --noEmit`), `build`, dan `test` (`vitest run`) di `p-000/package.json`.
   - Pastikan `dist/` diabaikan di `.gitignore` agar hasil build tidak ikut ter-commit.
   - Commit kecil (`chore: init p-000 vite react-ts`).

2. **T2 — Implementasi halaman "Halo" & counter (mobile-first 360px)**
   - Atur `<html lang="id">`, judul halaman Bahasa Indonesia, dan meta viewport mobile di `p-000/index.html`.
   - Gunakan struktur semantik (`<main>`, `<h1>` bertuliskan `"Halo, LAB-01!"`), tampilan angka counter dengan nilai awal `0`, dan tombol `"+1"` yang menaikkan counter sebanyak 1 tiap kali diklik.
   - Pastikan tata letak rapi di lebar `360px` tanpa horizontal overflow, tap target tombol minimal `48×48px`, serta kontras teks/tombol memenuhi standar aksesibilitas.
   - *(Opsional, hanya jika cepat dan aman terhadap budget)*: Tambahkan tombol `"Reset"` untuk mengembalikan counter ke `0` dan animasi fade-in saat halaman dimuat dengan menghormati `prefers-reduced-motion`.
   - Commit kecil (`feat(p-000): halaman halo dan tombol counter`).

3. **T3 — Tambah 1 test otomatis Vitest**
   - Buat 1 file test Vitest di `p-000/src/` yang merender komponen utama, menyimulasikan klik tombol `"+1"`, dan memastikan angka counter berubah dari `0` menjadi `1`.
   - Commit kecil (`test(p-000): tambah test klik tombol counter`) dan push branch `feat/p-000`.
   - Jangan menulis laporan verifikasi diri sebagai vonis akhir (verifikasi menjadi tugas `verifier` di sesi baru).

### Tugas untuk `verifier` (WAJIB SESI BARU)
4. **T4 — Verifikasi build, test, smoke 360px, screenshot, dan Lighthouse**
   - Jalankan `typecheck`, `build`, dan `test` di `p-000/`.
   - Jalankan server preview/lokal, uji tampilan pada lebar `360px` (cek tidak ada error console dan tidak ada overflow horizontal), lalu simpan screenshot bukti ke `evidence/`.
   - Jalankan audit Lighthouse mobile dan simpan hasilnya ke `evidence/` (mis. `evidence/perf.json`).
   - Keluarkan vonis `LULUS` atau `GAGAL` berdasarkan kriteria selesai tanpa menulis kode perbaikan.

### Tugas untuk `scribe`
5. **T5 — Tutup chain**
   - Tulis `handoff/HANDOFF.md` final, perbarui `CHANGELOG.md`, dan tambahkan 1 baris metrik ke `evidence/metrics.csv`.

## 2. Kriteria Selesai Terukur
- `npm run typecheck` dan `npm run build` di `p-000/` selesai dengan exit code `0`.
- `npm run test` di `p-000/` melaporkan minimal 1 test lolos (klik tombol `"+1"` mengubah counter menjadi `1`) dan `0` gagal.
- Tampilan halaman pada viewport mobile `360px` rapi, seluruh elemen terbaca, tidak ada overflow horizontal (`scrollWidth <= clientWidth`), tap target tombol ≥ `48×48px`, dan tidak ada error console.
- Audit Lighthouse mobile mencapai skor `Performance >= 85` dan `Accessibility >= 90`.
- Bukti screenshot dan hasil Lighthouse tersimpan di `evidence/`.
- Tidak ada secret atau data L2/L3 di repo maupun log.

## 3. Risiko & Mitigasi
- **R1 — Kendala izin/sandbox atau headless Chromium saat install/audit**: Di lingkungan container Debian, jalankan Chromium dengan `--no-sandbox`; jika ada error izin lingkungan, hentikan dan laporkan ke owner tanpa bypass aturan keamanan.
- **R2 — Skor Lighthouse Accessibility < 90**: Hindari kegagalan umum sejak awal dengan memakai `<html lang="id">`, satu `<h1>`, landmark `<main>`, kontras warna tinggi (≥ 4.5:1), dan ukuran tombol minimal `48×48px`.
- **R3 — Pemborosan kuota/request**: Tetap dalam profil `S` (maks ±20 request agy); bila langkah mulai padat, prioritaskan fitur wajib (`Halo, LAB-01!`, `"+1"`, counter, 1 test) dan tunda fitur opsional.
