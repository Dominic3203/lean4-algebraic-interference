# mo-385398 general r 推廣分析（2026-12-12）

承接 r=1 鏈：係數和恆等式（r1-algebraic.md）、filter 引理 + case2 證完
（case2.md、digit.md）、case1 p−1 同邊限制證完（case1-pminus1.md）。
Shum 揀咗開始 general r（n=p+r，r≥2，p 質數，Bertrand 區間 p∈(n/2,n) 即 r<p）。
目標引理（tightness.md）：∀n≥9，∃質數 p∈(n/2,n)，L(n,p)≢0 (mod p)，
等價 c(n)≢0 (mod p)（兩者差 unit 因子）。

**結論先行**：r=1 機制有三部分可以推廣、一部分唔可以。
可以推廣：(i) case 分類變 2^r 個 S/L pattern，Lucas 條件乾淨；
(ii) large τ / large e 配對結構引理（已證明，§2）；
(iii) filter 模數變 n=p+r，Φ(X,Y) 嘅 μ_n 平均恆等式（已證明，§4）。
唔可以照搬：r=1 case2 嘅「L pattern 被殺」——general r 所有 pattern
一般都非零（數值，§1），總和係 pattern 之間抵消後嘅餘數。
所以 general r 嘅核心困難由「證明消失」變成「證明總和非零」，
難度高一級，同 case1 求值同級。橋接 missing lemma 嘅乾淨目標陳述
喺 §7：證 c(p+r)≢0 (mod p) 對 2≤r≤p−2、p 夠大（數據支持、未證），
加 Bertrand 兩質數即得 missing lemma（大 n）。

---

## 1. Case 分類點爆：2^r 個 pattern，全部一般存活

係數和恆等式（所有 n）：c(n)=Σ_{τ,e}sgnτ·sgne·∏(−1)^{b_i}C(τ(i),b_i)，
b_0=0，b_{i+1}=b_i+e_i−τ(i)，τ,e 係 {0,…,n−1} 排列。
n=p+r 時 τ 值 ≥p 有 r 個：p,…,p+r−1。Lucas：
C(p+t,b)≢0 (mod p) ⟺ b∈[0,t]（S 型）或 b∈[p,p+t]（L 型），t=0..r−1。
r=1 時 t=0，b∈{0}（case1）或 {p}（case2），中間值 case3 被 Lucas 殺。
General r：每個 large τ 值獨立分 S/L，共 2^r 個 pattern
（pattern 按值 t 排序，唔係按位置）；中間 b 值嘅項逐項被 Lucas 殺，
同 case3 一樣已證明。注意 S/L 條件係 b 嘅**範圍** [0,t]/[p,p+t]，
唔再係單點——呢點令 Fourier filter 唔再乾淨（§4）。

Pattern 貢獻 mod p（DP：mo-385398-general-r-dp.c，mask DP mod p，
總和全部吻合已知 c(n) mod p）：

- (p,r)=(5,2)：SS=1, LS=0, SL=2, LL=2，總和 0=c(7) mod5 ✓
- (7,2)：SS=5, LS=4, SL=6, LL=2，總和 3=c(9) mod7 ✓
- (11,2)：SS=9, LS=1, SL=8, LL=5，總和 1=c(13) mod11 ✓
- (5,3)：SSS=0, 其餘 7 個 pattern 全部非零（1,2,4…），總和 0=c(8) mod5 ✓
- (7,3)：SSS=4, LSS=1, SLS=4, LLS=3, SSL=4, LSL=3, SLL=0, LLL=6，
  總和 4=c(10) mod7 ✓
- (11,3)：SSS=4, LSS=7, SLS=4, LLS=7, SSL=4, LSL=7, SLL=0, LLL=3，
  總和 3=c(14) mod11 ✓
- (7,4)：16 個 pattern 12 個非零，總和 1=c(11) mod7 ✓
- (7,5)：32 個 pattern 26 個非零，總和 3=c(12) mod7 ✓
- (5,4)：16 個 pattern **全部 0**，總和 0=c(9) mod5 ✓（r=p−1，見 §6）

