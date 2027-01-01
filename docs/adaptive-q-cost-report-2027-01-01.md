# Adaptive \(Q\) 成本會計 — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout \(+\) 成本會計。唔係新 bound。

Script：`adaptive-q-cost-2027-01-01.py`  
Raw results：`adaptive-q-cost-results-2027-01-01.json`

## 收益邊（數值）

\(n=22\)，\(Q\) 取 \(2^{0.523n}\) 附近 2000 個 primes，量度 \(|S_{\text{alias}}(Q)|\) 分佈同 best-of-\(K\)：

| Family | Alias | Median \(|S|\) | Best-of-10 | Best-of-100 | Best-of-1000 | \(|S|<1\) 比例 |
|---|---:|---:|---:|---:|---:|---:|
| random_large | ~1450 | 26.8 | 8.1 | 2.8 | 0.5–1.4 | 0.1–0.2% |
| artificial | ~880000 | 37057 | 37057 | 37057 | 37036 | 0 |

Random 輸入揀 frequency 真係有收益：best-of-1000 將 \(|S|\) 壓到 \(O(1)\)。Parseval 解釋：平均 \(|S|^2=\sum_k m_k^2\)，random 情況 RMS 約 \(\sqrt{\text{alias}}\approx38\)，分佈尾部有細值。Artificial 冇收益：\(Q\) 喺同一 scale 變化，\(\omega=e^{2\pi iP/Q}\) 幾乎唔郁，\(|S|\) 恆定。

## 成本邊（會計）

收益要兌現，演算法要喺唔枚舉 alias 嘅情況下評估 \(|S(Q)|\) 嚟揀 \(Q\)。三條評估路線：

1. **Roots-of-unity filter**：\(S(Q)=\frac1P\sum_{r\bmod P}\zeta^{-t}\prod_i(1+\omega_P^{ra_i}\zeta^{a_i})\)，\(P\) 項、每項 \(O(n)\)，成本 \(2^{\eta n}=2^{0.523n}\)，指數大過現時 \(T=0.482\)。評估一個 \(Q\) 已經爆 budget，唔好講 1000 個。
2. **枚舉 alias 再計**：即係 oriented join 本身，冇慳到。
3. **Sketch 估計**：要分辨 \(|S|\approx1\) 同 \(|S|\approx27\)，估計誤差要 \(O(1)\)；alias mass 約 \(2^{0.477n}\)，相對誤差要 \(2^{-0.477n}\)，sketch 成本同 exact 同量級。

即係 adaptive \(Q\) 嘅收益係真，但評估 oracle 唔存在喺 budget 內。揀 \(Q\) 需要嘅資訊量同解原問題同量級。

## 判定

Adaptive \(Q\) 作為獨立路線封頂：收益邊成立（random best-of-1000 到 \(O(1)\)），成本邊唔成立（單次評估指數 \(0.523>T\)）。

保留價值：如果將來有平價 \(|S(Q)|\) 估計方法（例如 harmonic sketch 副產品），呢個收益表就係兌現依據。而家唔值得再投入。

Cell C 活線索剩返一條：填滿區間低 TV \(m_k\)，待主動製造成本模型。
