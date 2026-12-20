# M-1 グランプリ 好みの地図

https://kosugitti.github.io/m1mds/

M-1 グランプリ決勝の審査員の採点から演者の地図を作り，自分でつけた点を重ねて遊ぶアプリです。

- 地図: 採点表から演者どうしのユークリッド距離を求め，非計量 MDS(`MASS::isoMDS`)で2次元に並べる(MDPREF も選べる)
- 好み: PREFMAP(ベクトル・理想点の円/楕円/一般)と電位マップ(等高線マップモデル)
- [shinylive](https://posit-dev.github.io/r-shinylive/)(webR)でブラウザの中だけで動き，入力した点はどこにも送りません

分析には R パッケージ mdspace の `prefmap_mds()`・`contour_mds()` を `mdspace/` に同梱しています(MIT)。

## 構成

- `app.R` アプリ本体
- `data/history.csv` 過去の決勝の審査員の点(縦長)，`data/judges.csv`・`data/acts.csv` 今年の分
- `make_history.R` `history.csv` を作る
- `check/` 採点の点を Wikipedia と公式アーカイブで突き合わせるスクリプト(取ってきたページはリポジトリに入れない)
- `publish.sh` 書き出して gh-pages へ公開する
