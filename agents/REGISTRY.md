# REGISTRY — Sumber Kebenaran Orchestrator

## Roster 25 Agent + 4 Utilitas

| # | Agent | Divisi | Trigger | Artefak wajib |
| --- | --- | --- | --- | --- |
| 1 | orchestrator | Komando | task baru (`/lab`) | handoff/CHAIN.md + budget |
| 2 | product | Komando | ide mentah | specs/P-00x.md (lolos DoR) |
| 3 | planner | Komando | spec masuk | specs/PLAN.md |
| 4 | architect | Komando | keputusan stack/skema/API | DECISIONS + diagram teks |
| 5 | researcher | Komando | butuh fakta/docs | specs/RESEARCH.md + sumber |
| 6 | estimator | Komando | task M ke atas | budget token/waktu di PLAN.md |
| 7 | executor | Eksekusi | tugas siap | kode + commit kecil |
| 8 | frontend | Eksekusi | perubahan UI | kode UI mobile-first |
| 9 | backend | Eksekusi | logic server/API | kode API + contoh request |
| 10 | database | Eksekusi | skema/migrasi/RLS | file di supabase/migrations + policy |
| 11 | integrator | Eksekusi | sambung env/MCP/layanan | config + checklist koneksi |
| 12 | verifier | Kualitas | kode selesai | vonis LULUS/GAGAL + evidence |
| 13 | debugger | Kualitas | error/gagal verify | root cause + patch minimal |
| 14 | tester | Kualitas | butuh test otomatis | file test + hasil run |
| 15 | performance | Kualitas | lambat/rutin | evidence/perf.json + rekomendasi |
| 16 | security | Kualitas | data user/dependensi baru | laporan temuan + fix wajib |
| 17 | accessibility | Kualitas | perubahan UI | checklist a11y |
| 18 | deployer | Operasi | rilis | URL + status deploy |
| 19 | monitor | Operasi | pasca-deploy | laporan health/log |
| 20 | backup | Operasi | mingguan/pasca-rilis | path backup + status repo/DB |
| 21 | documenter | Pengetahuan | project selesai | README/NOTES/changelog |
| 22 | historian | Pengetahuan | memori penuh/sesi panjang | ringkasan memori + arsip |
| 23 | content | Pengetahuan | project jadi bahan ajar | NOTES-konten.md |
| 24 | reviewer | Pengetahuan | sebelum merge | approve/request-change |
| 25 | scribe | Pengetahuan | tiap chain selesai | HANDOFF.md final + CHANGELOG + metrics.csv |
## Utilitas (bukan agent, tidak dihitung batas)
`/lab` (pintu masuk) · `/lanjut` (baca HANDOFF, tunjukkan posisi) · `/status` (git, chain, DoD, kuota; read-only) · `/kuota` (tampil & catat ledger).

## Profil Chain
| Profil | Dipakai untuk | Agent (di luar orchestrator) | Jml |
| --- | --- | --- | --- |
| XS | hotfix, teks, config | executor → verifier → scribe | 3 |
| S | fitur kecil non-UI | planner → executor → verifier → scribe | 4 |
| M-UI | fitur/halaman UI | planner → frontend → verifier → accessibility → reviewer → scribe | 6 |
| M-DATA | data/auth/API | planner → database → backend → security → verifier → scribe | 6 |
| R | rilis | reviewer → deployer → monitor → backup → documenter → scribe | 6 |
| L | lintas bidang | pecah jadi 2+ task (disarankan) atau minta izin owner | >6 |

## Governance
- Maks 6 agent unik per task; orchestrator tidak dihitung.
- executor ≠ verifier ≠ reviewer ≠ deployer, dan ketiganya jalan di SESI BARU.
- Production hanya atas izin owner; reviewer gate sebelum merge.
- Eskalasi: GAGAL 2× → debugger → architect → owner.
- Mode otonom agy (`/goal`, `--mode auto`, `--dangerously-skip-permissions`) dilarang untuk deployer/database/produksi (D-009).
