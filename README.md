# aoj-cpp

C++ solutions and learning notes for Aizu Online Judge.

## Requirements

- Visual Studio Code
- C++17に対応したg++（WindowsではMinGW-w64など）

## Windowsでの開発

Git、VS Code、MinGW-w64のg++をインストールし、`g++` にPATHを通します。
PowerShellで `git --version` と `g++ --version` が実行できることを確認してください。
インストールやPATHの変更後は、VS Codeを開き直してください。
整形・入力補完にはVS Codeの拡張機能「C/C++」(`ms-vscode.cpptools`) を使用します。

### VS Codeでビルド・実行

1. クローンした `aoj-cpp` フォルダーをVS Codeで開きます。
2. 実行したい問題の `main.cpp` を開き、保存してアクティブにします。
3. `Ctrl+Shift+B` でビルドします。成功すると同じフォルダーに `main.exe` ができます。
4. 「ターミナル」→「タスクの実行」→ `C++: Build and run active file` を選ぶと、
   ビルド後に実行します。入力が必要な問題では、ターミナルに値を入力してEnterを押します。
   実行を中断する場合は `Ctrl+C` を押します。

たとえば `ITP1/ITP1_1_B/main.cpp` では、`3` を入力すると `27` が表示されます。
タスクは保存済みのファイルをビルドするため、編集後は保存してから実行してください。
この設定はビルド・通常実行用です。F5によるデバッグ設定は含みません。

### PowerShellでビルド・実行

リポジトリのルートフォルダーから実行します。

```powershell
Set-Location -LiteralPath './ITP1/ITP1_1_B'
g++ -std=c++17 -Wall -Wextra -g main.cpp -o main.exe
if ($LASTEXITCODE -eq 0) { .\main.exe }
```

ビルドタスクは `g++` をPATHから探し、C++17と警告を有効にします。
ソースのフォルダーを作業場所にし、ファイル名でコンパイルします。
Ubuntuでは同じタスクが `main.out` を生成・実行します。
生成された `.exe` と `.out` は `.gitignore` の対象です。

### 別の環境へ移す際の確認

GitHubからのクローンには、移行元の未コミット変更や未プッシュのコミットは含まれません。
移行元のリポジトリで、次の確認を行ってください。

```bash
git status --short --branch
git fetch origin
git branch -vv
git log --oneline --branches --not --remotes
```

`status` で未コミット変更や未追跡ファイルを、`log` でリモート追跡ブランチにない
ローカルコミットを確認します。無視されたファイルは通常の `status` に表示されないため、
必要なローカルメモなども別途確認してください。未移行の内容があれば、移行元を
削除・初期化する前に保存・移行方法を決めてください。

## Structure

```text
aoj-cpp/
├── ITP1/
│   ├── ITP1_1_A/
│   │   └── main.cpp
│   └── ITP1_2_C_未実施/
│       └── main.cpp
├── .vscode/
│   └── tasks.json
├── .gitignore
└── README.md
```

## Progress

### Introduction to Programming I

進捗の記録方法：

- 未実施：フォルダー名は `ITP1_2_C_未実施` の形式で、中に空の `main.cpp` を置きます。チェックは付けません。
- 取り組み中：コードを記入したら、進捗更新時にフォルダー名の `_未実施` を外します。チェックは付けません。
- ローカル確認済み：ビルド・動作を確認した状態。チェックは付けません。
- 完了：AOJのAcceptedを確認したらチェックを付けます。

既存6問のチェックは実施済みの記録を引き継いでいます。
今後の進捗更新は依頼時にコードや確認結果をもとに行います。
コードの記入だけで完了とは判定しません。

- [x] ITP1_1_A
- [x] ITP1_1_B
- [x] ITP1_1_C
- [x] ITP1_1_D
- [x] ITP1_2_A
- [x] ITP1_2_B
- [ ] ITP1_2_C_未実施
- [ ] ITP1_2_D_未実施
- [ ] ITP1_3_A_未実施
- [ ] ITP1_3_B_未実施
- [ ] ITP1_3_C_未実施
- [ ] ITP1_3_D_未実施
- [ ] ITP1_4_A_未実施
- [ ] ITP1_4_B_未実施
- [ ] ITP1_4_C_未実施
- [ ] ITP1_4_D_未実施
- [ ] ITP1_5_A_未実施
- [ ] ITP1_5_B_未実施
- [ ] ITP1_5_C_未実施
- [ ] ITP1_5_D_未実施
- [ ] ITP1_6_A_未実施
- [ ] ITP1_6_B_未実施
- [ ] ITP1_6_C_未実施
- [ ] ITP1_6_D_未実施
- [ ] ITP1_7_A_未実施
- [ ] ITP1_7_B_未実施
- [ ] ITP1_7_C_未実施
- [ ] ITP1_7_D_未実施
- [ ] ITP1_8_A_未実施
- [ ] ITP1_8_B_未実施
- [ ] ITP1_8_C_未実施
- [ ] ITP1_8_D_未実施
- [ ] ITP1_9_A_未実施
- [ ] ITP1_9_B_未実施
- [ ] ITP1_9_C_未実施
- [ ] ITP1_9_D_未実施
- [ ] ITP1_10_A_未実施
- [ ] ITP1_10_B_未実施
- [ ] ITP1_10_C_未実施
- [ ] ITP1_10_D_未実施
- [ ] ITP1_11_A_未実施
- [ ] ITP1_11_B_未実施
- [ ] ITP1_11_C_未実施
- [ ] ITP1_11_D_未実施
