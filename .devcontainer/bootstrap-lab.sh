#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update -y && sudo apt-get install -y chromium tmux

# --- agy: JANGAN install ulang bila sudah ada (idempoten) ---
if command -v agy >/dev/null 2>&1; then
  echo "agy terpasang: $(agy --version 2>/dev/null || echo 'versi?')"
else
  echo "agy BELUM ada. Pasang dari installer resmi:"
  echo "  https://antigravity.google/docs/getting-started/"
  echo "JANGAN npm i -g @google/gemini-cli (tidak dipakai lagi, D-008)."
fi

npm i -g vercel || echo "vercel gagal (opsional, lanjut)"

mkdir -p ~/lab/{specs,handoff,evidence,bin,agents/prompts}
mkdir -p ~/.gemini/config ~/.gemini/antigravity-cli

cat > ~/lab/bin/supabase-mcp.sh <<'MCP'
#!/usr/bin/env bash
[ -f "$HOME/lab/secrets.env" ] && source "$HOME/lab/secrets.env"
: "${SUPABASE_ACCESS_TOKEN:?SUPABASE_ACCESS_TOKEN belum diset}"
exec npx -y @supabase/mcp-server-supabase@latest --read-only \
  ${SUPABASE_PROJECT_REF:+--project-ref="$SUPABASE_PROJECT_REF"} \
  --access-token "$SUPABASE_ACCESS_TOKEN"
MCP
chmod +x ~/lab/bin/supabase-mcp.sh

# --- MCP: lokasi BARU. Bukan ~/.gemini/settings.json lagi (D-008) ---
cat > ~/.gemini/config/mcp_config.json <<MCPJSON
{
  "mcpServers": {
    "supabase": { "command": "bash", "args": ["$HOME/lab/bin/supabase-mcp.sh"] },
    "chrome-devtools": { "command": "npx", "args": ["-y", "chrome-devtools-mcp@latest",
      "--headless", "--isolated", "--executablePath", "/usr/bin/chromium",
      "--chromeArg=--no-sandbox"] }
  }
}
MCPJSON

# --- settings agy: JANGAN ditimpa (bisa berisi sesi/login). Buat bila kosong ---
[ -f ~/.gemini/antigravity-cli/settings.json ] || \
  echo '{}' > ~/.gemini/antigravity-cli/settings.json

echo "LAB-01 siap."
echo "WAJIB diverifikasi manual:"
echo "  agy mcp list        # supabase & chrome-devtools harus muncul"
echo "Bila tidak muncul: daftarkan lewat 'agy mcp add --help'."
echo "Login: jalankan 'agy' (OAuth). Cadangan: modelProvider=gemini + GEMINI_API_KEY."
