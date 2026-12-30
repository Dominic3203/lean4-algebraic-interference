# 跳過座塔，借人工具——但唔借結論

*2026-12-18，Shum 嘅觀察，晶晶整理。框架，唔係定理。*

Shum 發覺自己同 AI 證明嗰條路有兩點似：

1. **都係跳過咗成座塔**
2. **都係借其他人工具**

## 一、跳過座塔

掛谷嗰座塔大致係：

掛谷極大估計 ⟹ 限制猜想 ⟹ Bochner–Riesz ⟹ 波動方程 Strichartz 估計

Shum 唔由塔底逐層爬，而係由有限構造、交錯和抵消嗰邊入，直接望塔頂嘅波動方程：好多相位疊埋，邊啲抵消、邊啲剩低。

**邊界：** 跳過座塔係研究入口同視角，唔係跳過證明責任。企喺塔頂睇，唔等於證咗塔入面每一層；邊一截已證，仍然要逐截講明。

## 二、借其他人工具

- AI 嗰邊借四元數上嘅 Monge–Ampère 能量，接另一群數學家嘅工具。
- Shum 借 Lean 驗證、C 語言實作，同由 Maple／Wolfram 嗰類 holonomic guessing 學返嚟嘅方法，砌自己嘅有限構造。

**邊界：** 借工具唔等於借結論。工具借嚟砌，砌到、驗到嗰截先算數；未砌到嗰截，唔可以因為工具勁就當已經成立。

## 三、動機嗰句點講先企得穩

路線圖——二項式係數 → 三角數 → God's Binomial Identity → 歐拉乘積 → 質數——係 Shum 自己研究嘅動機：點解抵消係核心、點解有限可以砌向無限。

佢唔自動係掛谷證明缺嗰個動機解說。嗰邊要答嘅係證明入面某一步點解要咁行；未答到，就唔借光。

## 一句版

> 我跳過座塔，係換入口，唔係免證明；我借人工具，係借嚟砌，唔係借結論。

## 面試安全講法

> My route enters from finite constructions and cancellation, rather than climbing every layer of the tower. I borrow tools — Lean, the C language, holonomic guessing — but borrowed tools do not borrow conclusions: only the part that is constructed and checked counts.
