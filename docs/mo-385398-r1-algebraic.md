# mo-385398 r=1 代數路線（2026-12-12）

跟 Shum 方向：唔追 p=7 特案，寫對所有質數 p 都啱嘅代數表達，
五個已知值 c(p+1) mod p（p=3,5,7,11,13 → 1,1,0,1,3）做驗算。
背景：mo-385398-r1-grouping.md（S(x,d) 表、引理 A/B/C）、
mo-385398-tightness.md §2（二項式閉式）。引理編號跟 r1-grouping 筆記。

結論先行：搵到一條**已證明嘅係數和恆等式**，將 c(n) 完全代數化，
唔使再逐個 minimal σ 數 sign；mod p 之後貢獻收窄到一個 case。
但**未有閉式求值、未證非零**。Σt^k 型機制以 roots-of-unity filter
形式出現（模數 p+1，唔係 Shum 猜想嘅 p−1 指數嗰種，未證實嗰個猜想）。

## 1. 已證明：係數和恆等式（對所有 n）

定理：
  c(n) = Σ_{τ,e ∈ S_n} sgn τ · sgn e · ∏_{i=0}^{n−1} (−1)^{b_i} C(τ(i), b_i)
其中 b_0 = 0，b_{i+1} = b_i + e_i − τ(i)（即 b_i = Σ_{j<i}(e_j − τ(j))），
C(t,b) = 0 除非 0 ≤ b ≤ t。τ,e 係 {0,…,n−1} 嘅排列（序列）。

證明骨架：
1. 二項式行列式形式（tightness.md §2）：c(n) = Σ_σ sgn σ · det[C(d_i(σ),ℓ)]，
   d_i = v_i − v_{i−1}，v_i = σ(i)，v_{−1} = −1。
2. 展開行列式（ℓ 嘅指派 τ）：c(n) = Σ_τ sgn τ · Σ_σ sgn σ ∏_i C(v_i − v_{i−1}, τ(i))。
3. C(d,τ) 係 d 嘅 τ 次多項式，首項 d^τ/τ!。∏_i C(v_i−v_{i−1},τ(i)) 係
   v_0,…,v_{n−1} 嘅多項式，總次數 ≤ Στ(i) = n(n−1)/2。
   Σ_σ sgn σ ∏_i v_i^{e_i} = det[v^{e_i}]_{i,v}，非零 iff e 係 0,…,n−1 排列
   （此時值 = sgn(e)·∏_{k<n}k!）。次數 < n(n−1)/2 嘅單項式 Σe_i 太細，
   唔可能係排列，全部消失——**低次項自動抵消，唔使對合**。
   只剩首項 ∏_i (v_i−v_{i−1})^{τ(i)}/τ(i)!。
4. 展開 (v_i−v_{i−1})^{τ(i)} = Σ_{a_i} C(τ(i),a_i) v_i^{a_i} (−v_{i−1})^{τ(i)−a_i}
   （i=0 時 −v_{−1}=1，冇符號）。記 b_i = τ(i)−a_i，e_i = a_i + b_{i+1}
   （e_{n−1}=a_{n−1}）。e 係排列 ⇒ Σe_i = Στ(i) ⇒ b_0 = 0；
   且 b_{i+1} = b_i + e_i − τ(i)。∏τ(i)! = ∏_{k<n}k! 恰好約走。
   C(τ(i),a_i) = C(τ(i),b_i)，符號因子 ∏_{i≥1}(−1)^{b_i}（b_0=0）。
   整理即得公式。∎

即係 sign 唔使逐項寫做步序列函數：sgn σ 同行列式展開一齊俾
determinant 塌縮食晒，剩低係 (τ,e,b walk) 嘅係數和。
引理 A/B/C 喺呢條推導入面冇用到——佢哋刻畫 minimal σ 嗰邊；
代數嗰邊嘅約束係 b walk（b_i ≥ 0、b_i ≤ τ(i)）。

驗證（精確整數，mo-385398-r1-algebraic-dp.c，mask DP）：
n=2..9 公式畀出 3, 6, 10, −1260, −28224, −352800, 114397920,
57973449600，同已知 c(2..9) 全部吻合。

## 2. mod p 化簡（n = p+1）：只剩一個 case

τ(i) = p 恰好出現一次，設位置 i*。C(p,b) mod p 只喺 b=0 或 b=p 非零
（Lucas，同 tightness.md §2 同一機制）。分三 case：
- case 3（b_{i*} ∉ {0,p}）：每項有因子 C(p,b_{i*}) 被 p 整除 ⇒ 貢獻 ≡ 0。
  **已證明**。
- case 1（b_{i*} = 0）：a_{i*} = p，e_{i*} = p + b_{i*+1} ≤ p ⇒
  b_{i*+1} = 0、e_{i*} = p。個和喺 i* 處拆左右兩半，左右 walk 都由 0 出發、
  返 0 結束；sgn τ·sgn e = sgn τ'·sgn e'（τ',e' 刪走位置 i*，
  兩個 (−1)^{p−i*} 相消）。**結構已證明**。
