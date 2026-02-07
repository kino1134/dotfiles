# dotfiles for Mac

### マニュアルインストール

* Chrome
* VS Code
* Google IME: 再起動が必要
* Karabiner-Elements
* PlemolJP35
* Homebrew
* Sourcetree

### メニューバー

* バッテリーを右クリック > 割合(%)を表示
* ウィジェットをクリック > サウンドを右クリック > 常に表示

### システム設定

* デスクトップとDock > 「アプリケーションを終了するときにウィンドウを閉じる」をOFF
* トラックパッド > 「タップでクリック」をON
* トラックパッド > アプリExpose > ３本指で下にスワイプ

#### Google IME インストール後

* キーボード > 入力ソース > 日本語から「ひらがな(Google)」を追加
* キーボード > 入力ソース > 英語から「英数(Google)」を追加
* ことえりを消す
* 右上のGoogleIME > 環境設定 > ￥キーで入力する文字 > バックスラッシュ

#### Karabiner-Elements インストール後

* キーボード > キーボードショートカット > 修飾キー > Caps LockキーをCommandに
* キーボード > キーボードショートカット > ファンクションキー > F1,F2などのキーを標準のファンクションキーとして使用
* Complex Modifications > Change spacebar to left_shift. (Post spacebar if pressed alone)
* Complex Modifications > For Japanese rev6 をインポート > 英数・かなキーを他のキーと同時に押したときに、Optionキーを送信する

### VS Code

#### 拡張機能

* Japanese Language Pack
* Code Spell Checker

#### コマンド実行

* PATH内にcodeコマンドをインストールします

### Terminal設定

* 以下のプロファイルをダウンロード
  https://github.com/altercation/solarized/blob/master/osx-terminal.app-colors-solarized/Solarized%20Dark%20ansi.terminal
* 上記のプロファイルを読み込む
  * フォントを変更
  * テキストの色を「マーキュリー」に変更
  * 選択部分の色を「スノー」に変更し、不透明度を30%に変更
  * 点滅カーソル
  * ウィンドウのサイズを変更

### Homebrew

* git
* pyenv
  * `pyenv init`
* rbenv
  * `rbenv init`
* nvm
* gh

### GitHub CLIセットアップ

```bash
gh auth login
# SSHでログインし、キーを生成する
# ブラウザからログインする
```
