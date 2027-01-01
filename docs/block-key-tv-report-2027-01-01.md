# Block records key 分佈 TV — 結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout，proxy 設定，唔係 join 本身嘅 exact records。

Script：`block-key-tv-2027-01-01.py`  
Raw results：`block-key-tv-results-2027-01-01.json`

## 設定

Proxy：central block 大小 \(m\)，records 係固定大小 \(k=m/2\) 嘅 subsets，key \(=\) subset sum \(\bmod P\)，\(P\approx2^{0.523223092\cdot3m}\)（\(n=3m\)；\(m>20\) 時 \(P\) 截到 \(2^{31}\) 以便 int64 運算，呢個截斷令大 \(m\) 嘅 key 分佈比真 regime 更接近 uniform，要留意）。Key 分佈用 128 bins 量度同 uniform 嘅 TV distance，抽樣 400,000 records，noise floor 約 \(0.0071\)。

## 結果（TV median）

| Family | \(m=12\) | \(m=18\) | \(m=24\) | \(m=36\) | \(m=48\) | \(m=60\) |
|---|---:|---:|---:|---:|---:|---:|
| random residues | 0.135 | 0.018 | 0.008 | 0.008 | 0.006 | 0.007 |
| powers of two | 0.984 | 0.992 | 0.992 | 0.052 | 0.038 | 0.025 |
| small integers | 0.992 | 0.992 | 0.992 | 0.992 | 0.992 | 0.992 |
| arithmetic progression | 0.764 | 0.611 | 0.459 | 0.233 | 0.126 | 0.111 |
| complete+random | 0.616 | 0.203 | 0.105 | 0.008 | 0.007 | 0.007 |

## 點讀

1. **Random residues 嘅 key 分佈好快 uniform。** \(m\ge24\) TV 已跌到 noise floor。Generic 輸入 block key 近填滿 \(\mathbb{Z}/P\)，唔使製造。
2. **整數區間填滿 \(\ne\) modulo \(P\) uniform。** Powers / small integers 嘅 subset sums 填滿整數區間，但區間長遠細過 \(P\)，keys 擠喺 \(\mathbb{Z}/P\) 嘅一小段，TV \(\approx0.99\)，係最唔 uniform。之前「填滿區間」平滑嘅係 \(m_k\)（alias lattice 上嘅 multiplicity），唔係 key 分佈；兩個平滑性唔同座標，唔可以混用。
3. **AP 結構 TV 隨 \(m\) 慢慢跌**（\(0.76\to0.11\)），未到 uniform。結構化輸入嘅 key 分佈有可量度嘅非 uniform 性。
4. Complete+random 混合喺 \(m\ge36\) 到 uniform（受 \(P\) 截斷影響，數字要打折）。

## 同 oriented join 嘅關係

Join 嘅 retained bound 靠 affine filter 平均，唔靠 key 分佈 uniform；所以 key TV 大唔直接傷害現有 bound。呢個 test 答嘅係：block records 本身有冇現成嘅近填滿 key 結構可以借嚟做平滑。答案：generic 輸入有（random residues），結構化輸入冇，而且整數填滿同 modulo 填滿係兩回事。

部署含義：若想用 block key 平滑，要先分清座標——\(m_k\) 平滑（alias lattice）同 key uniform（\(\mathbb{Z}/P\)）係兩個唔同嘅鞏固結構，製造方法同成本都唔同。
