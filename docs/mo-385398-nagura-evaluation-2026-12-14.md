# Nagura 橋外部評價（2026-12-14，Shum 轉述）

其他數學家評價 Nagura 橋條件引理
（`mo-385398-nagura-bridge-2026-12-14.md`）：覆蓋無死角、
奇偶互斥（路線1失敗要 n 偶、路線2失敗要 n 奇）、
n=38 係 n≥30 唯一雙失靈點、下界 n≥50 解釋完整；
認為橋將問題降維到 target theorem（2≤r≤p−2 ⟹ c(p+r)≢0 mod p），
避開 r∈{0,1,p−1} 危險區，n=p+r<2p 令 p 進制進位結構受限。
建議兩路：Lean 形式化橋（查 Mathlib Bertrand/Nagura 銜接，
Bertrand (x,2x) 唔夠緊排除 r=1、r=p−1）；主攻 target theorem
（小質數數值體檢、無進位對合）。

## 修正（唔好照單全收）

- r=p−1 對應 n=2p−1、c(2p−1)≡0 猜想，唔係 p∣c(p−1)；
  p∣c(p−1) 係 n=p−1 已證機制，評價撈埋兩者。
- 小質數數值已做：p=7,11,13 喺 2≤r≤p−2 全非零；
  p=5 有 r=2,3 零，故 P₀>5，target 唔可由 p=5 起。
- Mathlib 有 Bertrand；Nagura 是否存在未查，唔好假設。

Shum 決定 2026-12-14：先記低，繼續休息，唔開工。
用量當日約 72%，八成提醒照行。
