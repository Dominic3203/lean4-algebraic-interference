# Complete subfamily 平滑 \(m_k\) — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。細 \(n\) 證據，唔係新 bound。

Script：`complete-subfamily-smoothing-2027-01-01.py`  
Raw results：`complete-subfamily-smoothing-results-2027-01-01.json`

## 設定

輸入 = complete subfamily（subset sums 填滿區間）\(c\) 個元素 + random-large 其餘 \(n-c\) 個，\(n=22,24\)，每格三個 seeds，\(P\approx2^{0.523223092n}\)，character weight 同之前一樣。量度 alias multiplicity \(m_k\) 嘅 TV/alias 同 signed alias sum \(|S|\)。

三種 complete family：

- **powers**：\(1,2,4,\dots,2^{c-1}\)，區間長 \(2^c\)，multiplicity 恆 \(1\)；
- **fib**：Fibonacci-like complete，區間長約 \(\phi^c\)，multiplicity 平滑但冗餘；
- **scaled**：\(d\cdot\{1,2,4,\dots\}\)，\(d\approx2^{n/3}\)，填滿步長 \(d\) 嘅 arithmetic progression。

## 結果（median，\(n=24\)）

| Family | \(c\) | 區間長/\(P\) | TV/alias | \(|S|\) | \(|S|/\sqrt{A}\) |
|---|---:|---:|---:|---:|---:|
| （無 complete） | 0 | 0 | 1.663 | 42.44 | 0.805 |
| powers | 9 | 0.085 | 1.659 | 21.23 | 0.403 |
| powers | 12 | 0.679 | 1.428 | 11.58 | 0.220 |
| powers | 15 | 5.43 | 0.293 | 4.21 | 0.080 |
| powers | 18 | 43.5 | 0.047 | 5.40 | 0.102 |
| fib | 15 | 0.428 | 1.898 | 204.76 | 4.018 |
| fib | 18 | 1.82 | 1.413 | 78.86 | 1.506 |
| scaled | 12 | 174 | 1.528 | 16.16 | 0.306 |
| scaled | 18 | \(1.1\times10^4\) | 1.704 | 7.31 | 0.139 |

\(n=22\) 同一 pattern：powers \(c=15\)（區間/\(P=11.2\)）TV/alias 跌到 \(0.176\)，\(|S|=2.45\)；\(c=18\) TV/alias \(0.024\)。

## 點讀

### 1. 平滑真係發生，但有明確門檻

Powers complete subfamily 嘅區間長一旦明顯大過 \(P\)（區間/\(P\gtrsim5\)），TV/alias 由 \(1.66\) 跌到 \(0.05\)–\(0.29\)，\(|S|\) 跌到 \(O(1)\) 量級（\(2.5\)–\(5.4\)），alias 數不變。Convolution 平滑 \(m_k\) 呢個機制成立。

門檻條件：\(2^c\gg P\approx2^{0.523n}\)，即 \(c\gtrsim0.523n\)，而且要明顯大過先有強平滑（實驗入面 \(c=15/22\approx0.68n\)、\(15/24=0.625n\) 先強；\(c=12\) 只係部分）。

### 2. 填滿步長必須係 1，區間長唔夠

Scaled family 區間長係 \(P\) 嘅過萬倍，但填滿步長係 \(d\approx2^{n/3}\)，TV/alias 完全唔跌（約 \(1.5\)–\(2.0\)）。\(|S|\) 有跌但靠 character factor 嘅另一種效應，唔係 \(m_k\) 平滑。

Fib family multiplicity 本身平滑，但區間長 \(\phi^c\) 太短，同一 \(c\) 下區間/\(P\) 細一個量級，冇平滑，\(|S|\) 甚至更差。冗餘 complete 唔著數；powers 嘅最大區間長先係關鍵。

### 3. Worst-case 含義

平滑需要輸入含有佔多數元素嘅 powers-like complete subfamily。Worst-case 輸入（random-large）冇呢種結構，所以呢個 test 唔能夠直接升級做 worst-case 路線。

但線索維持嘅理由變得更具體：**「填滿區間」鞏固結構嘅作用範圍可以量度**——區間長/\(P\)、填滿步長、TV/alias 三個數決定抵消強度。下一步若追呢條線，問題係演算法能否主動製造填滿結構，例如：

- 揀細啲嘅 \(P\) 令現有 complete subfamily 過門檻，代價係 \(\eta\) 跌、harmonic 格變差，tradeoff 要計；
- 將輸入分塊，令每塊 records 嘅 key 分佈近填滿；
- 用 affine filter / orientation 人工平滑 effective multiplicity。

每一項都要計成本，未計之前唔宣稱新 bound。
