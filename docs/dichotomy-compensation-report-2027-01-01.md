# 平滑／粗糙二分補償曲線 — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。細 \(n\) 證據，唔係新 bound。

Script：`dichotomy-compensation-2027-01-01.py`  
Raw results：`dichotomy-compensation-results-2027-01-01.json`

## 設定

\(n=22\)，用三個參數掃描平滑程度：complete subfamily 大小 \(c\)、\(a_i\) bit-length、artificial alias 密度。每格三 seeds。量度 \(D_1=\text{TV}(m_k)/\text{alias}\)、character \(|S|\)、alias count、subset-sum support ratio、collision（\(\sum \text{mult}^2/2^n\)，\(1\) 即全 distinct）、max multiplicity。

補償假設：粗糙輸入（\(D_1\) 大）應該有可食結構——support 細可壓縮，或者近 distinct 可用 residue cover；平滑輸入靠 character 抵消。

## 結果（median，按 \(D_1\) 排序）

| Label | \(D_1\) | \(|S|\) | Alias | Support | Collision | Max mult |
|---|---:|---:|---:|---:|---:|---:|
| complete_c22 | 0.001 | 1.4 | 1437 | 1.000 | 1.00 | 1 |
| complete_c18 | 0.022 | 2.2 | 1438 | 0.752 | 1.51 | 2 |
| artificial_q16 | 0.049 | 20946 | 962113 | 0.000 | 13031 | 24036 |
| artificial_q8 | 0.097 | 35388 | 824768 | 0.000 | 25004 | 48235 |
| complete_c15 | 0.178 | 4.7 | 1437 | 0.688 | 1.71 | 3 |
| artificial_q4 | 0.207 | 54952 | 634050 | 0.000 | 57301 | 108486 |
| bits16 | 0.359 | 21.2 | 1400 | 0.107 | 14.38 | 36 |
| artificial_q2 | 0.501 | 132635 | 795396 | 0.000 | 105453 | 195336 |
| bits12 | 0.530 | 271.9 | 1133 | 0.009 | 203 | 377 |
| complete_c12 | 1.118 | 8.2 | 1435 | 0.846 | 1.33 | 4 |
| complete_c0（random） | 1.668 | 14.5 | 1393 | 0.895 | 1.23 | 6 |
| bits22 | 1.673 | 18.4 | 1530 | 0.910 | 1.19 | 5 |

AP 同 bits4/8 喺呢個 \(P\) scale 下 alias 為零，唔入表。

## 點讀

1. **\(D_1\) 一個座標唔夠，冇單一補償曲線。** Artificial \(D_1\) 好細（平滑）但 \(|S|\) 巨大，因為 alias mass 巨大、support 近零。平滑唔保證抵消贏，要同時睇 alias mass。
2. **粗糙邊嘅補償未量度到。** Random \(D_1=1.67\)、support \(0.895\)、collision \(1.23\)，近 distinct 係真，但 \(|S|=14.5\) 仍然遠大過 \(1\)，alias 約 \(1400\)。近 distinct 本身未兌現成演算法著數，至少喺呢啲量度入面冇。
3. **中間地帶兩邊唔靠。** bits16／bits12：\(D_1\) 中等、support 細、collision 高，\(|S|\) 反而更大。壓縮結構存在（support \(0.009\)–\(0.107\)），但要兌現需要 DP 類成本模型，唔係呢個 test 量度到嘅。
4. **二分要升級做二維。** 有效座標係 \((D_1,\text{alias mass}/\text{support})\)：平滑＋低 alias mass → character 贏（complete_c15 以上）；平滑＋高 alias mass＋細 support → 壓縮／DP 候選（artificial、bits12）；粗糙＋近 distinct → 未有兌現方法（random）。

## 判定

一維平滑／粗糙二分唔成立；二維版本有形狀，但粗糙邊（random-large，正係 worst-case 本體）仍然冇補償機制。呢個結果將問題收窄：唔係「平滑定粗糙」，而係「邊個二維區域有邊種兌現方法」，而 random 區域係空白。

下一步若追二分，要先為粗糙邊搵兌現方法（residue cover 成本、distinct sums 結構），否則二分只係分類，唔係演算法。
