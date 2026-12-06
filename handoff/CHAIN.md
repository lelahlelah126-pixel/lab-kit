# CHAIN — p-000 (Self-Test Lab v3.2)

- Spec: `specs/p-000.md` (DoR LOLOS)
- Profil: `S` (4 agent unik di luar orchestrator; sesuai batasan spec `p-000` dan `agents/REGISTRY.md`)
- Budget: ±20 request agy Starter (sisa tercatat: 100.0/minggu) · ±30 menit Codespaces (sisa tercatat: ±59 jam 13 m dari ±60 jam/bulan)
- Branch target: `feat/p-000`

## Checklist
- [x] orchestrator — validasi DoR `specs/p-000.md`, pilih profil S, susun checklist & budget (tidak dihitung batas 6 agent)
- [x] planner — susun `specs/PLAN.md` berisi tugas berurut, kriteria selesai terukur (Vite build, Vitest, 360px, Lighthouse), dan risiko
- [x] executor — implementasikan halaman Halo + counter + tombol "+1" + 1 test Vitest pada branch `feat/p-000`
- [ ] verifier — (SESI BARU) jalankan build Vite, test Vitest, smoke test 360px, screenshot evidence, cek Lighthouse, dan beri vonis LULUS/GAGAL tanpa menulis fix
- [ ] scribe — tutup chain: perbarui `handoff/HANDOFF.md` final, `CHANGELOG.md`, dan tambah 1 baris ke `evidence/metrics.csv`
