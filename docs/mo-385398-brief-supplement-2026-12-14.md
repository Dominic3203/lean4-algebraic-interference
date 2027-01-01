# mo-385398 Agent Brief 補充（2026-12-14，Shum 轉述）

外部整理：問題與孫智偉連續差猜想 MO 303632 相關，
Combinatorial Nullstellensatz / Alon–Tarsi 類非零係數問題。
R1 化簡 D n≠0 → integerSum n≠0；n≤6 Lean、n≤18 暴力非零（據 brief）；
H1 偶 n≥6、H2 奇 n≥7。
死胡同：固定單一模數（p^p∣n ⟹ p∣c(n)；n≥3 時 2∣c(n)）、
閉式乘積公式（c(12),c(13) 大不規則質因數）。
方向：A Fedor Petrov 雙 Vandermonde 係數公式轉 Schur／微分算子；
B v_2(c(n)) 精確規律／對合剩奇數個 2^{k(n)} 貢獻；
C Python+CRT 算 n≥19、v_2/v_3 數列、OEIS。

## 同我哋現況對照（唔好重做）

- 我哋 mod p 路線唔係固定模數，係隨 n 揀 Bertrand 質數 p∈(n/2,n)，
  證 L(n,p)≢0；固定模數死胡同唔適用。
- Petrov 係數公式我哋已用：coefficient-sum identity、Φ、segment
  allocation、general reflection 都係呢條線。
- v_p 緊性路線已行：p>√(n−1) 時 v_p(c(n))=0 ⟺ L(n,p)≢0；
  v_2 精確規律未做，係候選但未授權。
- 暴力已停（2026-12-12 Shum 決定）：更多數值唔係證明；
  exact c(n) 已有 n=2..13，L(n,p) 表 n=9..16。
- brief 稱 n≤18 暴力非零，我哋未獨立驗證，唔當已證事實引用。

Shum 決定 2026-12-14：繼續休息，唔開工。

## 乘積公式 vs 上帝二項式恆等式（隊員澄清，2026-12-14）

專家排除嘅係 c(n) 本身嘅閉式乘積（只係 n 嘅函數），
俾 c(12),c(13) 大不規則質因數打死。
上帝二項式恆等式 Σ_S (-1)^{n-|S|}C(Σ_{i∈S}x_i,n)=∏x_i
係 x_1..x_n 多項式恆等式，方向相反（乘積寫做交錯和），
已 Lean 證，唔喺排除範圍；反而係抵消機制底層工具。
