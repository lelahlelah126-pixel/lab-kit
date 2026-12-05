#!/usr/bin/env bash
set -euo pipefail

# Install Chromium (Debian image, bukan Ubuntu)
sudo apt-get update -y && sudo apt-get install -y chromium tmux

# Install Antigravity CLI (D-008: pengganti Gemini CLI)
curl -fsSL https://antigravity.google/cli/install.sh | bash

# Install Vercel CLI (opsional)
npm i -g vercel

# Buat struktur folder lab
mkdir -p ~/lab/{specs,handoff,evidence,bin} ~/.gemini

# Buat script MCP Supabase (read-only)
cat > ~/lab/bin/supabase-mcp.sh <<'MCP'
#!/usr/bin/env bash
[ -f "$HOME/lab/secrets.env" ] && source "$HOME/lab/secrets.env"
: "${SUPABASE_ACCESS_TOKEN:?SUPABASE_ACCESS_TOKEN belum diset (Codespaces Secrets)}"
exec npx -y @supabase/mcp-server-supabase@latest --read-only \
  ${SUPABASE_PROJECT_REF:+--project-ref="$SUPABASE_PROJECT_REF"} \
  --access-token "$SUPABASE_ACCESS_TOKEN"
MCP
chmod +x ~/lab/bin/supabase-mcp.sh

# Buat config MCP untuk Antigravity CLI (format baru: mcp_config.json)
cat > ~/.gemini/config/mcp_config.json <<'MCP'
{
  "mcpServers": {
    "supabase": { "command": "bash", "args": ["/home/node/lab/bin/supabase-mcp.sh"] },
    "chrome-devtools": { "command": "npx", "args": ["-y", "chrome-devtools-mcp@latest",
      "--headless", "--isolated", "--executablePath", "/usr/bin/chromium",
      "--chromeArg=--no-sandbox"] }
  }
}
MCP

echo "LAB-01 siap. Antigravity CLI: agy"
