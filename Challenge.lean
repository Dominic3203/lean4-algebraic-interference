module

/-!
# Challenge: Odd Cycle Maximum Cut

奇圈最大割值 = n - 1（n 為奇數）。

定義對應（俾人類數學家審閱）：
- 圈頂點按次序排成 `List Bool`，`true`/`false` 即 +1 或 -1 兩邊，
  清單長度 n 即頂點數。
- 圈邊係相鄰頂點對，加最後頂點返第一頂點嗰條邊；
  邊被割即兩端 Bool 唔相等。`cycleCut l` 係被割邊數。
- 主定理：n = 2m+1 嗰陣，任何賦值割值 ≤ 2m = n - 1，
  而且 2m 可以達到（交替賦值，只喺繞圈邊挫折）。
  三角形 n = 3 係最小實例（最大割 2）。
- 機制：繞圈返原點，異號次數必然偶數；割值 ≤ n 且偶數、n 奇數，
  所以 ≤ n - 1。呢個係最大分割挫折上限嘅奇圈版。
- 範圍邊界：唔包一般圖最大割、加權版本、偶圈上限。
- 依賴：只用 Lean core，唔 import Mathlib。
-/


/-- 由 `prev` 開始行過清單，數相鄰唔相等（異號）嘅次數。 -/
public def transitionsFrom : Bool → List Bool → Nat
  | _, [] => 0
  | prev, x :: xs => (if prev != x then 1 else 0) + transitionsFrom x xs

/-- 清單最後一個元素；空清單用預設值 `d`。 -/
public def lastOr : Bool → List Bool → Bool
  | d, [] => d
  | _, x :: xs => lastOr x xs

/-- 圈割值：相鄰異號邊數，加埋最後頂點返第一頂點嗰條邊
    （異號先計 1）。空清單（無頂點）割值 0。 -/
public def cycleCut : List Bool → Nat
  | [] => 0
  | x :: xs => transitionsFrom x xs + (if lastOr x xs != x then 1 else 0)

/-- 主定理聲明：奇圈（長度 2m+1）最大割值恰好係 2m = n - 1：
    任何賦值割值 ≤ 2m，而且存在賦值達到 2m。 -/
public theorem odd_cycle_max_cut (m : Nat) :
    (∀ l : List Bool, l.length = 2 * m + 1 → cycleCut l ≤ 2 * m) ∧
    (∃ l : List Bool, l.length = 2 * m + 1 ∧ cycleCut l = 2 * m) := by
  sorry
