# Alias 弱訊號 robustness 追蹤 — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。細 \(n\) 證據加 exact 機制識別，唔係新 bound。

Script：`alias-weak-signal-robustness-2027-01-01.py`  
Raw results：`alias-weak-signal-results-2027-01-01.json`

## 問題

第一級 ratio test 入面，powers-of-two + character_big 嘅 signed alias sum 係 \(O(1)\) 量級，central_parity 亦低過 random-level。呢個係真機制定 target / \(P\) / \(Q\) 巧合？

## Part A：Character 訊號 robust，而且機制 exact

Powers-of-two subset sums 恰好係 \(0,\dots,2^n-1\) 每個一次。Alias 集合係

\[
\{x=t+kP\in[0,2^n):k\ne0\},
\]

character signed sum 係 geometric series：

\[
S=\sum_{k\ne0}\omega^k,\qquad \omega=e^{2\pi iP/Q},
\qquad |S|\le\frac{2}{|1-\omega|}.
\]

換 \(n=18\) 至 \(26\)、七個 targets（包括邊界同隨機）、\(P\) 三個 scale、\(Q\) 三個 scale，共 315 cases：

| \(n\) | Median alias 數 | Median \(|S|\) | Max \(|S|\) |
|---:|---:|---:|---:|
| 18 | 383 | 1.27 | 13.27 |
| 20 | 744 | 1.08 | 7.60 |
| 22 | 1437 | 1.40 | 9.93 |
| 24 | 2782 | 1.71 | 10.42 |
| 26 | 5389 | 1.06 | 11.64 |

Alias 數隨 \(n\) 指數增長，\(|S|\) 唔增長。訊號係真嘅，唔係巧合；max 較大嘅 cases 係 \(\omega\) 接近 \(1\)（\(P/Q\) phase 對齊）嗰陣，geometric bound 本身變大。

## Part B：Block parity 訊號弱啲，唔係 \(O(1)\) 保證

換 block 位置、target、\(P\) scale（\(n=18\) 至 \(24\)）：

| Block | Median \(|S|\) | Max \(|S|\) |
|---|---:|---:|
| middle_third | 6.0 | 55 |
| middle_half | 13.5 | 72 |
| low_third | 2.0 | 21 |
| high_third | 2.0 | 16 |
| single_bit | 2.0 | 205 |

Median 細，但 max 隨 alignment 爆大，single-bit 甚至去到 205。呢個係 Walsh function 沿 arithmetic progression 嘅 character sum，通常細、偶然大，冇 geometric series 嗰種 exact \(O(1)\) 結構。Central parity 訊號降級為次要現象。

## Part C：機制推廣條件——\(m_k\) 嘅 total variation

一般輸入定義 alias multiplicity

\[
m_k=\#\{I:w(I)=t+kP\},\qquad S=\sum_k m_k\omega^k.
\]

Summation by parts 畀出 \(|S|\lesssim \operatorname{TV}(m_k)/|1-\omega|\)。Powers-of-two 嘅 \(m_k\) 係連續區間上嘅 \(1\)，TV \(=4\)，所以 exact 抵消。其他 families（\(n=22\)）：

| Family | Alias 數 | \(k\) range | Max \(m_k\) | TV\((m_k)\) | \(|S|\) | \(\sqrt{A}\) |
|---|---:|---:|---:|---:|---:|---:|
| powers_of_two | 1437 | 1438 | 1 | 4 | 2.13 | 38 |
| random_large | 1448 | 9812 | 3 | 2266 | 65.95 | 38 |
| artificial_alias | 901155 | 62 | 45664 | 178934 | 45043 | 949 |

Random-large subset sums 近乎 distinct，但散佈喺遠大過 alias 數嘅 \(k\) range 入面，\(m_k\) 稀疏唔規則，TV 同 alias 數同量級，冇抵消。Artificial alias 嘅 \(m_k\) 巨大但起伏同樣巨大，\(|S|\) 遠超 \(\sqrt{A}\)。

## 判定

弱訊號**真實但特殊**：

- Character 抵消嘅 exact 機制係 geometric series，前提係 alias multiplicities \(m_k\) 係低 total variation 嘅平滑序列。
- Powers-of-two 滿足前提係因為 subset sums 填滿成個區間、每個恰好一次。呢個正係 distinct-subset-sums 極端情形。
- Worst-case 輸入可以令 \(m_k\) 稀疏唔規則（random-large）或者巨大起伏（artificial），前提唔成立，抵消失效。

所以 H-C 嘅 character 版本要升級做路線，必須證明以下其中一項，否則只係特殊結構：

1. 喺 oriented join 實際處理嘅 regime 入面，\(m_k\) 有低 TV 結構；或者
2. 可以揀 \(Q\)（即 \(\omega\)）令 \(\sum_k m_k\omega^k\) 細，即使 \(m_k\) 唔平滑——呢個等於第二 modulus filter，要計揀 \(Q\) 同計算 signed sum 本身嘅成本；或者
3. 用其他權重令有效 multiplicity 變平滑。

下一步若繼續 C 格，feature-weight nullspace test 仍然係平嘅 falsification；但預期要先答 \(m_k\) 平滑性呢個問題，先值得投入證明。
