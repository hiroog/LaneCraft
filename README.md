# LaneCraft · HANABI ULTRA

[Lane](https://github.com/hiroog/lane) で作った Windows 向けの一人称ボクセルサンドボックスです。海辺の花火大会も、昼の島の水や溶岩も、CPU で計算・描画します。

![三日月の下で虹色の大玉と金色のしだれ柳が開き、海に映るフィナーレ](docs/screenshots/festival.png)

起動すると花火大会が始まります。`F11` で全画面にして、`Space` で虹色の大玉を打ち上げてみてください。煙が残っているうちに `K` を押すと、次の花火の光で煙の色が変わります。

| 虹色の大玉と水面の反射 | 昼の海岸を流れる溶岩と TNT |
| --- | --- |
| [![虹色の大玉](docs/screenshots/rainbow.png)](docs/screenshots/rainbow.png) | [![溶岩と TNT](docs/screenshots/coast.png)](docs/screenshots/coast.png) |
| **海岸での連鎖爆発** | **海水が流れ込んだクレーター** |
| [![爆風と飛び散る破片](docs/screenshots/chain.png)](docs/screenshots/chain.png) | [![爆破後の海岸](docs/screenshots/crater.png)](docs/screenshots/crater.png) |

画像はすべてゲームから出力した 1920×1080 のフレームです。[キャプチャ一覧](docs/screenshots/)

## ビルドと起動

Windows で Python 3、LLVM/Clang、MSVC、Windows SDK を用意します。以下は PowerShell で LaneCraft と Lane を同じ親フォルダに取得する手順です。

```powershell
git clone https://github.com/hiroog/lane.git
git clone https://github.com/hiroog/LaneCraft.git
Set-Location LaneCraft
```

すでに両方のリポジトリがある場合は、LaneCraft のルートから実行します。

```powershell
$env:PYTHONUTF8=1
New-Item -ItemType Directory -Force build | Out-Null
..\lane\bin\lane.cmd build src\main.lane -l user32 -l gdi32 -l winmm -o build\LaneCraft.exe
.\build\LaneCraft.exe
```

## 遊び方

| キー | 操作 |
| --- | --- |
| `P` / `Space` / `L` / `K` | 自動打ち上げの切り替え / 虹色の大玉 / しだれ柳 / 単色の花火 |
| `J` / `C` / `R` | 夜の観覧地点 / 昼の TNT 海岸 / 島の展望地点 |
| 左ドラッグ / `WASD` / `E`・`Q` | 視点変更 / 水平移動 / 上昇・下降 |
| 左クリック / 右クリック | 照準を合わせたブロックの破壊 / 設置 |
| `1`〜`7` / `8` / `9` / `0` | 建材 / 水源 / 溶岩 / TNT を選択 |
| `U` / `V` / `F11` | ULTRA 画質 / 効果音 / 全画面の切り替え |
| `Esc` | 終了。地形の変更は保存されません |

海岸の連鎖爆発を試すには、`C` で浜辺に移動し、照準を動かさずに `T`、`M` の順に押します。花火に戻るには `J` を押します。

[全操作・描画の仕組み・テスト方法](docs/guide.md) · [Lane のエントリーポイント](src/main.lane) · [MIT ライセンス](LICENSE)

## キャプチャの更新

ビルド後に以下を実行すると、[撮影スクリプト](tools/screenshots.ps1) がテストを実行し、`docs/screenshots/` の PNG 5枚を更新します。中間ファイルは `build/` に出力されます。

```powershell
.\tools\screenshots.ps1
```
