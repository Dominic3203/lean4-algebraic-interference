# 將上帝二項式恆等式推廣成自守函數：路線圖

日期：2027-01-01。狀態：黃色，路線設計，未證明新定理。
歸類：萬用刀（Shum 2027-01-01 定：呢類型文件——將恆等式推廣／起橋嘅路線文件——歸納成萬用刀）。索引見 `universal-knife-index.md`。
提出者：Shum（第三種轉換器：唔係翻譯字典，唔係算子推廣，係將恆等式本身推廣成自守函數）。

## 定義格

自守函數：空間上嘅函數，喺某個群作用下不變，即係商空間上嘅函數；通常空間係複流形，群係離散群。Automorphic form 容許 factor of automorphy \(f(gx)=j_g(x)f(x)\)；automorphic function 係 \(j\equiv1\) 嗰格。模群 \(SL_2(\mathbb{Z})\) 嘅自守函數叫 modular functions。

上帝二項式恆等式：
\[
\prod_{i=1}^n x_i=\sum_{S\subseteq[n]}(-1)^{n-|S|}\binom{\sum_{i\in S}x_i}{n}.
\]

推廣問題：搵空間 \(X\)、群 \(G\) 作用、函數 \(F\) on \(X\)，使得
1. \(F(gx)=F(x)\)（\(j\equiv1\)，真自守函數，唔係 form）；
2. \(F\) 嘅構造由恆等式俾出（乘積 = 交錯二項式和，兩邊都係 \(F\) 嘅表達式）；
3. 盡量保持有限、exact、無收斂成本——優勢喺我哋呢邊，唔好推廣到蝕本。

## 路線 A：有限群自守（推薦先起）

\(X=\mathbb{C}^n\)（或 \(\mathbb{P}^{n-1}\)），\(G=S_n\times\mathbb{C}^*\)：置換變量加整體縮放。
\[
F(x)=\frac{\prod_i x_i}{\bigl(\frac1n\sum_i x_i\bigr)^n}
=\frac{\sum_S(-1)^{n-|S|}\binom{\sum_{i\in S}x_i}{n}}{\bigl(\frac1n\sum_i x_i\bigr)^n}.
\]
分子分母同為 \(n\) 次齊次對稱多項式，\(F\) 喺置換同縮放下不變，係商空間 \(\mathbb{P}^{n-1}/S_n\) 上嘅有理函數，即有限群意義下嘅自守函數。
成本：零。有限、exact、Lean 可查。恆等式俾出 \(F\) 嘅第二種表達式（交錯二項式和除以平均數 \(n\) 次方），抵消機制完整保留。
邊界：有限群，唔係離散無限群；主流分類入面呢格叫 invariant theory，唔叫 automorphic。誠實標明：結構相同，分類唔同。

## 路線 B：平移群 \(\mathbb{Z}\) 自守

\(\Phi(z)=\binom{z}{n}\)，\(\Delta^n\Phi\equiv1\)：有限差分抽走全部 \(z\) 依賴，剩低常數——平凡自守。
非平凡版：\(x_i(z)=f(z+i)\) 代入恆等式，\(F(z)=\prod_i f(z+i)\) 嘅平移行為由 \(f\) 決定；要 \(F(z+1)=F(z)\) 需要 \(f\) 滿足函數方程，成本轉嫁俾 \(f\)。
邊界：平凡格冇資訊；非平凡格成本唔喺恆等式度，喺 \(f\) 度。

## 路線 C：模群自守（合成路線）

\(x_i\) 代入 weight 零嘅模函數（例如 Eisenstein series 比值 \(E_{2k}/\Delta^{k/6}\) 類構造），乘積自動係模函數，恆等式俾出交錯二項式和表達式。
成本：繼承 Eisenstein 嘅收斂同例外格成本，優勢蝕晒。只適合作橋，唔適合作主線。

## 路線 D：Poincaré 級數（軌道和）

\(F(\tau)=\sum_{\gamma\in\Gamma\backslash SL_2(\mathbb{Z})}\prod_i x_i(\gamma\tau)\) 類構造，靠軌道平均製造不變性。
成本：無限和、收斂條件、解析延拓——正正係我哋唔追嗰邊嘅成本。除非有有限截斷 exact 版本，否則唔起。
知己知彼（Shum 2027-01-01 要求講清）：有限群嗰陣，任意 \(H\) 平均 \(\sum_{\gamma\in\Gamma}H(\gamma z)\) 即得自守函數；無限離散群要加收斂因子，Poincaré 級數 \(\theta_k(z)=\sum_{\gamma}(cz+d)^{-2k}H(\gamma z)\)，\(n=0\) 格係 Eisenstein series，\(n\ge1\) 格係 cusp form。佢嘅強項：由任意種子函數製造不變性，仲生成成個 cusp form 空間。弱項：weight 要夠大先絕對收斂，成套解析成本。我哋路線 A 本質係有限群平均嗰格嘅親戚——有限、exact、唔使收斂因子。

## 結論同下一步

先起路線 A：有限群自守函數，恆等式俾雙表達式，成本零，邊界誠實（invariant theory 格）。
之後先問：可唔可以將 \(G\) 由有限群推到離散無限群，同時保持有限 exact？呢格係真正嘅研究問題，kill criteria：若推廣必須引入無限和或收斂條件，先停低匯報，唔好蝕優勢。
