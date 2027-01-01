# 有限差分 annihilator test — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。細 \(n\) 證據，唔係新 bound。

Script：`finite-difference-annihilator-2027-01-01.py`  
Raw results：`finite-difference-annihilator-results-2027-01-01.json`

## 設定

\(m_k=\#\{I:w(I)=t+kP\}\)，量度 \(D_r=\|\Delta^r m\|_1/\text{alias count}\)，\(r=1,\dots,4\)，\(n=20,22\)，每格三 seeds。\(D_1\) 即 TV/alias。若 \(m_k\) 近多項式／Gaussian 平滑，高階差分應額外收縮。

## 結果（median，\(n=22\)）

| Family | Alias | \(D_1\) | \(D_2\) | \(D_3\) | \(D_4\) | \(|S_{\text{alias}}|\) |
|---|---:|---:|---:|---:|---:|---:|
| powers | 1437 | 0.001 | 0.001 | 0.001 | 0.001 | 2.1 |
| random_large | 1393 | 1.668 | 3.255 | 6.177 | 12.240 | 14.5 |
| artificial | 878383 | 0.114 | 0.019 | 0.004 | 0.002 | 37057 |
| complete_rest | 1437 | 0.174 | 0.339 | 0.677 | 1.283 | 2.4 |

small_bit 喺呢個 \(P\) scale 下 alias 退化（\(n=22\) alias \(=0\)），唔入表。

## 點讀

1. **差分準確偵測平滑存在與否。** Powers \(m_k\) 恆 \(1\)，差分只剩邊界；artificial \(m_k\) 係鐘形，\(D_r\) 逐階收縮（\(0.114\to0.002\)）。Random-large \(D_r\) 每階約倍增，係粗糙嘅簽名，冇隱藏平滑。
2. **Complete+rest 只有一階平滑。** \(D_1=0.174\) 細，但 \(D_r\) 逐階倍增。高階差分冇額外收縮，即 convolution 平滑停喺 TV 層次，\(m_k\) 唔係近多項式形狀。
3. **歸一化收縮唔夠，要睇絕對量。** Artificial \(D_4=0.002\) 好細，但乘返 alias count，\(\|\Delta^4 m\|_1\approx1757\)，遠大過 \(1\)。Annihilator survivor 仍然淹沒真解。同之前 \(R\) ratio 嘅教訓一樣：比例細唔等於絕對量細。
4. Character \(|S|\) 同差分講緊同一平滑性：powers 兩者都細，random 兩者都大，artificial 差分歸一化細但 \(|S|\) 絕對量大。冇證據顯示差分讀法比 character 讀法多食到結構。

## 判定

有限差分 annihilator 作為**偵測器**成立，作為**額外抵消機制**未成立：高階差分冇喺 TV 之外提供額外收縮（complete_rest 倍增、random 倍增），而真正平滑嘅 artificial 案例絕對 survivor 仍然太大。

保留價值：\(D_r\) 增長率係平滑／粗糙二分嘅平價量度工具——倍增即粗糙，收縮即平滑。可以入方向一嘅補償曲線做座標。
