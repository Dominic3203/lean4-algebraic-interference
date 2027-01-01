# Alias cancellation 潛在路線：大膽假設，小心求證

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色假設筆記。Shum 定向：未有人搵到，唔等於冇；應視為潛在路線。以下全部係待驗證假設，唔係新 bound。

## 大膽假設 H-C

存在一套只依賴局部、可計算特徵嘅 signed weights，作用喺 alias records 上面之後，大量 alias 項 exact 或近 exact 抵消；真正解保留已知非零權重，或者剩低嘅 survivor 數量指數低過現時 oriented-join pair-expansion rate。

形式上，現有方法計

\[
N=N_P-A_P,
\]

其中 \(N_P\) 係 modulo \(P\) 命中數，\(A_P\) 係 integer sum 唔等於 \(t\) 但 modulo \(P\) 命中嘅 alias 數。H-C 主張唔使逐個枚舉 \(A_P\)：先用 signed weighting 令 alias mass 大幅收縮，再由少量 survivor 或幾條 recovery equations 還原判定。

注意 Big O 榜只需要判定 \(N=0\) 定 \(N>0\)，唔一定要 exact counting。呢點令 H-C 比「exact 計出 \(A_P\)」弱一格，亦即係機會所在：signed survivor 只需要可靠分開零與非零，唔一定要逐個 alias 還原。

## 三條子假設

### C1. Involution pairing

存在一個可計算 involution，將 alias records 成對配起，權重正負相反；fixed points 只包括真正解或數量受控嘅 survivor。

候選配對：

- complement subset；
- block swap / mask reflection；
- central-block \(k\leftrightarrow m-k\) 對稱；
- orientation reversal；
- deficiency 相同但 canonical key 相反嘅 records。

求證重點：配對必須對任意 \(a_i\) 成立，唔可以只喺 all-equal 或有額外對稱嘅輸入先成立。

### C2. Character / finite-difference filter

用 roots-of-unity filter、character sum、target-shift finite difference 或 binomial weights，將 alias classes 按 quotient \(k=(w(I)-t)/P\) 分開，令 \(k\ne0\) 嘅貢獻相消或可控衰減，而 \(k=0\) 保留。

候選權重：

- \((-1)^{|I|}\) 或 block-mask parity；
- marking variable \(u^{|I|}\) 喺多個 \(u\) 值插值；
- \(\sum_j (-1)^j\binom mj N(t+jh)\) 類 finite difference；
- 對第二個 modulus \(Q\) 嘅 character \(\chi(w(I)-t)\)；
- deficiency / Hamming-layer dependent signs。

求證重點：權重必須局部可計算；若要先知 quotient \(k\) 先計到權重，就等於已經枚舉 alias，冇節省。

### C3. Signed estimator / variance cancellation

唔追求 exact pairing，而係用隨機 signed weights 估計 alias mass，令 estimator variance 嘅指數低過直接枚舉 pair expansion。Harmonic sketch 已用 random phases 做類似事；H-C 問 alias 嗰邊有冇未用盡嘅 second-moment cancellation。

求證重點：判定需要 error 細到分開 \(N=0\) 與 \(N>0\)。Variance 只跌常數倍唔夠，必須跌 exponent，或者配合 exact recovery equations。

## 小心求證：四級梯

### 第一級：細 \(n\) 枚舉同 cancellation ratio

喺細 \(n\) 枚舉全部 subsets，量度

\[
R=\frac{|\sum_{\text{alias }I} \omega(I)|}{\sum_{\text{alias }I}1},
\qquad
R_{\text{true}}=\frac{|\sum_{\text{true }I}\omega(I)|}{\sum_{\text{true }I}1}.
\]

想要 \(R\ll1\) 同時 \(R_{\text{true}}\) 唔接近零。候選 \(\omega\) 先試 parity、block parity、deficiency sign、character weights。

Control cases 必須同時過：

1. 所有 \(a_i\) 相等：碰撞最多；
2. \(a_i\) 係 2 嘅冪：subset sums distinct；
3. 隨機大整數：接近 distinct；
4. 小 bit-length：DP regime；
5. 人造多 alias 輸入：刻意令大量 \(w(I)=t+kP\)。

若只喺 all-equal case 有 cancellation，H-C 降級為特殊結構，唔可以推 worst-case exponent。