- case 2（b_{i*} = p）：數值上貢獻 ≡ 0 (mod p)（見下表），但**未證明**。
  精確值 p=5 係 −2240 ≠ 0（被 5 整除），p=3,7 精確值係 0；
  所以佢消失係 mod p 現象，證明要用 p 算術，唔係組合對合——
  同 r1-grouping 嘅結論一致。

數值驗證（mo-385398-r1-algebraic-dp2.c，dense mask DP，mod p）：
p=3: 總和 1，case1=1，case2=0，case3=0
p=5: 總和 1，case1=1，case2=0，case3=0
p=7: 總和 0，case1=0，case2=0，case3=0
p=11: 總和 1，case1=1，case2=0，case3=0
p=13: 總和 3，case1=3，case2=0（case3 由 Lucas 已證為 0）
五個值 1,1,0,1,3 全部 reproduce。p=7 嘅 0 係 case1 內部抵消，
唔係特案機制——同一公式、同一 case 結構。

左半和 F(A,B)（值集合 A=τ 左集、B=e 左集，|A|=|B|、sum A=sum B）
數值檢查（p=7,11）：F 唔只依賴 |A|，大量 A≠B 非零，值散亂。
即係拆左右之後唔會即刻塌縮做 Σ_{i*} C(p,i*)·g(i*)g(p−i*) 型公式。
呢條化簡路暫時唔通（數值證據）。

## 3. Fourier / Vandermonde 改寫：Σt^k 機制以 roots-of-unity filter 出現

(−1)^b C(t,b) 嘅生成函數 Σ_b (−1)^b C(t,b) z^b = (1−z)^t。
用 (p+1) 次單位根 ω 做離散 Fourier（b ∈ [0,p] 冇 aliasing）：
(−1)^b C(t,b) = (1/(p+1)) Σ_k ω^{kb} (1−ω^{−k})^t。
代入係數和，Σ_τ、Σ_e 各自塌縮做 Vandermonde 行列式：

  c(p+1) = (p+1)^{−(p+1)} Σ_{k∈(ℤ/(p+1))^{p+1}}
             ∏_{i<j} (ω^{K_j} − ω^{K_i}) · ∏_{i<j} (z_j − z_i)
  K_i = Σ_{m>i} k_m，z_i = (1−ω^{−k_i}) ω^{−K_i}。

驗證（複數數值）：p=3 得 10 = c(4)，p=5 得 −28224 = c(6)，吻合。
呢個係**改寫，唔係求值**：(p+1)^{p+1} 項。展開做 Laurent 多項式之後，
Σ_{k_i} ω^{m_i k_i} 只喺 (p+1) | m_i 時非零——呢個就係 Σ_t t^k 型
filter 嘅 roots-of-unity 版本。注意模數係 p+1，唔係 Shum 猜想嘅
「指數撞到 p−1」；嗰個猜想喺呢個框架入面未出現、未證實。
邊啲單項式嘅指數啱啱達到 ±(p+1) 邊界、貢獻幾多，未分析——
呢個係下一步嘅具體問題，唔係已完成嘅求值。

## 4. 誠實嘅現況

已證明：
- 係數和恆等式（所有 n），低次項由 determinant 塌縮消失。
- mod p case3 = 0（Lucas）；case1 拆分結構。
- Fourier/Vandermonde 改寫式（代數恆等式，數值驗證 p=3,5）。

數值驗證：
- 公式 exact n=2..9；mod p 五個值 1,1,0,1,3 全部 reproduce。
- case2 貢獻 ≡ 0 (mod p)，p=3,5,7,11,13。
- F(A,B) 唔只依賴 |A|（p=7,11）。

未證明／卡住：
- case2 ≡ 0 (mod p) 未有證明。
- case1 個和未求值；c(p+1) mod p 未有閉式，非零未證
  （p=7 本身就係 0，r=1 子族唔可能全非零，同之前結論一致）。
- Σt^k / roots-of-unity filter 邊界項未分析；Shum 嘅 p−1 指數猜想未證實。
- 推廣去一般 r：係數和恆等式本身對所有 n 成立，n=p+r 時
  C(τ(i),b_i) mod p 嘅 Lucas 分析（τ(i) ≥ p 嘅位置有 r 個）未做。

腳本：mo-385398-r1-algebraic-dp.c（exact n≤10）、
mo-385398-r1-algebraic-dp2.c（mod p dense DP，case 分拆；
./r1dp2 13 0 約 5 秒）。重現：
gcc -O2 -o r1dp mo-385398-r1-algebraic-dp.c && ./r1dp exact 9
gcc -O2 -o r1dp2 mo-385398-r1-algebraic-dp2.c && ./r1dp2 13 1