**數值結論**：L pattern 唔會被殺，LL、LLL 都貢獻非零。
r=1 case2 消失係 r=1 特有現象（單一 L、無 S 陪襯）。
總和非零與否係 pattern 抵消結果：(5,2) 係 1+0+2+2≡0，
(7,2) 係 5+4+6+2≡3。任何證明要控制成個和，唔可以逐 pattern 殺。

附帶觀察（數值，未解釋）：(11,3) pattern 值大量重複
（SSS=SLS=SSL=4，LSS=LLS=LSL=7）；(7,3) SSS=SLS=SSL=4。
Pattern 貢獻可能只依賴某個粗統計量，值得之後查，但唔好 overfit 細數據。

## 2. 已證明：large τ / large e 配對結構引理

設一項 mod p 存活（所有 C(τ(i),b_i)≢0）。記 I=large τ 位置（|I|=r），
J=large e 位置（|J|=r），S/L⊂I 為 S 型/L 型位置。

**引理**：J = S ∪ (L−1)，且 S∩(L−1)=∅。
即每個 large e 恰好配一個 large τ：S 型同位置配，L 型配前一位置。

證明：
- i∈S（τ(i)=p+t，b_i≤t）：e_i=b_{i+1}−b_i+p+t≥p（b_{i+1}≥0：
  i+1<n 時由因子非零，i=n−1 時 b_n=0），故 i∈J；
  且 b_{i+1}=b_i+(e_i−p)−t≤r−1（e_i−p≤r−1）。
- i∈L（b_i≥p）：b_i=b_{i-1}+e_{i-1}−τ(i-1)≤e_{i-1}
  （b_{i-1}≤τ(i-1)），故 e_{i-1}≥p，i≥1，i−1∈J；
  且 slack τ(i−1)−b_{i-1}=e_{i-1}−b_i=(e_{i-1}−p)−(b_i−p)∈[0,r−1]。
- i∈S∩(L−1) 即 i∈S、i+1∈L：b_{i+1}≤r−1<p，同 L 型 b_{i+1}≥p 矛盾。
- S∪(L−1)⊆J、不交、|S|+|L|=r=|J|，故相等。∎

推論：
- S 位置之後高度 b_{i+1}≤r−1（細高度）；S 位置之前 b_i≤t≤r−1。
- L 位置 i：e_i large ⟺ i+1∈L（L 鏈內部 e large，鏈尾 e small）；
  L 之前一格 slack τ−b≤r−1（b 貼近 τ）。
- Small τ 位置 i∉L−1 ⟹ e_i small。
- r=1 時退化做已知結構：case1（S）e_{i*}=p、b 前後 0；
  case2（L）e_{i*−1}=p、a_{i*−1}=τ−b=0（case2.md 引理 A）。

呢條引理對所有 r<p 成立，唔使 r≤p/2 之類條件。

## 3. Segment 分解

