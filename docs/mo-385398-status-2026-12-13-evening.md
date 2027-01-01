# mo-385398 狀態地圖（2026-12-13 晚，23:47 HKT 更新版）

取代同日 20:48 HKT 嗰版（當時 LS+SL 剩三條 lemma 未證）。
一頁睇晒：邊啲證咗、邊啲只係數字、邊啲未明。
截至 2026-12-13 23:47 HKT：r=2 rel 對稱全完——SS 三格相等、
LL 兩端零、LS+SL rel0=rel2，總和 rel0=rel2 已證明。
地圖係綜合今日已匯報筆記，唔係獨立重新驗證。

## 今日新進展（2026-12-13 下晝至夜）

### 已證明／已化約（據今日筆記同匯報）

1. **r=2 兩個純形式都唔成立（否定結論，基於精確 DP 剩餘）**
   - 因式分解唔成立：det M 喺 p=7 係 0，但 p=11 係 4、p=13 係 9，
     p=7 相等係孤例；公共因子、行列縮放、Vandermonde 因子、對調次序
     都救唔返（交叉比不變）。耦合來源：段高度狀態 h∈{0,1} 維數係 2，
     rank 可以係 2。
   - v_p 賦值主導唔成立：p=7,11,13 四個 C_ab 全部非零 mod p，
     v_p 全部 0 打和，差距 0；細分 exact b 八格、次序八格都大多非零。
     Kummer carry 講法排除：v_p 係抵消現象，唔係逐項進位。
   - 筆記：`mo-385398-r2-2026-12-13.md`。
2. **LL 三格分工證完：rel = (0, C_LL, 0)**（r=2 專用）
   - rel0：δ=1 逐項零、δ=0 已證消失、δ=−1 化約到 Ψ₁ + Rest-XOR，
     兩條都證到（見下），rel0 埋尾完成。
   - Ψ₁ 消失：|A|=|B′|+1、sumA−sumB′=1、p−1∈B′ ⟹ Ψ₁(A,B′)≡0。
     機制唔係 extra 行線性相關（Ψ_z 本身唔消失，p=7 有 98/144 對非零），
     而係換列、μ_{p+1} 平均、引理 K analogue、R₁ 雙重和逐對抵消。
     只證 d=1，general d 嘅 Ψ^{(d)} 只有數值消失。
     筆記：`mo-385398-psi1-2026-12-13.md`。
   - Rest-XOR：p−1 恰屬 X、Y 之一 ⟹ Rest_p+Rest_{p+1}≡0。
     Rest 和唔直接等於 Ψ₁（p=7 全部 268 對只有 129 對吻合 ±Ψ₁(Y,X)）；
     證法係第二個大值處拆 prefix／suffix 段和加配對抵消，
     XOR 條件唔可放寬（both／neither 都有非零反例）。
     筆記：`mo-385398-rest-xor-2026-12-13.md`。
   - rel2：鏡像唔成立（段和 Φ 本身唔對稱，p=7 有反例），
     直接喺第二個大值位置切段，suffix 係 S_δ 形；
     S_δ 加強消失（p−1∈X 就消失，唔理 Y）直接殺。
     rel1 非零嗰格冇俾殺埋（p=7,11,13 係 2,5,5，數值）。
     筆記：`mo-385398-ll-rel2-2026-12-13.md`。
   - 邊界：r≥3 all-L 兩端消失未證（suffix 唔再係 S 形）。
3. **SS 三格相等證到**（r=2、n=p+2、p 奇質數；p=5,7,11,13 係
   (2,2,2)/(4,4,4)/(3,3,3)/(4,4,4)，p=3 三格皆 0）
   - 唔係逐項對換，亦唔係 transfer 核對易（T₁₀T₀₀≠T₀₀T₁₀，
     p=7 有 142 個 entry 唔同，嗰個猜想係假）。
   - 證法：段和核 Φ_{h,b} 四條 marker 剝走恆等式（唯一例外 Φ₁₁ 差 −S），
     六個配置化到同一個共同和 B，extra 項 −S+S 抵消，唔使求值 B。
   - 邊界：r=2 專用（高度≤1、剝一層 marker）；general all-S r≥3 未證。
   - 筆記：`mo-385398-ss-equal-2026-12-13.md`。
