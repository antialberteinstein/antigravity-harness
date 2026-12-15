# modules/55-memory.sh — tạo ~/.gemini/memory/MEMORY.md, mục lục bộ nhớ mà GEMINI.md include
#
# agy không có bộ nhớ lâu dài như auto memory của Claude Code. GEMINI.md (mục Memory) dạy agent
# ghi mỗi điều cần nhớ thành một file trong ~/.gemini/memory/ và thêm một dòng vào MEMORY.md;
# MEMORY.md được include vào GEMINI.md nên mọi phiên đều thấy. Thư mục này riêng tư, không vào git.
step_memory() {
  say "Bộ nhớ của agent"
  local dir="$GEM/memory" idx="$GEM/memory/MEMORY.md"
  if [[ -f "$idx" ]]; then ok "$(tilde "$idx")"; return; fi
  [[ -d "$dir" ]] || act mkdir -p "$dir"
  echo "  → tạo $(tilde "$idx")"
  (( DRY == 1 )) && return
  printf '# Memory index\n\nOne line per memory: `- [Title](file.md) — hook`.\n' > "$idx"
}
