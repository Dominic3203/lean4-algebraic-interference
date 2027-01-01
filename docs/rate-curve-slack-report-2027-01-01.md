# rateL / rateR slack extraction — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。公式由公開 Lean source 讀出，冇執行下載 code；數值結果唔係新 bound。

Script：`rate-curve-slack-extraction-2027-01-01.py`  
Raw results：`rate-curve-slack-results-2027-01-01.json`

來源：HarshaMatta/subset-sum-048235095-lean，commit `515a63fd69650e1e18fbcb7505305c88c0a704a1`，`Submission/Fast/Liu5/BoundsR3.lean` 嘅 `rateL_le_target` / `rateR_le_target`，同 `Params.lean` 嘅 split constants。

## 公式

\[
r_0=0.016721939,\qquad c_j=0.3961,\qquad c_s=4,\qquad t=dp\in[0,0.14]
\]

\[
x=\tfrac12+s(1+c_j)t,\quad
j=\tfrac12(r_0+s c_j t+c_s t^2),\quad
j_o=\tfrac12(r_0-s c_j t+c_s t^2)
\]

\[
\operatorname{rate}_s(t)=
\frac{h_2(\tfrac12-t)+x\bigl(1-h_2(j/x)\bigr)+j_o}{3},
\qquad s=+1\;(L),\;-1\;(R).
\]

Lean theorem target：\(0.4823508885\)。Matta internal exponent：\(0.4823508895\)。

## 結果

| Curve | Max | argmax \(dp\) | Slack vs Lean target | Slack vs internal \(T\) |
|---|---:|---:|---:|---:|
| rateL | 0.482350888140 | 0 | \(3.60\times10^{-10}\) | \(1.36\times10^{-9}\) |
| rateR | 0.482350888141 | \(5.3\times10^{-7}\) | \(3.59\times10^{-10}\) | \(1.36\times10^{-9}\) |

兩條 curves 喺 \(dp=0\) 幾乎重合，而且最大值就喺中央層 \(dp\approx0\)，唔係區間內部平衡點。離開中央之後跌得好快：

| \(dp\) | rateL | rateR |
|---:|---:|---:|
| 0 | 0.4823508881 | 0.4823508881 |
| 0.01 | 0.4820301393 | 0.4820065370 |
| 0.02 | 0.4811100434 | 0.4809208122 |
| 0.05 | 0.4752750479 | 0.4723990065 |
| 0.10 | 0.4575333682 | 0.4403794854 |
| 0.14 | 0.4379913033 | 0.4055658145 |

\(dp\ge0.01\) 已經有 \(3\times10^{-4}\) 以上 slack。成條 curve 嘅 tight 位只有中央層一個點。

## Sensitivity

- \(\partial(\text{combined max})/\partial r_0\approx-0.813\)：加大 \(r_0\)（flip 總量）會壓低 retained rate。Retained cell 本身想 \(r_0\) 越大越好，所以 \(r_0\) 必然係被另一格（pair expansion / coverage / filter 成本）頂住，唔係 retained cell 內部最優。
- \(\partial/\partial c_j\approx0\)、\(\partial/\partial c_s\approx0\)：最大值喺 \(dp\approx0\)，\(c_j t\) 同 \(c_s t^2\) 項喺嗰度消失。
- \(c_j\) 嘅角色係將 \(dp=0\) 處導數壓到接近零：rateL\('(0)\approx-3.9\times10^{-6}\)，rateR\('(0)\approx+3.2\times10^{-6}\)。單獨 re-optimise \(c_j\) 得 \(0.39609571\)，同現值 \(0.3961\) 只差 \(4.3\times10^{-6}\)，gain 約 \(9\times10^{-13}\)，可以忽略。
- 單獨 re-optimise \(c_s\) gain 約 \(6\times10^{-13}\)，同樣可以忽略。
- Retained-only 聯合 re-optimisation 會將 \(r_0\) 推到搜尋邊界，gain \(1.6\times10^{-2}\)；呢個數字冇意義，因為佢忽略咗頂住 \(r_0\) 嘅另一格。佢只證明 retained cell 唔係 \(r_0\) 嘅約束來源。

## 回答原問題：\(\eta\) 仲可以跌幾多？

Rate curves 本身唔含 \(\eta\)；佢哋直接約束 \(T\)。Retained max 距 internal \(T\) 只剩 \(1.36\times10^{-9}\) slack。經 harmonic moment 導數 \(dT/d\eta\approx0.807\) 換算，\(\eta\)-equivalent 約 \(1.68\times10^{-9}\)，而且呢個換算仲假設其他每一格都有 slack。

同時 harmonic moment floor 係 \(0.482350887889\)，距 internal \(T\) 約 \(1.61\times10^{-9}\)，同 retained max 只差約 \(2.5\times10^{-10}\)。

結論：**現架構常數下，\(\eta\) 冇 \(10^{-6}\) 量級空間；可用 slack 只有 \(10^{-9}\) 量級，實際上等於零。** 三格——retained rate 中央層、harmonic moment floor、internal exponent——已經貼埋一齊。

## 下一步含義

1. 再 tune \(c_j\)、\(c_s\) 冇用，gain 在 \(10^{-12}\) 量級。
2. 真正槓桿係 \(r_0\) 嘅 tradeoff：retained rate 想加大 \(r_0\)，另一格唔畀。下一步要抽出頂住 \(r_0\) 嗰格嘅 exact rate 公式（pair expansion / coverage），睇兩條 rate 喺 \(r_0\) 方向點相交、邊度有 slack。
3. 若 \(r_0\) tradeoff 亦貼死，B 格就封頂；之後只剩 A 格 harmonic score variational，或者 C 格 alias cancellation 呢類結構性路線。
