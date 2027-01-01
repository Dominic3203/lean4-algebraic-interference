# mo-385398 狀態地圖（2026-12-17 朝）

取代 2026-12-13 晚嗰版。一頁睇晒：證咗、只係數字、未明、已關閉。
呢張圖綜合已匯報筆記（12-14 Nagura bridge、12-17 凌晨 step-4 嘗試同
補充查證），唔係獨立重新驗證。

## 核心缺口（未變）

- **Target theorem 未證**：p 大、2≤r≤p−2 ⇒ c(p+r)≢0 (mod p)。
  即 total nonvanishing after cancellation，仍然冇機制。
- 因此 **step 4（交 PR）未執行**：冇開 PR、冇交 sorry。
  凌晨研究停喺使用量 94% 免費上限（額外 tokens 0%），
  免費額度今日 11:19 HKT 重置。

## 已證明／已化約（據筆記）

1. **Nagura bridge（條件式）**：假設 target theorem（p≥P₀）同
   Nagura 質數存在性，n≥max(50,2P₀) 有 tight prime；兩種失敗模式
   分別要 n 偶、n 奇，互相排斥。Lean 骨架
   `workspace/point1/NaguraBridge.lean` 編譯通過、無 sorry，
   公理 [propext, Quot.sound]。邊界：target 同 Nagura 都係假設；
   Mathlib v4.36.0 冇 Nagura，Bertrand 太弱。
2. **r=1**：case2≡0、case3≡0（Lucas）、case1 承載總和；
   c(p+1)≡2F_{p−1} (mod p) 已證（marker stripping），
   p=3,5,7,11 驗證 1,1,0,1，F₁₂≡8 (mod 13) 預測後驗實。
   邊界：唔係快速求值，F 仍然係 subset-pair 和；case1 求值未通。
3. **r=2 rel 對稱全完**：LL 只有中間格非零、SS 三格相等、
   LS+SL rel0=rel2，總和 rel0=rel2。邊界：只係分佈對稱，
   唔俾 total nonvanishing；r=2 專用（見下 r=3）。
4. **r=p−1 化約**：c_s（s≠0）全部相等已證，c(2p−1)≡c₀−c₁，
   猜想 ⟺ c₀=c₁；residue-only moments 原則上睇唔到 s=0，
   要 lift／mod-p² 輸入。邊界：c₀=c₁ 本身未證；
   呢個係 Nagura 例外情況，唔推進 target。
5. **Φ vanishing**：|X|=|Y|、sumX=sumY、X 含 a₀≥p−1、maxY≤p−2
   ⇒ Φ(X,Y)≡0 (mod p)。非零方向未建立。
6. **提交路線查清**：可分開交 H1／H2 兩檔，兩步合併自動關 parent；
   Point1 要 inline 唔可以 import；PR 只寫 lease 頭 8 字元。
   證明一閉合就即刻交得，唔使再查格式。

## 只係數字／猜想（未證，唔好當證明）

- v₂(c(14))=10、v₂(c(15))=13、v₂(c(16))=13；
  F_n(x)≡ε_n x^{v*(n)} (mod 4) 驗到 n=16，product recursion
  sign-checked 但未證。即使證到都只俾 v₂≥2。
- 兩條 numeric identities（held-out 檢查過）：
  A_k=((k+1)(k+2)/2+1)(D_k−B_k)；第二步 stripping
  A_{p−2}≡A_{p−3} (mod p)。證明分別卡喺 telescoping／
  alias allocation sum。

## 已關閉／被推翻（唔好再行）

- **r=3 reflection**：Rel 唔係 palindrome、alternating sum 唔消失；
  rel0=rel2 只係 p=7 巧合，p=11、13 有反例。即 r=2 對稱係
  低維巧合，唔係 general reflection 後果。
- 純因式分解 ∏(S_j+L_j)、v_p 賦值主導（r=2）。
- Determinantal kernel、chain-length Cauchy–Binet、torus
  restriction、簡單 O(p) determinant、4/7-state polynomial
  recursion、universal-V transition、complement/revswap
  involution、alias 逐項消失、β-shifted factorisation、
  det T／Manin relation。
- exact-v₂ 路線判低可行性（standalone）。

## 下一步候選（等 Shum 揀，唔自動開重型工作）

1. **休息／消化**：凌晨三條線加兩項補充已夠密，先唔開新線。
2. **攻 target 機制**：total nonvanishing after cancellation，
   或者 case1 求值／general-r 非零機制任何一條。
3. **轉「萬用刀」**：多項式同有限表嘅 Lean 形式化（綱要三項
   已完成，呢兩項係剩低嘅形式化缺口）。

筆記索引：step4-attempt、step4-readiness、r3-reflection、
rpminus1、fasteval、v2（均 2026-12-17，`workspace/research_notes/`）；
Nagura bridge（2026-12-14）。