4. **LS+SL rel0=rel2 證完，三條 lemma 全部埋尾**
   - Reduction：mixed rel0 = B′_S + 2T_L、mixed rel2 = B′_L + 2T_L，
     extra 項係兩邊相同（唔係 SS 式 −S+S 抵消）；
     rel0=rel2 等價於 B′_S=B′_L，等價於 (H)。
     mixed 權重 (−1)^|X_C|/(−1)^|Y_B|，唔可照抄 SS cross 符號；
     mixed 配置冇 Φ₁₁，SS 差項永遠唔觸發，extra 嚟自 B 段 strip。
     筆記：`mo-385398-lssl-2026-12-13.md`。
   - Ψ₁-strip 證到：last-τ 展開，t=a 項俾出要剝嗰格，
     其餘用一般 b 版 V1′ 消失全殺，再剝 c 列用換列加 alias 矛盾。
     唔需要 Ψ₁ 消失引理，唔需要雙重和配對。
   - Q01-strip 證到：唔係 Ψ₁ 模板照搬，係 first-e 展開加
     Φ_{h,1} 一般 h strip，引理 K_A 推廣到一般 h，
     配對恆等式用 Wilson 階乘互補證；end 高度 1 展開後變成
     剩低段 end 高度 1、start 高度 s。
     筆記：`mo-385398-lssl-lemmas-2026-12-13.md`。
   - (H) 證到，經 antisymmetry／general reflection：
     H_s^(a) 入面 a 係 grading、s 係 start height，冇獨立 x,y；
     對換形對應 x=s、y=a−s，a=1 先反對稱，a 偶數對稱，
     一般形 anti-diagonal 帶 (−1)^a。
     機制係成個 diagonal allocation 嘅 ordered walk 逐項 involution
     （A、B 段互換位置兼 reverse 加 τ/e 對調，C 段 reverse 加對調；
     sizes (m_A,m_B,m_C)→(m_B,m_A,m_C)，sum over sizes 一齊先保，
     per-size pairwise 假；sign ratio 逐項 1，g-factor 三段 telescope；
     A 段 S-conjugation 係繞過唔係修好）。
     General reflection 定理代三組邊界俾 T₃=−T₁、T₄=−T₂、T₆=T₅，
     故 (H) 成立，LS+SL rel0=rel2。
     筆記：`mo-385398-antisymmetry-2026-12-13.md`。
   - **總和 rel0=rel2 收工**（SS 三格相等 + LL 兩端零 + LS+SL，
     r=2、任意奇素數 p、mod p）。只係 rel 分佈對稱，唔俾總和非零。
5. **Twist 講法已修正收回（重要，唔好再用）**
   - Δ_θ 係 even derivation，唔係 odd；無 G_+↔G_− 互換，
     舊 G_− 版公式數值驗證錯（diff entries 12/27/38，正確版 0）。
   - Gap 唔係 twisted Leibniz 修正項，入嘅位置係 shift commutator；
     naive「Δ 加 gap 分開殺」證偽（p=7、V={0,1,2} gap-only 組合 6≠0）。
   - Pairwise 係 top-coefficient 恆等式，唔係 algebra 恆等式；
     D 唔係 total derivative，operator 層面 D(...)=0 假。
   - 筆記：`mo-385398-h-lemma-2026-12-13.md`、
     `mo-385398-twist-2026-12-13.md`。

### 只係數字證據（唔好當證明）

- C_SL·C_LS ≡ 8·C_SS·C_LL (mod p)：p=7,11,13 成立，p=5 唔成立，
  r=3 minor 已失效——r=2 低維現象，唔追（anti-overfit）。
- r=3 LLL rel 分佈 (0,3,3,0)、SSS 四格均勻（p=7 係 1,1,1,1）：
  general 形猜想，未證。
- general d 嘅 Ψ^{(d)} 消失：數值上啱，只證 d=1。
- 上面各證明嘅子集核對全部係 sanity，唔係證明一部分。

### 未明（冇縮水，唔好誤讀）

- **總和非零**：c(p+2)≠0、target theorem（p 夠大、2≤r≤p−2 ⟹
  c(p+r)≢0）、Nagura 橋、tight-prime lemma（每個 n≥9 有質數
  p∈(n/2,n) 使 L(n,p)≢0）、case1 evaluation，全部仍然未證。
  rel 對稱只係分佈對稱，唔俾非零。
- **Transfer-matrix 冪非零**：段和 Φ_{h,h'} 定義到，高度維數係 r 唔係 r+1；
  Φ 依賴子集分配，字面「2×2 matrix 冪」唔成立；
  r<p/5 只保證高度細、二項式因子唔跨 p 邊界消失，唔保證求和非零
  （p=5、r=2 總和零係警告）。
- **general r≥3**：all-L 兩端消失、all-S rel 均勻都只有數值指向，未證；
  r=2 證法（高度≤1、剝一至兩層 marker）唔可以直接搬。
  General reflection 定理本身唔限 r=2，但 rel 結論係 r=2 專用。
  r=3 總 rel 唔對稱，係 r=2 特有形。

## 之前已證明（沿用朝早地圖，冇變）

- Lean 地基：Point 1 四條消失引理 + Point 2 七條主定理編譯通過
  （exit 0、無 sorry，axioms 只 [propext, Classical.choice, Quot.sound]）；
  係地基，唔係 H1/H2 本身。
- r=1 case2 證完（Fourier filter + p−1 歸屬打架）。
- case1 p−1 同邊限制（反向嗰半只有數值，case1 唔需要）。
- general r 三樣推廣：2^r pattern 分類、配對引理、filter 模數 n=p+r。
- Φ 消失：X 至少含一個 a₀≥p−1、maxY≤p−2 ⟹ Φ(X,Y)≡0 (mod p)；
  段和 Φ_{h,h'} 版本未建立。

## 次序同判準（Shum 定，唔好改）

1. r=2 rel 對稱全完，2026-12-13 夜收工；下一步等 Shum 決定，唔自動開工。
2. 唔追 8 倍猜想同 p=7 孤例；任何公式要 reproduce 已知數據先講。
3. 寫法均勻去到 r<p/5，唔只啱固定 r=2（prime gaps 無界）。
4. 使用量八成提醒照行（每 3 小時查），免費上限 12 月 17 日 11:19 HKT 重置；
   使用量近一半，唔自動開新一輪重型分析。
