BASE=~/repo/dotfiles

# zsh設定ファイル
ln -s "${BASE}/zshrc.sh" ~/.zshrc
ln -s "${BASE}/zsh_local.sh" ~/.zsh_local

# VS Code設定ファイル
mv ~/Library/Application\ Support/Code/User/settings.json "${BASE}/vscode_settings.json"
ln -s "${BASE}/vscode_settings.sh" ~/Library/Application\ Support/Code/User/settings.json

# Mac上でのキャプチャ設定を変更
defaults write com.apple.screencapture target clipboard