喺 S 位置之後切（高度 ≤r−1）：每段由細高度出發、細高度結束，
段內含若干 L 位置（連佢哋前一格 large e）同段尾一個 S 位置
（最後一段可能無 S 尾，高度返 0）。段和係廣義段和
Φ_{h,h'}(X,Y)（起高 h、終高 h'，X=段內 τ 值集，Y=段內 e 值集，
sumY−sumX=h'−h，h,h'<r），X,Y 含 large 值（L 值 + 尾 S 值，
large τ 數 = large e 數，配對引理保證）。
全 S pattern 時每段恰含一個 large τ、一個 large e（段尾同位置），
段內其餘 τ,e 全 small，段和 = Σ_{X,Y small} Φ_{h→b}(X,Y)·(−1)^bC(t,b)
（b≤t 段尾高度，h'=b+t'−t）。
r=1 case1 係 h=h'=b=0 嘅特例 Φ(X,Y)Φ(X',Y')。

段和消失條件（§5）係控制成個和嘅關鍵：p−1,…,p+r−1 呢 r+1 個
「大值」分佈喺各段 X/Y 兩邊，消失條件限制邊啲分佈可以非零。
r=1 時 p−1 同邊限制令 case1 和縮窄；general r 預期類似縮窄，
但唔會縮到單一配置（§1 pattern 數據顯示貢獻來源分散）。

## 4. Filter 模數點變：μ_n，n=p+r

r=1 用 μ_{p+1}，因為 b∈[0,p]、模數 = n。General r：
(−1)^bC(t,b) 嘅 Fourier 展開要模數 N>n−1 先無 aliasing，
自然選擇 N=n=p+r，ω 原始 n 次單位根：
(−1)^bC(t,b)=(1/n)Σ_k ω^{kb}(1−ω^{−k})^t（b,t∈[0,n−1]）。
Σ_τ、Σ_e 塌縮做 Vandermonde 嘅推導同 r1-algebraic.md §3 逐字相同，
得 exact 恆等式 c(n)=n^{−n}Σ_{k∈(Z/n)^n}∏_{i<j}(ω^{K_j}−ω^{K_i})
∏_{i<j}(z_j−z_i)。但呢個只係改寫：無 case 限制時
surviving monomial 圖案唯一（全零指數）但係數就係成個問題（CT 形）。
r=1 嘅威力嚟自 case 限制 [b_{i*}=p] 係單點同餘 filter；
general r 嘅 S/L 條件係範圍 [0,t]/[p,p+t]，filter 變 Dirichlet 核，
唔再有 m-和 exact 塌縮。**呢個係 filter 路線嘅主要障礙。**

不過 Φ 層面嘅 μ_n 平均乾淨推廣（已證明）：

**引理（μ_n 平均）**：X,Y⊂{0,…,n−1}，|X|=|Y|=m，sumX=sumY，
n=p+r，r<p。Φ(X,Y)=CT_u det[α_j^a]_{a∈X}·det[u_j^{−s}]_{s∈Y}
（digit.md §1 CT 形，u_{−1}=0，u_{m−1}=1，α_j=u_j−u_{j−1}），則
Σ_{u∈μ_n^{m−1}}det[α^a]det[u^{−s}] = n^{m−1}Φ(X,Y)（char p，p∤n）。
證明：單項式指數 e_j≥−(n−1)（Dβ 行 j 貢獻 −s≥−(n−1)，
Dα 對 u_j 指數貢獻 ≥0）；總次數 D=s_last−deficit≤n−1
（s_last 為 Dβ 最後一行 s，deficit≥0 嚟自 α_{m−1}=1−u_{m−2} 行）。
Alias 圖案 e_j∈nZ、e_j≥−(n−1) ⟹ e_j≥0，總和 ≤n−1 迫使全零。∎
（r=1 時 n=p+1，退化做 digit.md 引理 M；n≡r mod p 係 unit，
因子 n^{m−1} 要記，r=1 時 n≡1 隱形。）

Frobenius 替換（μ_n 上 u^p=u^{−r}）：
- a=p+t∈X：α_j^{p+t}=(u_j^{−r}−u_{j−1}^{−r})α_j^t（j≥1），
  j=0 時 u_0^{t−r}。次數跌 n。
- a=p−1∈X：α_j^{p−1}=−(u_j^{r−1}+…+u_{j−1}^{r−1})/(u_ju_{j−1})^r
  （1≤j≤m−2），j=0 時 u_0^{−r−1}，j=m−1 時 −(u_{m−2}^{−1}+…+u_{m−2}^{−r})。
  次數跌 n（p−1→−(r+1)）。α_j=0 邊界由 Dβ 行碰撞救（digit.md 論證照用）。
- s=p+t∈Y：u_j^{−p−t}=u_j^{r−t}，次數升 n。
- s=p−1∈Y：u_j^{−(p−1)}=u_j^{r+1}，次數升 n。

**Alias 障礙**：替換後指數下界 e_j≥−(p−2)−2r=−(n−1)−(r−1)
（Dβ 行 j 最低 −(p−2)；兩個替換列分別俾行 j、j+1 揀中，
各貢獻 u_j^{−r}）。r=1 時下界啱啱 =−(n−1)，無 alias——
r=1 乾淨嘅原因。r≥2 時 e_j=−n 嘅 alias 圖案可能出現，
平均唔再等於 CT，alias 係數要另外分析（預期等於更細嘅 Φ 型量，
即遞歸結構，未建立）。

## 5. p−1 歸屬引理嘅推廣形式

已證明嘅推廣（Φ p−1 引理嘅 general 版）：

**引理**：X,Y⊂{0,…,n−1}，|X|=|Y|，sumX=sumY。若 X 恰含一個
≥p−1 嘅值、且 Y⊂{0,…,p−2}，則 Φ(X,Y)≡0 (mod p)。
證明：替換嗰個 a0≥p−1 列（次數跌 n，D≤p−2 故 D'≤−r−2<0）；
單一替換列俾指數下界 e_j≥−(n−1)（j=0 時 −r−1−(p−2)=−(n−1) 啱啱到界），
無 alias，μ_n 平均 =0。∎
（case1-pminus1.md 引理係 X,Y⊂{0..p−1}、a0=p−1 嘅特例。）

更一般嘅 Φ 消失條件係 signature 依賴，簡單形式全部被數據推翻。
Signature：值 v=p−1,…,n−1 各自狀態 0=neither、1=X only、2=Y only、
3=both。DP 統計（--phi 模式，(p,r)=(5,2),(7,2),(7,3) 全部
sumX=sumY pairs）顯示好多 signature 類全零、好多類大多非零，但：
- 「#{a∈X:a≥p−1}>#{s∈Y:s≥p−1} ⟹ Φ=0」**假**：
  sig112（p−1,p∈X only，p+1∈Y only）非零（p=7：49/76，p=5：8/10）。
- p−1 唔同邊唔再致命：sig120（p−1∈X only，p∈Y only）非零 87/107。
  大值可以「補償」p−1 錯邊。
- digit 3（both）vs 0（neither）有分別：sig233 非零、sig200 全零
  （balance 相同），即條件唔只係 X/Y 差，仲睇絕對分佈。
- X/Y 不對稱：sig200（p−1∈Y only）全零，sig020（p∈Y only）非零；
  sig010（p∈X only）全零。p−1 喺 Y 邊同 p 喺 Y 邊待遇唔同。

猜想（數據支持，未證）：Φ(X,Y)=0 若 #{a∈X:a≥p−1}≥1 且 maxY≤p−2
（引理只證恰一個；≥2 個時 alias 障礙，數據 sig110 等全零）。
完整 signature 分類未有，係開放問題；段和 Φ_{h,h'} 版本更未建立。

「唔可以同時非零」嘅 general 形式：段分解入面 p−1,…,p+r−1
分佈各段，消失條件限制分佈，但唔再係單一 digit 歸屬互斥——
係 r+1 個大值嘅分佈約束，組合數隨 r 爆炸。呢個係 general r
比 r=1 難嘅本質。

## 6. 數據表 c(p+r) mod p 同子族

已知值（DP + tightness.md L 表換算，L 非零 ⟺ c 非零）：

| p\r | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|
| 3 | 1 | 0 | | | | |
| 5 | 1 | 0 | 0 | 0 | | |
| 7 | 0 | 3 | 4 | 1 | 3 | 0 |
| 11 | 1 | 1 | 3 | ≠0 | | |
| 13 | 3 | 10 | 12 | | | |

觀察（標明狀態）：
- r=p−1 全零：(3,2),(5,4),(7,6) 皆 0。**猜想** c(2p−1)≡0 (mod p)。
  (5,4) 更強：16 個 pattern 逐個全零。機制未明（對稱性？n=2p−1 時
  值集 {0,…,2p−2} 對 v↦2p−2−v 對稱）。p=11,r=10 驗證唔到
  （n=21 mask DP 不可行），唔好當事實用。
- r=1 零點：只有 p=7 已知；c(p+1) mod p 求值未明（case1）。
- 2≤r≤p−2：p=7 全部非零；p=11 r=2,3,4 非零；p=13 r=2,3 非零；
  但 p=5 r=2,3 係零（細 p 例外）。
- 固定 r：r=2 值 0,3,1,10（p=5,7,11,13）；r=3 值 0,4,3,12。
  Cluster expansion（c(p+r) mod p 係咪 p 嘅多項式/常數項形式）
  數據未排除未支持；固定 r 段和含 Φ(A,B)（A,B⊂{0..p−1}）型量，
  即包含 case1 求值困難，唔係捷徑。

最易攻子族評估：
- 固定 r=2：pattern 得 4 個，段高度 ≤1，結構最簡單；
  但求值仍含 Φ 段和未知量，p=5 零點要解釋。
- r=p−1：猜想全零，證明可能嚟自對稱性，係消失型問題（較易）；
  但對 missing lemma 無直接幫助（要非零），只幫分類例外。
- 中段 r≈p/2：無數據（DP 不可行：p=11,r=5 即 n=16 mask DP 爆炸），
  結構最複雜，唔好由呢度入手。

## 7. 橋接 missing lemma 嘅路線

Missing lemma 要：每個 n≥9 有 Bertrand 質數 p∈(n/2,n) 使 c(n)≢0 mod p。
注意唔需要每個 p 非零（r=1,p=7 同 r=p−1 都係反例），
需要每個 n 至少一個 p。乾淨目標陳述：

**目標定理（猜想，數據支持）**：p 夠大、2≤r≤p−2 ⟹ c(p+r)≢0 (mod p)。

橋接：n 大時 Bertrand 區間 (n/2,n) 至少有兩個質數
（Nagura：x≥25 時 x 與 6x/5 之間有質數；x=n/2 得 p∈(n/2,3n/5)，
x=5n/6 得 q∈(5n/6,n)，兩者不同；甚至 r=n−q<n/6<p/5）。
例外 r 值只有 r=1（p=n−1）同 r=p−1（p=(n+1)/2）各最多一個 p，
兩質數至少一個避開例外、落入 2≤r≤p−2（r≤p−2 自動因 q>5n/6
時 r<n/6；用 p∈(n/2,3n/5) 時 r>2n/5，要檢查 r≤p−2 即 n≤2p−2，
p>n/2 時 n<2p，r=p−1 只可能 p=(n+1)/2，排除即可）。
細 n 有限檢查（n=9..16 已有緊緻質數，tightness.md）。
即目標定理 + 已知質數間隙結果 ⟹ missing lemma。
固定 r 子族唔夠：prime gaps 無界，r 要均勻去到 ~n^0.525
（已知間隙）甚至 r<p/5（Nagura 路線），固定 r 只係實驗室。

替代橋接（評估過，唔通）：乘積/範數論證（|c(n)|~e^{0.3n²} 太大，
大小論證失敗，tightness.md §5）；r↔p−r 對稱（數據只部分吻合，
已排除）；固定 r 常數規律（已排除）。

## 8. 最大障礙同下一步

障礙按嚴重程度：
1. **非零證明無機制**：r=1 成功嘅係消失證明（case2）+ 限制（case1 同邊）；
   general r 要證總和非零，pattern 全部存活、互相抵消，
   未有「唯一存活配置」或求值公式。case1 求值（r=1）本身未明，
   係同一困難嘅最細版本。
2. **Alias 障礙**：μ_n Frobenius 替換指數下界差 r−1，
   Φ 消失引理推廣卡喺 alias 係數分析。
3. **範圍 filter**：S/L 條件係範圍唔係單點，Fourier m-和塌縮失效。
4. **數據空白**：中段 r（r≈p/2）無任何數值，猜想外推風險。

下一步建議（按性價比）：
1. 證 Φ 消失猜想 #{a≥p−1}≥1、maxY≤p−2 ⟹ Φ=0（alias 係數分析），
   同段和 Φ_{h,h'} 版本——段分解約束嘅基礎。
2. r=2 完整分析：4 pattern、段高度 ≤1，將 c(p+2) mod p 表達做
   Φ 型段和，睇 p=5 零點機制同大 p 非零點樣出現。
3. r=p−1 全零猜想嘅對稱性證明（消失型，較易，幫分類例外）。
4. Pattern 貢獻重複值現象（§1）查粗統計量依賴——可能揭示
   pattern 和嘅塌縮結構。

腳本：mo-385398-general-r-dp.c（pattern 分解 + Φ signature 統計；
gcc -O2 -o grdp mo-385398-general-r-dp.c && ./grdp 7 3；
./grdp 7 2 --phi）。重現總和驗證：./grdp 11 3 總和 3=c(14) mod11。
