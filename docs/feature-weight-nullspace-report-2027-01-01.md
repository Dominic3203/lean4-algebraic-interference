# Feature-weight nullspace test — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。細 \(n\) 證據，唔係新 bound。

Script：`feature-weight-nullspace-2027-01-01.py`  
Raw results：`feature-weight-nullspace-results-2027-01-01.json`

## 設定

權重只可以依賴粗特徵，同一組權重必須跨 instance 成立，否則係 overfitting。\(n=20\)，五個 families（powers、random-large、artificial、complete+rest、small-bit），train 80 instances、test 40 instances，\(P\) 兩個 scale。用 ridge-regularised least squares 解權重，約束 train 平均 \(R_{\text{true}}=1\)，再喺 held-out instances 同 held-out family 評估。

Feature sets：

- `size_parity_dp`：8 bins（最粗 control）
- `size`：\(|I|\)，21 bins
- `size_central`：\((|I|,\text{central count})\)，168 bins
- `block_counts`：\((\text{countA},\text{countM},\text{countB})\)，448 bins

## 結果（median）

| Features | Dim | Train \(R_{\text{alias}}\) | Test \(R_{\text{alias}}\) | Test \(R_{\text{true}}\) | Test \(|S_{\text{alias}}|\) |
|---|---:|---:|---:|---:|---:|
| size_parity_dp | 8 | 0.033 | 0.024 | 0.155 | 29.1 |
| size | 21 | 0.019 | 0.019 | 0.553 | 21.7 |
| size_central | 168 | 0.0007–0.017 | 0.015–0.033 | 0.083–0.312 | 12.0–40.1 |
| block_counts | 448 | 0.0000–0.015 | 0.008–0.015 | 0.113–0.138 | 7.1–16.8 |

Held-out artificial family（train 時完全冇見過）：所有 feature sets 嘅 \(|S_{\text{alias}}|\) median 由 \(3378\) 到 \(29022\)，\(R_{\text{true}}\) 只有 \(0.022\)–\(0.330\)。

## 點讀

1. **高維 feature 嘅 train 近零係 overfitting。** `block_counts` 448 維、80 條 train 方程，train \(R_{\text{alias}}\) 可以壓到 \(0.0000\)，但 test 只剩 \(0.008\)–\(0.015\)，同 random-level 同量級（alias 約 \(700\) 時 \(1/\sqrt{A}\approx0.038\)，改善唔到一個量級）。
2. **真解保留唔住。** 所有設定 test \(R_{\text{true}}\) median 都遠低過 \(1\)（\(0.08\)–\(0.55\)）。權重消 alias 嘅同時消真解，同第一級 parity 結果一致。
3. **跨 family 完全唔 generalize。** Held-out artificial 嘅 \(|S|\) 爆到數千至數萬。冇穩定公式，只有對 train 分佈嘅擬合。
4. 粗 feature（8–21 bins）train/test 差距細，但 \(R_{\text{alias}}\) 本身就係 random-level，冇機制。

## 判定

**Feature-weight 版本被 kill。** 只依賴 \((|I|,\text{deficiency},\text{block counts},dp)\) 嘅權重，唔存在跨 instance 穩定、annihilate alias 同時保留真解嘅非平凡解；細 \(n\) 出現嘅近零解係 overfitting，符合假設卡 kill criteria。

C 格剩低嘅活線索只有兩條：

- 「填滿區間」低 TV \(m_k\) 結構（已量度門檻，待主動製造方法）；
- adaptive \(Q\) 第二 modulus filter（待計成本）。

Parity、block parity、deficiency sign、feature weights 四個簡單版本全部已 falsify。
