# Git設定ガイド

このメモは、ノートPCとデスクトップPCで同じ作業フォルダを共有するためのGit設定メモです。

## 今回使うGitHubリポジトリ

`https://github.com/murakami190-max/codex-workspace.git`

## 基本の考え方

Gitは、ファイルの変更履歴を保存する道具です。

GitHubは、その履歴をインターネット上に置いて、別のPCからも受け取れるようにする場所です。

```text
ノートPC
  ↓ 変更を保存して送る
GitHub
  ↓ 変更を受け取る
デスクトップPC
```

## このフォルダで共有するもの

共有するもの:

- `README.md`
- `作業メモ.md`
- `フォルダ確認.md`
- `Git設定ガイド.md`
- `テンプレート/`
- `プロジェクト/`

共有しないもの:

- `ai_work/`
- `ai_output/`
- `original_backup/`
- `_old/`
- `資料/`
- APIキー、パスワード、認証コードなどの秘密情報

共有しないものは `.gitignore` に書いてあります。

## ノートPCで最初に行うこと

1. Gitの名前とメールアドレスを設定する
2. このフォルダをGit管理にする
3. 最初の保存を作る
4. GitHubのリポジトリにつなぐ
5. GitHubへアップロードする

## 初回設定の実行方法

このフォルダには、初回設定用の `Git初回設定コマンド.ps1` を用意しています。

Codexの安全な実行環境からは `.git` 管理フォルダへの書き込みが制限される場合があります。そのため、初回だけはWindowsの通常ユーザー操作で実行するのがおすすめです。

手順:

1. エクスプローラーでこのフォルダを開く
2. `run_git_setup.cmd` をダブルクリックする
3. GitHubのログイン画面が出たら、画面に従ってログインする
4. 最後に「GitHubへの初回アップロードが完了しました」と表示されたら完了

もし途中で止まった場合は、画面の内容か `Git初回設定ログ.txt` をCodexに見せてください。

`run_git_setup.cmd` が開かない場合は、次の方法を使います。

1. エクスプローラーでこのフォルダを開く
2. 何もないところで右クリックする
3. `ターミナルで開く` または `PowerShellで開く` を選ぶ
4. 次の1行を貼り付けてEnterを押す

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\git_setup.ps1"
```

通常は `run_git_setup.cmd` だけを使えば大丈夫です。

## 初回設定で実行される内容

`Git初回設定コマンド.ps1` は、次の作業をまとめて行います。

```powershell
git init
git config user.name "murakami190-max"
git config user.email "murakami190-max@users.noreply.github.com"
git branch -M main
git add .
git commit -m "Initial Codex workspace setup"
git remote add origin "https://github.com/murakami190-max/codex-workspace.git"
git push -u origin main
```

この設定では、個人メールアドレスをGitの履歴に出さないため、GitHub用の `noreply` 形式のメールアドレスを使っています。

## ふだんの使い方

ノートPCで作業した後:

1. 変更を確認する
2. 変更を保存する
3. GitHubへ送る

デスクトップPCで作業を始める前:

1. GitHubから最新状態を受け取る
2. 作業する
3. 変更を保存してGitHubへ送る

## 注意

原本や秘密情報をGitHubへ送らないようにします。

特に、`資料/`、`original_backup/`、`ai_work/` の中身は、必要がある場合だけ慎重に扱います。
