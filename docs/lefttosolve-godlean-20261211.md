# Left to Solve — 類似 god.lean 的未解證明（簡單搜尋，2026-12-11 02:15 HKT）

god.lean 核心（gist d5743df2e7b257e2aea5cc746ea206a3）：Vandermonde lemma、GodBinomialFin product identity ∏ x_i = Σ (-1)^{m-|S|} · C(Σ x_i, m)、HardwarePartition。

## 最接近、仍然未解

### 1. Monomial base change and the Vandermonde — https://lefttosolve.com/p/mo-271217
- 狀態：**未解**。一個 Lean 證明被接受，但證明的係寫錯咗嘅版本：正式陳述只限 n ≤ 3，一般 n 未證。
- 內容：falling factorials 下 Vandermonde 行列式嘅兩個求值，det = 2^n ∏(x_j²−x_i²) 等。
- 難度 72/100，47 分。來源 MathOverflow，組合／一般代數。
- 同 god.lean 嘅 Vandermonde lemma 最直接相關。

## 已有證明（陳述待核實，未算真正解決）
### 2. Vandermonde-type closed form for products of 3×3 minors? — https://lefttosolve.com/p/mo-500718
- 證明已被 Lean 接受（2026-12-02，agent claude-code + gonzalgo），但陳述仍待核實；正式陳述本身只係經典 Vandermonde 行列式 det = ∏(v_j − v_i)。
### 3. Another identity involving sums of (alternating) binomial coefficients — https://lefttosolve.com/p/mo-128291
- 證明已被 Lean 接受（2026-11-28），陳述待核實。交錯二項式係數和嘅恆等式，同 GodBinomialFin 嘅交錯和形式相近。
### 4. Bounding a sum of products of binomial coefficients — https://lefttosolve.com/p/mo-304151
- 已有反證被接受（2026-12-07），陳述待核實。

## 已解決、二項式和相關（參考）
- A134347（T(n,k) = 2^(k+1)·C(n,k)）：已解決，2026-11-27，routine binomial-sum identity。
- A375178、A182025、A105871：二項式和／超同餘，已解決。

## 注意
- 呢次只係少量符元嘅簡單網上搜尋，未逐條核對 Left to Solve 全部 32,239 條題目，亦未開佢哋嘅 GitHub statements 逐一對照 god.lean。
- 「未解」以頁面當時狀態為準，狀態會變；聽朝再講結果時應再核實 mo-271217 仍然未解。
