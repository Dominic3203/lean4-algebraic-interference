# mo-385398 case2 digit/carry 攻擊：p−1 位置引理（已證明）

日期：2026-12-12。承接 `mo-385398-case2.md` §5：要證每個 complementary pair
p | F(A,B)·S(A′,C)，其中 n=p+1，i* 固定，A=τ({0..i*−1})⊂{0..p−1}，
B=e({0..i*−1})∋p，sumB−sumA=p，B′=B∖{p}（sumB′=sumA），
A′={0..p−1}∖A，C={0..p}∖B（故 C⊂{0..p−1}，B′∪C={0..p−1}，sumC=sumA′），
F(A,B)=Ψ(A,B′)，S(A′,C)=Σ_{f∈C}(−1)^{pos_C(f)}G_f(A′,C∖{f})。

**結論（已證明，見下）**：打架嘅 digit 係最高 digit p−1 本身，唔係某個
digit 上下界：

- F(A,B) ≢ 0 (mod p) ⟹ p−1 ∉ A 且 p−1 ∉ B′（已證明）；
- S(A′,C) ≢ 0 (mod p) ⟹ p−1 ∉ A′（已證明；數值上亦有 p−1 ∉ C）。

因為 p−1 恰好屬於 A,A′ 之一、亦恰好屬於 B′,C 之一，兩邊唔可以同時非零，
即 **p | F(A,B)·S(A′,C) 對每個 complementary pair 成立**。配合 case2 筆記
§3–4 filter 引理同 case3 Lucas，case2_{i*} ≡ 0 (mod p) 對每個 i* 成立，
r=1 只剩 case1 求值（§7 下面接唔上求值，只接到分解同 digit 限制）。

機制唔係逐項 Lucas/Kummer（F、S 係和唔係積，逐項二項式 C(τ,b)，τ,b<p
無進位，見 §1），而係 (p+1) 次單位根 filter + Frobenius：
α^{p−1} 喺 μ_{p+1} 上等於 −1/(u_j u_{j−1})（次數由 p−1 跌到 −2，
啱啱差 p+1），u^{−(p−1)}=u²（次數升 p+1），再用指數界殺 alias 項。
呢個正係 digit/carry 互補嘅解析形式：指數跨過 p+1 邊界嗰項先有貢獻。

---

## 1. F、S 拆成咩形（唔係積，係 walk 和）

