# Potongan untuk ~/.zshrc — rice Dusk
# Tambahkan blok ini di BAGIAN PALING BAWAH ~/.zshrc.
# Cadangkan dulu: cp ~/.zshrc ~/.zshrc.bak

# ---------------------------------------------------------------- prompt
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# ---------------------------------------------------------------- alias
alias ff='fastfetch --logo none --color-keys 4 --color-title 4'
alias ll='eza --long --group --header --all --git'
alias ls='eza --group-directories-first'
alias lt='eza --tree --level=2'

# ---------------------------------------------------------------- perilaku
setopt autocd            # ketik nama folder = masuk
setopt interactive_comments
setopt hist_ignore_dups
setopt hist_verify
HISTFILE=~/.zsh_history
HISTSIZE=20000
SAVEHIST=20000
bindkey -e               # mode emacs (Ctrl+A/E)

# ---------------------------------------------------------------- dir hash
hash -d rice="$HOME/Documents/deepseek-harness/default-workspace/rice"
# jadi bisa: cd ~rice
