# Changelog — LAB-01

## [p-000] — 2026-12-06 (branch `feat/p-000`)

Self-Test Lab v3.2 berdasarkan [specs/p-000.md](specs/p-000.md) dan [specs/PLAN.md](specs/PLAN.md) (profil chain `S`: `planner` → `executor` → `verifier` → `scribe`).

### Ditambahkan
- Aplikasi self-test Vite + React + TypeScript + Vitest di `p-000/` (`f25f5c1`): halaman `"Halo, LAB-01!"` dengan counter awal `0`, tombol `"+1"`, tombol opsional `"Reset"`, dan animasi fade-in yang menghormati `prefers-reduced-motion` (`93834b4`).
- Test otomatis Vitest di `p-000/src/App.test.tsx` (`a861f96`) untuk memverifikasi klik tombol `"+1"` menaikkan counter menjadi `1`.
- Bukti verifikasi screenshot viewport `360px` di `evidence/p-000-360.png` (`9d0bc4f`).
- Ledger metrik chain di `evidence/metrics.csv`.

### Diverifikasi
- `npm run typecheck`, `npm run build`, dan `npm run test` (`1 passed`) di `p-000/` lolos tanpa error.
- Smoke test headless Chromium pada viewport `360×740px`: tanpa horizontal overflow (`scrollWidth = clientWidth = 360`), tap target tombol `137×48px`, interaksi counter berfungsi, dan `0` exception JS (`404` `/favicon.ico` non-blocking).
- Vonis `verifier`: **LULUS** (audit Lighthouse di-skip sesuai arahan eksplisit owner).
