# dusk.zsh-theme — tema Oh My Zsh dengan palet Dusk
# Bentuknya mengikuti robbyrussell, hanya diwarnai ulang. Tidak ada perilaku baru.
#
# Pasang:
#   cp dusk.zsh-theme ~/.oh-my-zsh/custom/themes/
#   lalu di ~/.zshrc:  ZSH_THEME="dusk"
#   exec zsh

setopt prompt_subst

# --- info git (dipakai git_prompt_info dari OMZ) ---
ZSH_THEME_GIT_PROMPT_PREFIX="%F{#9fb3cc}(%f"
ZSH_THEME_GIT_PROMPT_SUFFIX="%F{#9fb3cc})%f"
ZSH_THEME_GIT_PROMPT_DIRTY="%F{#e4572e} ✗%f"
ZSH_THEME_GIT_PROMPT_CLEAN="%F{#86b98a} ✓%f"
ZSH_THEME_GIT_PROMPT_UNTRACKED=""
ZSH_THEME_GIT_PROMPT_ADDED=""
ZSH_THEME_GIT_PROMPT_MODIFIED=""
ZSH_THEME_GIT_PROMPT_DELETED=""
ZSH_THEME_GIT_PROMPT_RENAMED=""
ZSH_THEME_GIT_PROMPT_UNMERGED=""
ZSH_THEME_GIT_PROMPT_AHEAD=""
ZSH_THEME_GIT_PROMPT_BEHIND=""

# --- prompt utama ---
# %n  nama user      (abu-slate)
# %2~ dua komponen path terakhir (putih awan)
# ❯   biru langit
PROMPT='%F{#9fb3cc}%n%f %F{#e6edf7}%2~%f$(git_prompt_info) %F{#7fb2f0}❯%f '

# --- kanan: hanya muncul kalau perintah sebelumnya gagal ---
RPROMPT='%(?..%F{#e4572e}✗%f)'