F(A,B)=Ψ(A,B′)：
Ψ(A,B′)=Σ_{t∈A}(−1)^{#{a∈A:a>t}+t}Φ(A∖{t},B′)，其中段和
Φ(X,Y)=Σ_{τ,e}sgnτ·sgne·∏_{i}(−1)^{b_i}C(τ(i),b_i)，
b_0=0，b_{i+1}=b_i+e_i−τ(i)（τ,e 分別係 X,Y 嘅排列）。
逐項因子 C(τ(i),b_i)，τ(i),b_i<p，Lucas 無進位、Kummer v_p=0；
因子 p 唔嚟自任何單項（case2 筆記 §6 已驗 p=5），嚟自總和抵消。
所以唔可以將 F、S 寫做二項式積再逐因子數進位；要先寫做係數提取
（determinant inner product），先至有 digit 結構。

**係數提取形（已證明）**。記 m=|A|，u_{−1}=0，u_{m−2}=1，
α_j=u_j−u_{j−1}（j=0..m−2），變量 u_0..u_{m−3}：

Ψ(A,B′) = CT_u det[α_j^a; (−1)^a]_{a∈A} · det[u_j^{−s}; 1]_{s∈B′}
（Dα 行 j=0..m−2 加 extra 行 (−1)^a；Dβ 行 j=0..m−3 加 last 行 1）。

推導：(−1)^b C(τ,b)=[x^b](1−x)^τ，故
Φ(X,Y)=CT_x Σ_{τ,e}sgnτ sgne ∏(1−x_i)^{τ(i)}x_i^{−b_i}，
b_i=Σ_{j<i}(e_j−τ(j))，∏x_i^{−b_i}=∏_j y_j^{τ(j)−e_j}，
y_j=∏_{i>j}x_i。對 τ,e 求和得 determinant 積
det[(1−x_j)^a y_j^a]·det[y_j^{−s}]。換變量 x_j=y_{j−1}/y_j
（y_{−1}=∏x_i，y_{末}=1），residue form ∏dx_j/x_j=∏dy_j/y_j，
(1−x_j)y_j=y_j−y_{j−1}。對 y_{−1} 提取係數（只有第一行
(y_0−y_{−1})^a 含 y_{−1}，係數 y_0^a）得
Φ(X,Y)=CT det[α_j^a]_{j}·det[u_j^{−s}]_{j}（|X|=|Y|）。
再對 Ψ 展開式 Σ_t sign_t Φ(A∖{t},B′) 用 extra 行展開合併：
sign_t=(−1)^{#{a>t}+t} 同 extra 行 cofactor 符號
(−1)^{m−1+pos(t)+t} 相等（指數差 2pos(t)），得上式。∎

同理（G_f 起始高度 f，∏x_i^{−h_i}=y_{−1}^{−f}∏y_j^{τ(j)−e_j}，
再對 f 求和合併做 determinant 第一行展開）：記 X=A′，m=|X|，
y_{m−1}=1，α_j=y_j−y_{j−1}（j=0..m−1），變量 y_{−1}..y_{m−2}：

S(X,C) = CT_y det[α_j^x]_{j=0..m−1,x∈X} · det[y_j^{−s}]_{j=−1..m−1,s∈C}。

注意 S 形無 extra/last 行邊界，呢個係 S 引理比 F 引理強嘅原因（§4）。

另外定義邊界量（§5 用）：
Ψ_{p−1}(A,Y) := CT_u det[α_j^a; (−1)^a]_{a∈A} · det[u_j^{−y}]_{j=0..m−3,y∈Y}，
|Y|=m−2，sumA−sumY=p−1（無 last 行）。

## 2. μ_{p+1} 平均引理（alias 控制）

μ=μ_{p+1}⊂F_{p²}^×。對 Laurent 多項式 F(u)（變量 u_0..u_{ν−1}），
Σ_{u∈μ^ν}F(u)=(p+1)^ν Σ_{e_j∈(p+1)Z}[u^e]F。
以下用 unnormalized sum mod p（p+1≡1）：

**引理 M**：若 F 每個單項式指數 e_j≥−p 且總次數 D=Σe_j≤p−1，
則 Σ_{u∈μ^ν}F(u)≡[u^0]F (mod p)（alias 圖案 e_j∈{0,p+1}，
總和≤p−1 迫使全零）。若總次數 D<0 且 e_j≥−p，則 sum=0。

Ψ 形：Dα 係多項式，Dβ 指數≥−(p−1)；展開 extra 行 a_extra、
last 行 s_last，α_{m−2} 行展開虧損 r≥0，總次數
D=s_last−a_extra−r≤p−1。故 Σ_{u∈μ}DαDβ≡Ψ(A,B′) (mod p)。
S 形：指數≥−(p−1)，總次數≤s_last≤p−1（s_last∈C），
Σ_{y∈μ}≡S(X,C) (mod p)。
Ψ_{p−1} 形：指數≥−(p−2)（Y⊂{0..p−2} 時），總次數
D=p−1−a_extra−r≤p−1，sum≡Ψ_{p−1}(A,Y) (mod p)。

Frobenius 替換：u∈μ 時 u^p=u^{−1}，故
α_j^{p−1}=α_j^p/α_j=(u_j^{−1}−u_{j−1}^{−1})/(u_j−u_{j−1})
=−1/(u_j u_{j−1})=:r_j（α_j≠0 時）；
邊界 r_0=u_0^{−2}，r_{m−2}=−1/u_{m−3}，extra 行 r=1。
同埋 u_j^{−(p−1)}=u_j²（無邊界問題）。

## 3. 已證明：S 引理（p−1∈X ⟹ S≡0）

設 p−1∈X=A′。喺 S 形入面將 Dα 嘅 x=p−1 列換做 r_j 列
（r_0=−1/(y_0y_{−1})，r_j=−1/(y_jy_{j−1})，r_{m−1}=−1/y_{m−2}），
得 F′(y)。逐點 μ 上 F′=F：兩列只喺 α_j=0 嗰行唔同，
而 α_j=0 ⟹ y_j=y_{j−1} ⟹ Dβ 第 j,j−1 行相等（j=0..m−2；
α_{m−1}=0 ⟹ y_{m−2}=1，Dβ 第 m−2,m−1 行同為全 1）⟹ Dβ=0。
F′ 指數 e_j≥−p（r 列每變量指數≥−1，Dβ≥−(p−1)），總次數：
Dα′ 次數≤sumX−(p−1)−1（r 列次數 −2 或 −1，其餘列總次數
sumX−(p−1)），Dβ 次數=−(sumX−s_last)，s_last∈C⊂{0..p−1}，
總 D′≤s_last−p≤−1<0。引理 M ⟹ ΣF′=0 ⟹ S(X,C)≡0 (mod p)。∎

即 S 非零 ⟹ p−1∉A′。同理將來 S 形入面 C 列 s=p−1 換 u²
可得 p−1∈C 嗰邊嘅陳述，但乘積證明唔需要（§6 分工）；
數值上 S 非零亦迫使 p−1∉C（§8）。

## 4. 已證明：F 引理 A-only（p−1∈A，p−1∉B′ ⟹ Ψ≡0）

將 Ψ 形 Dα 嘅 a=p−1 列換做 r_j 列（§2），得 F′(u)。
逐點 μ 上 F′=F：唔同只喺 α_j=0 行；1≤j≤m−3 時 u_j=u_{j−1}
⟹ Dβ 第 j,j−1 行相等；j=m−2 時 u_{m−3}=1 ⟹ Dβ 第 m−3 行
同 last 行同為全 1；α_0=u_0≠0。兩種情況 Dβ=0。
F′ 指數 e_j≥−p，總次數：Dα′≤sumA−(p−1)（r 列 extra 行
次數 0 係最大值，其餘行 −2/−1），Dβ 次數=−(sumA−s_last)，
s_last∈B′，p−1∉B′ ⟹ s_last≤p−2，總 D′≤s_last−p+1≤−1<0。
引理 M ⟹ ΣF′=0 ⟹ Ψ(A,B′)≡0 (mod p)。∎

## 5. 已證明：F 引理 both-contain（p−1∈A∩B′ ⟹ Ψ≡0）

分兩步。記 Y=B′∖{p−1}。

**步一：Ψ(A,B′)≡Ψ_{p−1}(A,Y) (mod p)。**
將 Dβ 嘅 s=p−1 列換做 u_j² 列（last 行 1），得 F′(u)，
逐點 μ 上同 F 相等。F′ 指數 e_j≥−(p−2)，alias 圖案
e_j∈{0,p+1}；總次數≤p+1+s_last−a_extra≤2p−1，
故 alias 至多一個變量指數 p+1。展開 u² 列：
last 行項 T_last=Dα(A)·det[u_j^{−y}]_{j≤m−3,y∈Y}，
總次數≤p−1、指數≥−(p−2)，引理 M 俾出貢獻
[u^0]T_last=Ψ_{p−1}(A,Y)。
第 k 行項（k≤m−3）T_k=±u_k²·(minorβ_k)·Dα(A)，
minorβ_k 唔含 u_k；alias 貢獻係
±CT_{u≠k} minorβ_k·[u_k^{p−1}]Dα(A)。
**引理 K**：[u_k^{p−1}]det[α_j^a; (−1)^a]≡0 (mod p)。
證明：只有 α_k,α_{k+1} 兩行含 u_k（c=u_{k−1}，d=u_{k+1}，
邊界 c=0 或 d=1）。按呢兩行展開，a<a′ 配對項係數
[u^{p−1}]((u−c)^a(d−u)^{a'}−(u−c)^{a'}(d−u)^a)·minor。
而 [u^{p−1}](u−c)^a(d−u)^{a'}≡K(a,a')(d−c)^{a+a'−p+1} (mod p)，
K(a,a')=C(a',s)(−1)^{a'−s}，s=a+a'−p+1（平移不變：
係數≡−Σ_{u∈F_p}(u−c)^a(d−u)^{a'}，再用齊次性；
K 值由 c=0,d=1 讀出）。K(a,a')=K(a',a)：
C(a',s)≡(−1)^sC(a,s) (mod p)（a'=p−1+s−a，
C(p−1+s−a,s)=∏_{i<s}(p−1+s−a−i)/s!≡(−1)^sC(a,s)），
符號指數差 a'−(a−s)=p−1+2s−2a 為偶數。故配對抵消。∎
所以 alias 貢獻全零，Ψ(A,B′)≡Ψ_{p−1}(A,Y) (mod p)。

**步二：p−1∈A ⟹ Ψ_{p−1}(A,Y)≡0 (mod p)。**
將 Ψ_{p−1} 形 Dα 嘅 a=p−1 列換做 r_j 列，得 F′(u)。
指數 e_j≥−p，總次數 D′≤0（Dα′≤sumA−p+1，
det[u^{−y}] 次數=−(sumA−p+1)），引理 M：
Σ_{u∈μ}F′≡[u^0]F′ (mod p)。
展開 extra 行：r 列 extra 行項係
I(A∖{p−1},Y):=CT det[α_j^x]_{j≤m−2}·det[u_j^{−y}]_{j≤m−3}，
其餘項（extra 行揀 a_extra∈A∖{p−1}）總次數≤−a_extra−1<0，
CT=0。故 [u^0]F′=I(A∖{p−1},Y)=Ψ(A∖{p−1},Y)
（最後等式：I 嘅 walk 展開同 Ψ(A∖{p−1},Y) 逐項相等，
最後位置 τ=t 嗰項符號 (−1)^{#{x>t}+t} 吻合，見 §1 推導方式）。
另一方面 Σ(F−F′) 只有邊界層 u_{m−3}=1 有貢獻：
diff 列 α_j^{p−1}−r_j 只喺 α_j=0 行非零；1≤j≤m−3 時
u_j=u_{j−1} ⟹ det[u^{−y}] 行碰撞為零；α_{m−2}=0
（u_{m−3}=1）時 diff 列只有第 m−2 行 =1，
展開得 −det[α_j^a]_{j≤m−3,extra}·det[u_j^{−y}]_{j≤m−3}
（u_{m−3}=1 時最後一行全 1），對 u_0..u_{m−4}∈μ 求和
正係 Ψ(A∖{p−1},Y) 嘅 μ 平均，≡Ψ(A∖{p−1},Y) (mod p)，
連符號 −。故 Ψ_{p−1}(A,Y)=ΣF≡[u^0]F′−Ψ(A∖{p−1},Y)≡0。∎

（m=2 both-contain 只有 A={0,p−1},B′={p−1}，Ψ=0 exact，
因為 m=2 時 Ψ=±2 若 sumA 奇、0 若 sumA 偶，而 sumA=p−1 偶。）

## 6. 乘積消失（已證明）

固定 complementary pair。p−1 恰屬 A,A′ 之一：
- p−1∈A′ ⟹ S(A′,C)≡0（§3）；
- p−1∈A，p−1∉B′ ⟹ F(A,B)≡0（§4）；
- p−1∈A∩B′ ⟹ F(A,B)≡0（§5）。
故 p|F(A,B)·S(A′,C) 對每個 pair 成立，v_p(F)+v_p(S)≥1。
打架 digit 就係 p−1 嘅歸屬：F 非零迫使 p−1 喺右邊（A′∩C），
S 非零迫使 p−1 喺左邊（A∩B′），互補性令兩者互斥。
配合 case2 筆記 §3–4，case2_{i*}≡0 (mod p) 全部 i* 證完。

## 7. case1 接唔接得上

接得上分解同 digit 限制，接唔上求值。
case1（b_{i*}=0）同樣強制 e_{i*}=p（否則 b_{i*+1}=e_{i*}−p<0
令下一個因子為零；i*=p 時由總和亦得 e_p=p），左右段都係
高度 0→0 段和：
case1_{i*}=Σ_{A,B} (−1)^{crossA+crossB}Φ(A,B)Φ(A′,B^c)，
A,B⊂{0..p−1}，|A|=|B|=i*，sumA=sumB，
A′,B^c 為 {0..p−1} 內補集，crossA=#{a∈A,a′∈A′:a>a'} 等。
數值驗證總和 mod p：p=3,5,7,11,13 分別 1,1,0,1,3
（=c(p+1) mod p，case2+case3 已消失；腳本
`mo-385398-digit-case1.c`）。
digit 限制：Φ(A,B)≢0 (mod p) 且 sumA=sumB ⟹
p−1∈A ⟺ p−1∈B（數值驗證 p=7,11 全部 pairs，
both/neither 各佔一半；證明應該係同一套 μ 平均 + r/u² 替換，
未寫）。即 case1 和只剩 p−1 同邊嘅 pairs，
both 同 neither 兩半貢獻相等（補集對稱 i*↔p−i*），
但總和求值（點解係 1,1,0,1,3）未有公式，係 r=1 剩低嘅嘢。
注意 case1 邊界係數同 case2 只差 w_{i*} vs w_{i*−1}，
但分解形唔同（Φ·Φ 而非 Ψ·S），p−1 引理喺 case1 只做限制、
唔做消失，符合預期（case1 總和一般非零，p=7 時為零係內部抵消）。

## 8. 數值驗證（精確整數 / mod p DP）

腳本 `mo-385398-digit.c`（C，DP mod p，F=Φ(A,B)，S 用 G 遞迴）：
p=5: 26 pairs，F 非零 4，S 非零 4，both=0，
F 非零但 p−1∈A∪B′：0；S 非零但 p−1∈A′∪C：0。
p=7: 232 pairs，13/13，both=0，違反 0/0。
p=11: 27300 pairs，1969/1969，both=0，違反 0/0。
p=13: 326280 pairs，24678/24678，both=0，違反 0/0。
即 Ψ(A,B′) 非零 ⟹ p−1∉A∪B′ 喺 p≤13 全部
(A,B′) sum 相等 pairs 成立（F pairs 恰好枚舉全部 Ψ）。

被推翻嘅中途猜想（唔好再用）：threshold
Ψ≠0 ⟹ sumA−((p−1)/2)|A|≤−1 只喺 p=5,7,11 成立，
p=13 有 2088 個違反（FmaxQ=3，例 A={4,5,6,7,8,9}）。
parity：p≡3 mod 4 時 exact parity（Ψ≠0⟹sumA≡m−1 mod 2，
S≠0⟹sumA′≡|A′| mod 2，數值驗證）本身已迫使一邊 exact 為零，
但 p≡1 mod 4 需要上面 p−1 引理；parity 引理未證明，
亦唔再需要。

## 9. 仲爭乜

1. case1 求值：Σ_{i*}case1_{i*} mod p 公式（預期同 c(p+1) mod p
   嘅已知值 1,1,0,1,3 吻合，p=7 零點機制未明）。
2. Φ(A,B) p−1 同邊引理嘅證明（§7，數值已驗）。
3. general r（n=p+r，r>1）：p−1 位置引理預期推廣做
   digit 位置論證，但未開始；r=1 唔係終點（prime gaps 無界）。
4. Lean formalisation（point 3）：μ_{p+1} 平均 + determinant
   係數提取喺 Lean 入面點形式化未設計；walk 和形可能更易。