### 第二級：Feature-weight nullspace test

假設權重只依賴粗特徵，例如

\[
(|I|,\ \text{deficiency},\ \text{block counts},\ dp,\ \text{residue class}),
\]

將每個 alias class 寫成 feature vector，用線性代數查：有冇非平凡權重同時 annihilate alias classes、保留 true class？

- 若只有平凡解：呢組 features 唔夠，換 features 或放棄 C1/C2 呢個版本。
- 若解只喺細 \(n\) 出現、\(n\) 大就消失：overfitting，唔係機制。
- 若解有穩定公式：先至值得寫 lemma。

### 第三級：Survivor exponent estimate

若搵到 pairing/filter，量度 survivor 數量隨 \(n\) 增長嘅指數，同現時 pair-expansion rate \(1-\eta+\mu\rho\) 比較。必須證明 survivor exponent 真係低過現 rate，先至可能推郁 \(\eta\) 同 \(T\)。

### 第四級：Recovery 同 error accounting

證明 signed survivor 可以還原 \(N=0\) vs \(N>0\) 判定，error probability \(\le1/3\)，而且權重計算、bucket recovery、word-RAM 成本全部計入。未過呢級，唔宣稱新 bound。

## Kill criteria

出現以下任一情況，H-C 對應版本即刻降級或放棄：

- cancellation 只喺有額外對稱嘅輸入成立；
- 權重需要先知 alias quotient 或全局枚舉結果；
- true solutions 同 alias 一齊被消走，無法分開；
- survivor exponent 唔低過現 pair-expansion rate；
- variance 只改善常數，唔改善 exponent；
- 細 \(n\) pattern 隨 \(n\) 增大消失。

## 同現有排名嘅關係

B 格 rate-curve extraction 仍然係最平、最易 falsify 嘅第一 test；C 格唔再只係「後備」，而係一條平行潛在路線：用低成本第一、二級 test scout 機制存在性，未過 kill criteria 前唔投入重型證明。未有人搵到，係機會；但機會要過 control cases，先至升級做路線。

## 第一級 test 結果（2027-01-01）

已跑 cancellation ratio test（\(n=16,18,20,22\)，七個 control families，八類候選權重）。報告：`alias-cancellation-ratio-report-2027-01-01.md`；script 同 raw JSON 同目錄。

結論：H-C 未被 kill，但簡單權重版本被削弱。冇候選權重全域 exact 抵消兼保留真解；parity/block parity 消 alias 同時消真解，deficiency sign 獨立版本被 kill，character weights 喺結構化輸入失效。Random-large 嘅抵消係 \(\sqrt{A}\) random-level。弱訊號只有 powers-of-two + character_big / central_parity，未過 robustness test。下一步：換 target/\(P\)/\(Q\) 查訊號、加 no-solution 對照、做 feature-weight nullspace test。

## 弱訊號 robustness 同「填滿區間」線索（2027-01-01）

Robustness test 已跑（`alias-weak-signal-report-2027-01-01.md`）：powers-of-two + character 訊號真實，\(|S_{\text{alias}}|\) 唔隨 \(n\) 增長；機制 exact——subset sums 填滿 \([0,2^n)\) 每個一次，alias multiplicity \(m_k\) 係連續 \(k\) 區間上嘅 \(1\)（TV \(=4\)），character sum 係 geometric series。Random-large 同 artificial 嘅 TV\((m_k)\) 同 alias 量級或以上，冇抵消；block parity 降級。

Shum 定向（2027-01-01）：**「填滿區間係鞏固結構，值得維持呢條線索。」** 即 C2 character 版本唔因 worst-case 前提未成立而棄置；「填滿區間／低 TV \(m_k\)」保留為結構線索，待查：

- oriented join 實際 regime（central layer、block records）入面，\(m_k\) 或等效 multiplicity 序列有冇近填滿、低 TV 結構；
- 輸入入面 complete subfamily（排序後 \(a_{i+1}\le1+\sum_{j\le i}a_j\)，subset sums 填滿區間）嘅 convolution 能否平滑其餘部分嘅 \(m_k\)；
- 揀 \(Q\) 做第二 modulus filter 能否喺 \(m_k\) 唔平滑時仍令 signed sum 細，連同計算成本。

未答到之前，呢條係維持中嘅線索，唔係已成立嘅 worst-case 路線。
