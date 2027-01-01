# Alias cancellation ratio test — 第一級結果

日期：2027-01-01（Asia/Hong_Kong）  
狀態：黃色數值 scout。細 \(n\) 枚舉證據，唔係證明，唔係新 bound。

Script：`alias-cancellation-ratio-test-2027-01-01.py`  
Raw results：`alias-cancellation-ratio-results-2027-01-01.json`

重跑：

```bash
python3 ~/workspace/research_notes/alias-cancellation-ratio-test-2027-01-01.py
```

## 設定

- \(n\in\{16,18,20,22\}\)，枚舉全部 \(2^n\) subsets。
- \(P\) 係接近 \(2^{\eta n}\) 嘅素數，\(\eta=0.523223092\)。
- True：\(w(I)=t\)。Alias：\(w(I)\equiv t\pmod P\) 但 \(w(I)\ne t\)。
- 指標：\(R_{\text{alias}}=|\sum_{\text{alias}}\omega|/\#\text{alias}\)，\(R_{\text{true}}=|\sum_{\text{true}}\omega|/\#\text{true}\)，並同相同 alias 數量嘅 random-sign baseline 比較。
- 候選權重：parity、central-block parity、block contrast、\(i^{|I|}\)、\(\omega_3^{|I|}\)、deficiency sign、兩個 character weights \(\exp(2\pi i(w(I)-t)/Q)\)。
- Control families：all-equal、all-equal 且每項係 \(P\) 倍數、powers of two、random large、small-bit、small-bit scaled-\(P\)、artificial many-alias。Random families 每個 \(n\) 三個 seeds。

## 結果摘要（median）

| Family | Alias 數 | True 數 | 最值得睇嘅權重 | \(R_{\text{alias}}\) | \(R_{\text{true}}\) | R / baseline |
|---|---:|---:|---|---:|---:|---:|
| all_equal (\(a_i=97\)) | 0 | 116688 | — | — | — | — |
| all_equal_Pmultiple | 538672 | 116688 | parity / character | 0.221 | 1 | 約 204 |
| powers_of_two | 563 | 1 | character_big | 0.00182 | 1 | 0.070 |
| powers_of_two | 563 | 1 | central_parity | 0.00658 | 1 | 0.224 |
| random_large | 563 | 1 | parity | 0.0103 | 1 | 0.296 |
| random_large | 563 | 1 | character_big | 0.0262 | 1 | 0.889 |
| small_bit | 0 | 5670 | — | — | — | — |
| small_bit_scaledP | 518.5 | 5670 | central_parity | 0.00144 | 0.000628 | 0.083 |
| artificial_alias | 93652 | 2997.5 | central_parity | \(8.6\times10^{-5}\) | 0.00280 | 0.069 |
| artificial_alias | 93652 | 2997.5 | parity | 0.000982 | 0.0282 | 0.461 |
| artificial_alias | 93652 | 2997.5 | character_big | 0.0478 | 1 | 18.9 |

## 點讀

### 1. 冇候選權重全域 exact 抵消兼保留真解

最重要嘅負結果：今次試嘅簡單局部權重，冇一個喺所有 control families 同時做到 \(R_{\text{alias}}\approx0\) 同 \(R_{\text{true}}\) 明顯非零。

- Parity / block parity 喺 artificial 同 small-bit scaled-\(P\) 將 alias 壓到遠低過 random baseline，但同時將 true signed sum 壓到接近零。Alias 消走，真解都消走，唔可以分開。
- Deficiency sign 喺 small-bit scaled-\(P\) 同 all-equal-\(P\)-multiple 甚至 \(R_{\text{alias}}=R_{\text{true}}=0\)。作為獨立權重，呢個版本被 kill。
- Character weights 按構造保留 true（\(R_{\text{true}}=1\)），但喺 artificial / all-equal-\(P\)-multiple，alias ratio 遠高過 baseline；結構化輸入入面 phases 唔隨機，抵消失效。

### 2. Random / powers 嘅抵消多數係 random-level，唔係 exact 機制

Random-large 入面，\(|\sum_{\text{alias}}\omega|\) 嘅 exponent \(\log_2|S|/n\) 大約 \(0.12\)–\(0.24\)，接近 alias exponent \(0.476\) 嘅一半。呢個正係隨機正負號／隨機 phases 預期嘅 \(\sqrt{A}\) 量級。

即係話：\(R_{\text{alias}}\ll1\) 本身唔夠。判定要分開 \(N=0\) 同 \(N>0\)，需要 \(|S_{\text{alias}}|\) 細過 true survivor 嘅量級；若 \(|S_{\text{alias}}|\approx2^{0.18n}\)，就算 ratio 好細，仍然淹沒單一真解嘅 \(1\)。

### 3. 兩個值得追嘅弱訊號

- **Powers-of-two + character_big**：\(|S_{\text{alias}}|\) exponent 接近 \(0\)（\(n=16\) 至 \(22\) 約 \(-0.04\) 至 \(0.05\)），即 signed alias sum 只係 \(O(1)\) 量級。可能係 geometric-sum 結構造成，亦可能係 target / \(P\) / \(Q\) 選擇嘅巧合。
- **Powers-of-two + central_parity**：\(|S_{\text{alias}}|\) exponent 約 \(0.05\)–\(0.125\)，低過 random-level \(0.238\)。

兩個都只喺單一 deterministic family 出現，未過 robustness test，唔可以升級做機制。

### 4. All-equal 嘅教訓

\(a_i=97\) 時 alias 數係零：整數和大量碰撞，唔等於 modulo 大素數 \(P\) 有 alias。相反 \(a_i=P\) 時幾乎全部 subsets 都係 alias，parity / character 完全唔抵消（\(R\approx0.221\)）。Worst-case 機制必須同時處理呢兩個極端。

Small-bit 原設定 alias 亦係零，因為 sum range 遠細過 \(P\)；scaled-\(P\) 版本先有 alias 可測。呢點同 DP regime 一致：小 bit-length 本來就唔靠 alias 枚舉。

## 判定

H-C **未被 kill，但簡單權重版本被削弱**：

- C1/C2 嘅現成候選（parity、block parity、deficiency sign、單一 character）冇一個全域成立。
- 觀察到嘅多數抵消係 random-phase \(\sqrt{A}\) 量級，唔係 exact survivor 機制。
- 真正要搵嘅係令 \(|S_{\text{alias}}|\) exponent 明顯低過 alias exponent 一半、同時 true survivor 唔被消走嘅結構。

## 下一級 test

1. **Robustness**：powers-of-two 訊號換 target、換 \(P\)、換 \(Q\)、換 block 切法，睇 \(|S_{\text{alias}}|=O(1)\) 仲成唔成立。若一換就爆，係巧合。
2. **No-solution 對照**：同一輸入配有解／無解 target，量度 total signed sum 分佈。冇呢格，ratio test 證明唔到判定能力。
3. **Feature-weight nullspace**：權重只依賴 \((|I|,\text{block counts},dp,\text{deficiency})\)，用線性代數查有冇非平凡權重 annihilate alias classes 同時保留 true class；跨 \(n\) 穩定先算機制。
4. **Separation metric**：之後唔只報 \(R\)，要報 \(|S_{\text{alias}}|\)、\(|S_{\text{true}}|\) 同兩者 exponent 差。
