# Harmonic score variational test — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。Moment functional 由 Liu 公式校準，唔係新 bound。

Script：`harmonic-variational-2027-01-01.py`  
Raw results：`harmonic-variational-results-2027-01-01.json`

## 設定

Score \(f_*(x)=2^{-C(a/2)}|1+e^{ix}|^{a/2}\)，\(a=0.3229\)，mean one。Moment functional

\[
A(f,\gamma)=\log_2\mathbb E_x\bigl[|1+e^{ix}|^2(f(x)^2/Z)^{-\gamma}\bigr],\quad Z=\mathbb E_x[f(x)^2],
\]
\[
T_{\min}=\eta-\frac{\eta-A}{\gamma},\quad \gamma=2/a-1=5.193868.
\]

校準：\(A(f_*,\gamma)=0.310938256093\)，同 \(2C(a)/a\) exact 吻合（mpmath 積分；grid 積分誤差約 \(9\times10^{-7}\)，梯度用 mpmath 驗證頭三個 modes）。

擾動 \(f_\varepsilon=f_*(1+\varepsilon\cos mx)\)，renormalise mean one，量度 \(dT_{\min}/d\varepsilon\) 同 detection proxy \(v=\mathbb E[(f-1)^2]\) 嘅 \(dv/d\varepsilon\)。

## 結果

| Mode | \(dT_{\min}/d\varepsilon\) | \(dv/d\varepsilon\) |
|---|---:|---:|
| \(\cos x\) | \(+3.2\times10^{-6}\) | \(+0.131\) |
| \(\cos2x\) | \(-1.5\times10^{-6}\) | \(-0.043\) |
| \(\cos3x\) | \(+0.9\times10^{-6}\) | \(+0.022\) |
| \(\cos4x\)–\(\cos8x\) | \(\lesssim10^{-6}\)，交替符號 | 交替符號，遞減 |

有限擾動：\(\varepsilon=\pm0.01\) 令 \(T_{\min}\) 升約 \(8\times10^{-4}\)（兩邊都升）；\(\varepsilon=\pm0.1\) 升約 \(0.08\)。二階曲率約 \(16\) 每 \(\varepsilon^2\)。

## 點讀

1. **\(f_*\) 係嚴格局部最優。** 一階梯度約 \(10^{-6}\) 量級（近乎 stationary，Euler–Lagrange 條件近乎滿足），二階曲率大而正。最優擾動幅度約 \(10^{-7}\)，增益約 \(10^{-13}\)，冇實質空間。
2. **Detection 成本唔係綁住嗰樣。** \(dv/d\varepsilon\) 比 \(dT/d\varepsilon\) 大四個量級；就算唔理 \(v\)，moment 本身已經冇下降方向。
3. \(\gamma\) 重新優化同 \(a\) 方向之前已查：局部最優。成個 score family 鄰域封頂。

## 判定

Cell A 局部 variational 封頂。同 Cell B 一樣，鄰域調校冇空間。剩低嘅 harmonic 路線只有全局性嘅：

- 同 \(f_*\) 完全唔同形狀嘅 score（唔係擾動，係新 family），要同時滿足 detection；
- 或者 sharper moment/variance inequality，唔用現時 \(A-\eta+\gamma\Delta<0\) 充分條件。

兩者都係新 lemma 級別，唔係 scout 級別。今晚三格（harmonic、pair、retained）加 score 鄰域全部確認貼住邊界；架構本身係交點設計，突破要嚟自架構外。
