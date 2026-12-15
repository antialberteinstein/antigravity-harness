# setup.d/config.sh — danh sách các thứ setup.sh và agy-sync lo. Sửa ở đây, không cần đụng vào module.
# Ghi đè cho riêng một máy: tạo setup.d/config.local.sh (nạp sau file này).

# CLI cho agent dùng thay MCP. Mỗi dòng: lệnh | gói cài bằng `uv tool` (trống = cài bằng gói hệ điều hành)
TOOLS="gh|
uv|
hf|huggingface_hub[cli]
kaggle|kaggle"

# CLI cần kiểm tra đăng nhập (mỗi cái có xử lý riêng trong module tools)
AUTH_TOOLS="gh hf kaggle"

# MCP dùng chung (~/.gemini/config/mcp_config.json). Mỗi dòng: tên | lệnh khởi chạy.
USER_MCP="context7|npx -y @upstash/context7-mcp"

# Script trong ~/.gemini/scripts/ cần có lệnh gõ được ở mọi nơi (symlink vào ~/.local/bin).
# Lệnh đã có sẵn (vd. `show` của claude-harness) thì giữ nguyên, không ghi đè.
LINKS="agy-sync show"

# Plugin agy-sync cài vào ~/.gemini/config/plugins/. Mỗi dòng: tên thư mục | URL git
PLUGINS="superpowers|https://github.com/obra/superpowers
andrej-karpathy-skills|https://github.com/multica-ai/andrej-karpathy-skills
kessie-skills|https://github.com/antialberteinstein/kessie-skills"

# Plugin cần tắt (không gỡ). `ecc` là bản ECC đầy đủ import từ Claude Code; harness dùng ecc-selected thay thế.
DISABLE_PLUGINS="ecc"

# Quy tắc quyền cần gỡ khỏi ~/.gemini/antigravity-cli/settings.json (mỗi dòng một quy tắc).
# Bước trộn settings chỉ cộng thêm quy tắc, nên quy tắc harness từng ghi mà nay bỏ đi phải nêu ở đây.
#   read_file(.env…): đường dẫn tương đối làm terminal sandbox báo "non-absolute file path"
#                     và mọi lệnh trong sandbox đều thất bại. .env được chặn bằng hook guard-secrets.
#   git push, PR, release: claude-harness đã bỏ hỏi (16c775f); force push vẫn bị chặn.
REMOVE_PERMISSIONS="read_file(.env)
read_file(.env.local)
command(git push)
command(gh pr create)
command(gh pr merge)
command(gh release create)"

# Đồng bộ với claude-harness (~/.claude). CLAUDE_HARNESS_SYNCED: commit claude-harness đã port sang đây.
# validate cảnh báo khi ~/.claude có commit mới hơn đụng tới CLAUDE_HARNESS_WATCH (file có bản tương ứng ở
# harness này). Port xong thì đổi CLAUDE_HARNESS_SYNCED thành commit mới nhất đã port.
CLAUDE_HARNESS_SYNCED="16c775f"
CLAUDE_HARNESS_WATCH="CLAUDE.md settings.json statusline.sh scripts"
