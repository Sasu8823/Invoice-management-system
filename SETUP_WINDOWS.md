# Windows環境でのセットアップ手順

## 1. Rubyのインストール

### 方法A: RubyInstaller（推奨）

1. **RubyInstallerをダウンロード**
   - https://rubyinstaller.org/downloads/ にアクセス
   - Ruby 3.2.0 の "WITH DEVKIT" バージョンをダウンロード
   - 例: `rubyinstaller-devkit-3.2.0-1-x64.exe`

2. **インストール**
   - ダウンロードしたインストーラーを実行
   - 「Add Ruby executables to your PATH」にチェックを入れる
   - インストール完了後、MSYS2のセットアップが自動で始まります
   - プロンプトが表示されたら、`3` を入力してEnter（すべてのコンポーネントをインストール）

3. **インストール確認**
   ```powershell
   ruby --version
   ```
   バージョンが表示されればOKです。

### 方法B: Chocolateyを使用（既にChocolateyがインストールされている場合）

```powershell
choco install ruby --version=3.2.0
```

## 2. Bundlerのインストール

Rubyがインストールされたら、Bundlerをインストールします：

```powershell
gem install bundler
```

## 3. PostgreSQLのインストール

1. **PostgreSQLをダウンロード**
   - https://www.postgresql.org/download/windows/ にアクセス
   - インストーラーをダウンロードして実行

2. **インストール時の注意**
   - パスワードを設定（後で使用します）
   - ポート番号はデフォルトの5432でOK

3. **pg gem用のビルドツール**
   - PostgreSQLのbinディレクトリをPATHに追加するか
   - または、RubyInstaller DevKitを使用（方法Aでインストール済み）

## 4. Node.jsのインストール（Grover用）

1. **Node.jsをダウンロード**
   - https://nodejs.org/ にアクセス
   - LTS版をダウンロードしてインストール

2. **インストール確認**
   ```powershell
   node --version
   npm --version
   ```

## 5. プロジェクトのセットアップ

### 依存関係のインストール

```powershell
# Gemfileからgemをインストール
bundle install

# Node.jsパッケージをインストール
npm install
```

### データベースのセットアップ

1. **PostgreSQLの設定確認**
   - PostgreSQLが起動していることを確認
   - 必要に応じて、`config/database.yml` を編集して接続情報を設定

2. **データベースの作成とマイグレーション**

```powershell
# データベースを作成
rails db:create

# マイグレーションを実行
rails db:migrate

# シードデータを投入
rails db:seed
```

## 6. サーバーの起動

```powershell
rails server
```

ブラウザで http://localhost:3000 にアクセス

## トラブルシューティング

### bundleコマンドが認識されない場合

1. PowerShellを再起動
2. Rubyのインストールパスが正しくPATHに追加されているか確認
3. 手動でPATHに追加する場合：
   ```powershell
   $env:Path += ";C:\Ruby32-x64\bin"
   ```

### pg gemのインストールエラー

PostgreSQLの開発ライブラリが必要です。RubyInstaller DevKitを使用していることを確認してください。

### Groverのエラー

Puppeteerが必要です：
```powershell
npm install -g puppeteer
```

または、システムにChrome/Chromiumがインストールされていることを確認してください。
