# 頂住 \(r_0\) 嗰格：colliding pairs rate

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。公式由公開 Lean source 讀出，冇執行下載 code；數值定位，唔係新 bound。

來源：HarshaMatta/subset-sum-048235095-lean，commit `515a63fd69650e1e18fbcb7505305c88c0a704a1`，`Submission/Fast/Liu5/StageErr.lean`（pair bound）同 `BoundsR3.lean`（`U_pair_R3`）。

Script：`r0-constraining-cell-2027-01-01.py`  
Raw results：`r0-constraining-cell-results-2027-01-01.json`

## 公式

頂住 \(r_0\) 嘅係 **colliding nonzero-discrepancy pairs** 格。Pair 數量指數嚟自 \(2^{\,n-2m+j_1+j_2}\)（\(m=n/3\)，\(j_1+j_2\approx r_0 m\)），乘 prime-divisor 因子 \(2^{-\eta n}\)：

\[
\text{pair\_rate}(r_0,\eta)=1+\frac{r_0}{3}-\eta.
\]

Lean 入面常數寫成 \(1+1672194/300000000-\eta\)，其中 \(1672194/300000000=0.00557398\approx r_0/3\)。

Retained rate 喺 \(dp=0\)：

\[
\text{ret\_rate}(r_0)=\frac{3/2-h_2(r_0)/2+r_0/2}{3}.
\]

## 數值

| 量 | 值 |
|---|---:|
| retained rate（\(dp=0\)，現 \(r_0\)） | 0.482350888140 |
| pair rate（現 \(r_0,\eta\)） | 0.482350887667 |
| 差（retained − pair） | \(4.74\times10^{-10}\) |
| 交點 \(r_0^*\) | 0.016721939413 |
| 現 \(r_0\) | 0.016721939 |
| 交點 rate | 0.482350887804 |
| \(\partial\,\text{ret}/\partial r_0\) | \(-0.813\) |
| \(\partial\,\text{pair}/\partial r_0\) | \(+1/3\) |

## 點讀

1. **\(r_0\) 坐喺交點上。** 現 \(r_0\) 同 retained/pair 交點只差 \(4\times10^{-10}\)。Retained 想 \(r_0\) 大（導數 \(-0.813\)），pair 想 \(r_0\) 細（導數 \(+1/3\)），兩格互相頂住，冇得靠調 \(r_0\) 偷位。
2. **三格同時貼住。** Harmonic moment floor \(0.482350887889\)、pair rate \(0.482350887667\)、retained max \(0.482350888140\)，三者相距約 \(5\times10^{-10}\)。成個架構係三格交點，唔係一格 slack 另一格 tight。
3. **\(\eta\) 方向都頂住。** \(\eta\) 跌令 harmonic floor 跌（導數約 \(0.807\)），但 pair rate 升（導數 \(-1\) 對 \(\eta\)）。\(\eta\) 升則相反。現 \(\eta\) 係 harmonic 同 pair 嘅平衡點附近。

## 判定

Cell B（oriented join 參數調校）正式封頂：\(r_0,c_j,c_s,\eta\) 全部坐喺交點，調參空間係 \(10^{-9}\) 量級。剩低嘅結構路線只有：

- Cell A：harmonic score variational／更 sharp moment inequality；
- Cell C：alias cancellation（活線索：填滿區間低 TV \(m_k\)、adaptive \(Q\)）；
- 或者新架構（唔同 \(\mu\)、唔同 join 形狀），但嗰個係重做，唔係調參。
