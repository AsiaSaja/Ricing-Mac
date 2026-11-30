# Potongan tambahan untuk ~/.zshrc — rice Dusk (opsional)
# Semua baris dijaga dengan pengecekan, jadi tidak error kalau tool-nya belum ada.
# Tambahkan di bawah baris terakhir ~/.zshrc.

# ---------------------------------------------------------------- autosuggest
# saran abu-abu saat mengetik (butuh: brew install zsh-autosuggestions)
if [ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#5c7089'
fi

# ---------------------------------------------------------------- zoxide
# `z proyek` = lompat ke folder yang sering dibuka (bukan `cd`)
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

# ---------------------------------------------------------------- fzf
# Ctrl+R riwayat, Ctrl+T file, Alt+C folder
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh) 2>/dev/null || true
fi

# ---------------------------------------------------------------- alias
if command -v eza >/dev/null 2>&1; then
  alias ls='eza --group-directories-first'
  alias ll='eza -l --git --group --header --all'
  alias lt='eza --tree --level=2'
fi
command -v bat  >/dev/null 2>&1 && alias cat='bat --paging=never'
command -v btop >/dev/null 2>&1 && alias top='btop'
command -v fastfetch >/dev/null 2>&1 && alias ff='fastfetch --logo apple'

# ---------------------------------------------------------------- hash dir
hash -d rice="$HOME/Documents/deepseek-harness/default-workspace/rice"
