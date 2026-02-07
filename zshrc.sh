function source_if_exists() {
  local file="$1"
  [[ -f "$file" ]] && source "$file"
}

source_if_exists ~/.zsh_local

### lsのエイリアス
alias ls='ls -GFh'
alias ll='ls -l'
alias la='ls -a'
alias lla='ls -la'

### Homebrewの初期設定
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

### 補完機能の有効化
fpath=($HOMEBREW/share/zsh/site-functions $fpath)
fpath=(~/.zsh/completions $fpath)
autoload -Uz compinit
compinit -u

### プロンプト設定
source_if_exists $HOMEBREW_PREFIX/etc/bash_completion.d/git-prompt.sh
export  GIT_PS1_SHOWDIRTYSTATE=1
export  GIT_PS1_SHOWCOLORHINTS=1
precmd() {
  local first_line=$'\n%F{white}%n%f %F{yello}%~%f'
  local second_line=$' %F{blue}%*%f\n%(?,%F{cyan},%F{red})❯%f '
  PS1="${first_line}$(__git_ps1 " (%s)")${second_line}"
}

### 色見本の表示
colors_preview() {
  for i in {0..255}; do
    print -n -P "%F{$i}${(l:3:)i} %f"
    [[ $(( ($i + 1) % 16)) -eq 0 ]] && echo
  done
}

### Macでのショートカット
if [[ "$OSTYPE" == "darwin"* ]]; then
  # 現在ディレクトリでFinderを開く
  alias ofd='open .'
  # Quick Lookでファイルをプレビュー
  function ql() {
    [[ -e "$1" ]] && qlmanage -p "$1" &>/dev/null
  }
fi

### pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
### rbenv
eval "$(rbenv init - --no-rehash zsh)"
### nvm
  export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion
