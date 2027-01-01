# 以平滑性為起點：可部署方向

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色策略筆記。Shum 提問：「如果用平滑性作為起點，我哋有咩方向可以部署？」以下係方向部署圖，唔係已證明路線。

## 調返轉嘅關鍵

之前問法：worst-case 輸入有冇平滑 \(m_k\)？答案係冇保證，於是平滑性似係要乞求嘅前提。

調返轉問法：**平滑性係一個可以量度、製造、或者用二分法逼出嚟嘅變量。** 輸入唔平滑，本身就係一種結構訊息，可以用另一種方法食。部署分四類：二分、製造、量度、換座標。

## 方向一：平滑／粗糙二分（dichotomy）

唔要求所有輸入平滑；證明兩邊都著數：

- **平滑邊**：TV\((m_k)\) 細，character filter 令 alias signed sum 收縮，唔使逐個枚舉。
- **粗糙邊**：\(m_k\) 起伏大，代表 multiplicity 集中或者有大空隙。集中即碰撞多、effective support 細，可以壓縮／DP；空隙大即近 distinct sums，可以用 residue cover 類方法。粗糙唔係敵人，係另一種可食結構。

要部署，先要將「粗糙」量化成演算法著數：additive energy、collision entropy、support size、gap 分佈，邊個同 oriented join 成本有可證明關係。呢個係 additive combinatorics 嘅 inverse theorem 式工作：Fourier decay 唔成立，就推出結構。

第一個 test：跨 families 量度 TV\((m_k)\)、additive energy、alias support size 三者關係，睇粗糙邊有冇一條可量度嘅補償曲線。Kill criteria：粗糙輸入嘅 join 成本同平滑輸入一樣高，冇補償。

## 方向二：主動製造平滑（convolution kernel）

Complete subfamily test 已證明：區間長 \(\gg P\)、步長 1 嘅填滿結構 convolution 之後，TV 跌一個量級。輸入冇呢種結構，演算法可以自己加 kernel：

- 唔加真變量，改加權重函數：計 \(\sum_I f(w(I)-t)\)，\(f\) 係平滑 kernel。Alias 貢獻被 \(f\) 平滑，true 貢獻保留已知權重。Harmonic sketch 本質上已經係呢種做法嘅 Fourier 版本。
- 分塊製造：將輸入分塊，令每塊 records 嘅 key 分佈近填滿，塊間 convolution 累積平滑。Oriented join 嘅 block records 正係部署位置。
- 隨機 shift 平滑：對 target 或 affine filter 做隨機平移再平均，等效 multiplicity 被 kernel 卷積。

部署問題係成本：kernel 寬度、sample 數、還原判定嘅 error，全部要計入 exponent。第一個 test：block records key 分佈嘅 TV 隨 block size 點跌，同 retained rate 對照。

## 方向三：有限差分／二項式 annihilator

平滑嘅另一種講法：\(m_k\) 嘅有限差分細。若 \(m_k\) 近似低次多項式或 Gaussian 形狀，binomial weights \(\sum_j(-1)^j\binom rj m_{k+j}\) 會 exact 或近 exact  annihilate。呢度接返 Shum 嘅核心機制：有限差分、二項式權重、exact 抵消剩 survivor。

同 character filter 比較：character 用 \(\omega^k\) 振盪食平滑，finite difference 用差分食平滑。兩者係同一平滑性嘅兩種讀法。

第一個 test（平）：跨 families 計 \(\|\Delta^r m_k\|\)，\(r=1,\dots,4\)，同 TV、\(|S|\) 對照，睇差分階數有冇額外收縮。Kill criteria：差分範數同 TV 同量級，冇額外結構。

## 方向四：Adaptive frequency（揀 \(Q\)）

\(m_k\) 唔平滑，固定 \(\omega\) 嘅 signed sum 可以好大；但平均嚟講，Parseval 話大多數 frequency 嘅 Fourier coefficient 細。揀 \(Q\) 等於揀 frequency，避開大 coefficient 嘅位置。

部署難點係成本：alias signed sum 本身唔 factorize；經 roots-of-unity filter 計要 \(P\) 項，\(2^{\eta n}\) 太貴。要平嘅估計方法，或者用 sketch 估計再揀。第一步係成本會計，唔係數值 test：邊種 frequency 選擇可以喺 \(2^{Tn}\) 內完成。

## 方向五：平滑性證書同分支

總 multiplicity measure 嘅 Fourier transform 可以用 product formula \(\prod_i(1+\zeta^{a_i})\) 每個 frequency \(O(n)\) 計出。即係平滑性可以平價量度：抽樣 frequencies，估計 decay，決定行邊條分支（character filter／join／DP）。

呢個將平滑性由假設變成 runtime 證書：唔使證明所有輸入平滑，只使證明證書可靠、分支成本有界。

## 方向六：換座標令平滑出現

\(m_k\) 喺 \(k\) 座標唔平滑，喺其他座標可能平滑：target 鄰域 counts \(N(t+j)\)、block layer counts、residue class 分佈、deficiency 分佈。Oriented join 已經用咗 layer／deficiency 座標。問題係邊個座標嘅平滑同 alias 成本有 exact 關係。

## 部署次序建議

1. **有限差分 test**（方向三）：最平，直接接核心機制，一晚可 falsify。
2. **二分補償曲線**（方向一）：量度粗糙邊有冇可食結構，決定平滑性係咪值得做主軸。
3. **Block key TV**（方向二）：查 join regime 本身有冇近填滿結構。
4. **Adaptive \(Q\) 成本會計**（方向四）：先算成本，唔好先寫 code。
5. 平滑性證書（方向五）等分支方法成立先部署。

每一步都有 kill criteria；平滑性做起點，唔等於假設平滑性成立。
