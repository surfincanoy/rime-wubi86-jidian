<p align="center">
  <img src="./imgs/logo.png" width="110" alt="极点五笔 86">
</p>

<h1 align="center">极点五笔 86 · Rime 输入方案</h1>

<p align="center"><b>86 五笔 · 五笔拼音混输 · 雾凇拼音 · 万象模型</b></p>

<p align="center">
  <a href="./LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-4B8BBE?style=for-the-badge&logo=apache&logoColor=white" alt="License"></a>
  <img src="https://img.shields.io/badge/platform-Windows_%7C_macOS_%7C_Linux-2EA44F?style=for-the-badge&logo=linux&logoColor=white" alt="Platform">
  <img src="https://img.shields.io/badge/五笔-86_版-F9826C?style=for-the-badge" alt="五笔 86">
  <img src="https://img.shields.io/badge/雾凇拼音-rime--ice-8A4FBE?style=for-the-badge" alt="雾凇拼音">
</p>

本五笔86输入方案由开源项目 [rime-wubi86-jidian](https://github.com/KyleBing/rime-wubi86-jidian) 修改而来，由于本项目对上游项目改动过大，所以单独维护。

补充说明：本方案包含雾凇拼音输入法 [rime-ice](https://github.com/iDvel/rime-ice)。相关配置与雾凇拼音输入法官方库一致，项目增加了对万象模型的支持，极大增强了雾凇拼音输入法的整句输入能力。本项目中的五笔拼音混输使用雾凇拼音输入法的词库。

另外：源码中不包含万象模型文件，[万象模型下载页面](https://github.com/amzxyz/RIME-LMDG/releases/download/LTS/wanxiang-lts-zh-hans.gram)，下载后放在Rime输入法配置文件夹内即可

支持多平台（Windows、macOS、Linux）

## ![目录](https://img.shields.io/badge/目录-6E7781?style=for-the-badge)

- [一、概述](#ch1)
- [二、不同平台的输入法外观](#ch2)
- [三、文件说明](#ch3)
- [四、安装](#ch4)
- [五、扩展词库](#ch5)
- [六、使用说明](#ch6)
- [七、常见自定义功能](#ch7)

---

<a name="ch1"></a>

## ![一、概述](https://img.shields.io/badge/一、概述-4B8BBE?style=for-the-badge)

Rime 是个输入法内核，在它的基础之上，又出现了涵盖 **Windows**、**macOS**、**Linux** 三个常用系统平台的输入法，对应的输入法名如上图。

该输入法具有高度可定制化的特性，输入法通过读取不同的配置文件，来实现不同输入方式：**全拼**、**双拼**、**五笔**、**仓颉**，设置不同的输入习惯：**二三候选**、**回车编码上屏**、**z键拼音反查**等等。

正因为如此高的可自定义性，拉高了它的使用门槛。为了让更多的五笔用户更省心地使用 Rime 输入五笔，就有了当前这个 86五笔输入方案，它的输入习惯比较接近于之前的极点五笔，码表也是使用的极点五笔的码表。

> 单字的顺序严格对标原极点输入法词库：[五笔码表文件](./wubi86_jidian.dict.yaml)。比如一级简码的二位候选：
> - `y`-`言`
> - `h`-`目`
> - `v`-`女`

由于三个平台使用的码表配置文件是一样的，所以能够在多个平台间保持同一种输入习惯，打起字来也会比较舒服。

当前主词库以极点五笔码表为基础，并导入了五笔基础词库、成语、词语、行政区划、IT、历史文化名城及个人/扩展词库。专业词条仍可按需添加到用户词库，或使用配套工具 [**词表管理**](./dict-manger/) 管理，目前支持linux和windows，本人没有macos环境，所以并未构建macos版本。

---

<a name="ch2"></a>

## ![二、不同平台的输入法外观](https://img.shields.io/badge/二、不同平台的输入法外观-8A4FBE?style=for-the-badge)

<p align="center">
  <img width="330" alt="Screen Shot 2020-12-09 at 12 15 57" src="./imgs/input.png">
</p>

皮肤可以通过修改 `weasel.custom.yaml` 文件内的 color_scheme 实现修改，对应正文的颜色方案

```yaml
patch:
  style:
    color_scheme: WhiteAqua  # 匹配正文的颜色方案，对应正文的颜色方案名
```

---

<a name="ch3"></a>

## ![三、文件说明](https://img.shields.io/badge/三、文件说明-00A99D?style=for-the-badge)

```bash
.
├── README.md / LICENSE                    # 说明文档 / 许可证
├── default.custom.yaml                    # 默认方案列表、快捷键、标点及全局行为
├── wubi86_jidian.schema.yaml              # 极点五笔 86
├── wubi86_jidian_pinyin.schema.yaml       # 五笔与拼音混输
├── wubi86_jidian_trad.schema.yaml         # 五笔简入繁出
├── wubi86_jidian_trad_pinyin.schema.yaml  # 五笔与拼音混输、简入繁出
├── wubi86_jidian.dict.yaml                # 极点五笔主词库及所导入的扩展词库
├── numbers.schema.yaml                    # 大写数字方案
├── rime_ice.schema.yaml                   # 雾凇拼音方案
├── melt_eng.schema.yaml                   # 雾凇拼音使用的英文方案
├── radical_pinyin.schema.yaml             # 部件拆字及拼音反查方案
├── rime.lua / lua/                        # Lua 模块及 Rime 扩展功能
├── cn_dicts/ / en_dicts/                  # 中文、英文词库
├── opencc/ / symbols_*.yaml               # 简繁及 Emoji 配置、符号表
├── squirrel.custom.yaml                   # 鼠须管（macOS）外观
└── weasel.custom.yaml                     # 小狼毫（Windows）外观
```

`build/` 是部署生成文件，`sync/`、`*.userdb/` 和用户词典属于运行时数据，不是需要手动编辑的方案源文件。

---

<a name="ch4"></a>

## ![四、安装](https://img.shields.io/badge/四、安装-2EA44F?style=for-the-badge)

### 🍎 1. macOS（鼠须管）

去 [官网下载](https://rime.im/download/)，按步骤安装即可

1. 下载 五笔配置文件
2. macOS 上的 鼠须管 配置文件存放目录是 `~/Library/Rime`，把下载后的`rime-wubi86-jidian`内的所有文件移到 `Rime` 目录中，
3. 点击状态栏上的输入法图标，下拉菜单中选择 <kbd>部署</kbd> (英文是<kbd>Deploy</kbd>），或者可以直接使用快捷键 <kbd>control</kbd> + <kbd>option</kbd> + <kbd>~</kbd>

> [!WARNING]
> `Rime` 目录下的 `Build` 目录是程序生成的，不要把配置文件放在那里面，无视它即可。

放的时候目录结构是这样的：
```bash
~/Library/
└── Rime
    ├── 该项目中的文件
    ├── 该项目中的文件
    ├── 该项目中的文件
    ├── ...
    ├── ...
```

> [!NOTE]
> 对于不熟悉命令行操作的朋友， `~` 代表的是当前用户的主目录，比如我的用户名是 `kyle`, `~` 就代表 `/Users/kyle/` 这个绝对路径。
> 需要将你下载的文件放入 `/Users/你用户名/Library/Rime` 这个目录下，了然否？

### 🪟 2. Windows（小狼毫）

Windows 中的配置方法：
1. 右击状态栏中的小狼毫输入法图标，选择 <kbd>用户文件夹</kbd>
2. 把该项目中的文件复制到里面
3. 右击状态栏中的小狼毫输入法图标，选择 <kbd>重新部署</kbd> 即可

### 🐧 3. Linux（IBus / Fcitx5）

本方案可用于 Linux 上的 IBus 或 Fcitx5。先通过所用发行版的包管理器安装对应输入法框架及 Rime 引擎组件；常见组件包名为 `ibus-rime` 和 `fcitx5-rime`。然后在桌面输入法设置中启用对应框架并添加 Rime。具体安装命令因发行版而异。

将项目配置文件复制到当前输入法框架对应的 Rime 用户目录：

| 输入法框架 | Rime 配置目录 |
|---|---|
| IBus | `~/.config/ibus/rime/` |
| Fcitx5 | `~/.local/share/fcitx5/rime/` |

复制完成后，在 Rime 菜单中执行 <kbd>部署</kbd>（Deploy）；如果当前桌面环境没有部署入口，则重启对应输入法框架使配置生效。

---

<a name="ch5"></a>

## ![五、扩展词库](https://img.shields.io/badge/五、扩展词库-E36209?style=for-the-badge)

默认已添加的词库有：
```yaml
  - wubi86_jidian_user                # 个人私有词库
  - wubi86_jidian_extra               # 扩展词库
  - wubi86_jidian_extra_district      # 扩展词库 - 行政区域
  - wubi86                            # 五笔基础词库
  - wubi86_dict_chengyu               # 成语
  - wubi86_dict_ciyu                  # 词语
  - wubi86_dict_china_cultural_cities # 中国历史文化名城
  - wubi86_dict_xzqh                  # 中国行政区划
  - wubi86_dict_it                    # IT 词汇
  - wubi86_dict_extra                 # 个人扩展词库
  - wubi86_dict_work                  # 工作词汇
  - wubi86_dict_user                  # 个人词库
```

可以通过修改 `wubi86_jidian.dict.yaml` 文件头部的 `import_tables` 来启用或停用某个词库。

比如想停用 `行政区域` 这个词库，直接在其前面添加  `#` 或者直接删除该行，执行输入法的 `部署` 或 `Deploy` 操作后即可生效。

### 🗺️ 行政区域

`行政区域` 这个词库有 3000 多个词条，可能会导致重码变多，可以根据自己需要删减其内容，文件中已经根据省份划分地域名了。

```yaml
# 天津市
天津市	        giym		120000
天津市市辖区	    giya		120100
和平区	        tgaq		120101
河东区	        iaaq		120102
河西区	        isaq		120103
南开区	        fgaq		120104
河北区	        iuaq		120105
```

---

<a name="ch6"></a>

## ![六、使用说明](https://img.shields.io/badge/六、使用说明-0366D6?style=for-the-badge)

### 📋 当前方案与功能

以下按当前 `default.custom.yaml` 和各方案配置整理；方案是否出现在菜单中，以 `schema_list` 为准。

| 菜单方案 | 当前用途 |
|---|---|
| `wubi86_jidian_pinyin`（默认） | 五笔与拼音混输，并显示候选五笔编码，整句输入，手工造词，自动调整词频 |
| `rime_ice` | 雾凇拼音；含中英混输、Emoji、简繁切换、部件拆字、以词定字、日期/农历、数字大写、Unicode、UUID 和计算器等扩展 |
| `wubi86_jidian` | 极点五笔 86；支持用户词频、候选五笔码提示、Emoji、简转香港繁体及手工造词 |
| `numbers` | 大写数字及中文数字，可输入金额、年月日等常用单位 |
| `wubi86_jidian_trad` | 五笔简入繁出，默认使用 OpenCC 香港繁体转换 |
| `wubi86_jidian_trad_pinyin` | 五笔与拼音混输、简入繁出 |

`radical_pinyin.schema.yaml` 等方案文件也在目录中，但不在当前默认菜单列表内；它们不等于已启用的独立菜单方案。五笔方案使用的反查拼音词库当前指向 `rime_ice`。

与本文旧版说明相比，当前配置需要特别注意：

- 候选翻页的 `[` / `]`、`-` / `=` 和 `Tab` / `Shift+Tab` 均已配置；旧文所说默认关闭 `-` / `=` 已不适用。
- 五笔方案的符号识别前缀是大写 `V`；雾凇拼音使用小写 `v`。旧 wiki 中 `/fh` 的说明不代表当前五笔方案的默认触发方式。
- 五笔码提示过滤器当前已启用；手工造词也已启用。自动造词（自动编码及上屏历史造词）仍关闭，不要与手工造词混为一谈。
- 默认方案为五笔拼音混输（`schema_list` 第一位）；快捷键 `Ctrl+Shift+1` 切到五笔拼音混输，`Ctrl+Shift+2` 切到雾凇拼音。
- 全局配置还包括 `Ctrl+Delete` 删除或降权当前候选、`Enter` 上屏当前编码（不切英文）、`Esc` 清空输入、`Shift` 无输入时切换中英文（输入中不响应）、`Caps Lock` 仅保留系统大小写锁定（不切换中英文）。Emacs 风格编辑键（`Ctrl+P/N/B/F` 等）默认关闭，避免与浏览器、编辑器的快捷键冲突。

### ⚙️ 1. 选项菜单

在输入状态时，<kbd>control</kbd> + <kbd>0</kbd> 弹出菜单

### 📑 2. 菜单内容

弹出的菜单中，处于第一位的是当前使用的输入法方案，其后跟着是该方案中的输入法菜单，有【半角 - 全角】【简 - 繁】等常见功能菜单，再后面是其它可选的输入法方案，对应 [`default.custom.yaml`](default.custom.yaml) 中 `schema_list` 字段内容

### 🔀 3. 五笔拼音混输

五笔拼音混输已经排在 [default.custom.yaml](default.custom.yaml) 的 `schema_list` 第一位，是默认方案。若想让其他方案成为默认，把对应行移到列表最上面即可；`Ctrl+Shift+1` / `Ctrl+Shift+2` 可随时在混输与雾凇拼音之间切换。

**关闭整句输入**：混输方案可用五笔打整句候选（输入完毕可选词修正错误，用不用自己考量）。如果只想逐词上屏、不要整句，编辑 `wubi86_jidian_pinyin.schema.yaml`（简入繁出版为 `wubi86_jidian_trad_pinyin.schema.yaml`）的 `translator` 段，把该开关改为 `false`：

```yaml
translator:
  enable_sentence: false   # 关闭整句输入，只出词条候选
```

修改后重新部署。纯五笔方案（`wubi86_jidian`、`wubi86_jidian_trad`）编码定长，本就不使用该开关，配置中已注释。

<p align="center">
  <img width="572" alt="Screenshot 2022-11-24 at 09 00 17" src="./imgs/jiegou.png">
</p>

### 🔢 4. 默认二三候选

默认的二三候选是 <kbd>;</kbd> <kbd>'</kbd> 两个键

### 📄 5. 候选翻页

方向 <kbd>上</kbd><kbd>下</kbd>、<kbd>[</kbd> <kbd>]</kbd>

也可使用 <kbd>-</kbd> / <kbd>=</kbd> 或 <kbd>Shift</kbd>+<kbd>Tab</kbd> / <kbd>Tab</kbd> 翻页。

### 🔎 6. 纯五笔时临时拼音输入

在忘了某字的五笔编码时，输入 <kbd>z</kbd> 加拼音进行反查；需要时可在末尾加 <kbd>'</kbd> 作为拼音分隔符。混输方案可直接在五笔输入中使用拼音。

### 🔄 7. 支持 简入繁出

是以切换输入方案的形式实现的，使用时，调出菜单，选择 `简入繁出` 方案即可

当前简入繁出方案默认使用 OpenCC `s2hk.json`，即简体输入、香港繁体输出。主五笔方案还可通过方案开关切换简体/繁体。其他转换目标需自行修改对应 schema 的 `tradition.opencc_config`；具体见 [wubi86_jidian_trad.schema.yaml](./wubi86_jidian_trad.schema.yaml)。

> [!TIP]
> 以不切换文字的形式使用只是暂时转繁，换个程序就会恢复简体了。如果你想一直使用简入繁出就选择 「简入繁出」这个方案

### 📅 8. 系统 `时间`、`日期` 和 `星期`

在五笔方案中输入以下触发词，选择候选上屏：
- `date`：日期，包括 `YYYY-MM-DD`、`YYYY/MM/DD`、`YYYY.MM.DD`、中文日期等格式
- `time`：时间，包括 `HH:MM`、`HH:MM:SS`
- `week`：星期（中文、英文及周数）
- `datetime`：日期和时间
- `month`：当前月份（中文、英文及缩写）

雾凇拼音方案使用自己的触发词：`rq` 日期、`sj` 时间、`xq` 星期、`dt` 日期时间、`ts` 时间戳、`rqzh` 中文日期、`rqen` 英文日期、`nl` 农历；输入 `N` 加 `YYYYMMDD` 可查询指定公历日期对应的农历。

五笔方案另有简单计算器：输入 `coco` 加数字和 `+`、`-`、`*`、`/` 运算符，例如 `coco56*34`。

### 🔟 9. 支持大写数字输入：壹贰叁肆伍陆

本库中包含一个可以输入大写数字的方案，名叫 `大写数字`，呼出菜单选择该方案即可。

在这个模式下：具体可以看源文件 [`numbers.schema.yaml`](./numbers.schema.yaml)

| 键（默认） | 对应值 | 键（按住 <kbd>Shift</kbd>） | 对应值 |
|---|---|---|---|
| 1234567890 | 壹贰叁肆伍陆柒捌玖零 | 1234567890 | 一二三四五六七八九〇 |
| wqbsjfd. | 万仟佰拾角分第点 | wqbsjfd. | 万千百十角分点 |
| z | 整之 | z | 整之 |
| y | 元月亿 | y | 元月亿 |

### ✨ 10. 特殊字符快捷输入

符号通过「前缀 + 分类码」输入，再从候选中翻页选择：

- **五笔方案**（含混输、简入繁出）：大写 <kbd>V</kbd> 前缀，例如输入 `Vsx`
- **雾凇拼音**：小写 <kbd>v</kbd> 前缀，例如输入 `vsx`

输入 `Vhelp`（雾凇为 `vhelp`）可查看全部分类目录。符号编码为**纯字母**，因此候选可直接用数字键选择上屏，<kbd>;</kbd> / <kbd>'</kbd> 仍对应第二、第三候选。常用分类如下，雾凇拼音把表中的 `V` 换成小写 `v` 即可：

| 类别 | 分类码 | 示例 |
|---|---|---|
| 常用标点 | `Vdh` | 。 ． ， 、 ： ； ！ ？ |
| 特殊标点 | `Vbd` / `Vbdz` | 「」『』【】《》 … · § ¶ « » “ ” — |
| 括号引号 | `Vjz` | 「」 “ ” ‘’ （）《》〈〉【】［］｛｝ |
| 数学符号 | `Vsx` | ± × ÷ ∑ √ ∞ ∫ ∀ ∃ ∅ ∂ ∇ ∈ ⊆ ℕ ℝ ≤ ≥ ≠ |
| 圈数字 | `Vszq` | ① ② ⑳ ㊿ ❶ ❿ ⓫ ⓴ |
| 汉字数字 | `Vszx` / `Vszb` | 零 一 二 两 三 / 壹 贰 叁 肆 伍 |
| 全角数字 | `Vszw` | ０ １ ２ ３ ４ |
| 罗马数字 | `Vlm` / `Vlmd` | ⅰ ⅻ / Ⅰ Ⅻ |
| 上标 / 下标 | `Vsb` / `Vxb` | ⁰ ¹ ⁿ ᵃ / ₀ ₁ ₙ ₐ |
| 箭头 | `Vjt` | ↑ ↓ ← → ⇒ ⇔ ➡ |
| 单位 | `Vdw` | ℃ ° ％ ‰ ㎝ ㎏ ㎡ |
| 货币 | `Vhb` | ￥ ¥ $ £ € ₹ |

符号表文件：五笔方案用 `symbols_v_upper.yaml`，雾凇拼音用 `symbols_v.yaml`。增删符号时编辑对应分类的数组，**两个文件需同步修改**，重新部署后生效。具体触发规则见各方案的 `recognizer.patterns.punct` 配置。

<p align="center">
  <img width="300" src="./imgs/special.png"/>
</p>

---

<a name="ch7"></a>

## ![七、常见自定义功能](https://img.shields.io/badge/七、常见自定义功能-CB2431?style=for-the-badge)

### 🔢 1. 候选个数

默认是5，可以自定义候选面板中的候选词的个数，编辑  `default.custom.yaml` 中以下这段，修改成你想要的个数即可，最多支持10个
```yaml
  menu:
      page_size: 5      # 候选词数量，最多支持 10 个
```

### ⌨️ 2. 回车、Shift 与 Esc 的功能

当前配置下，这三个键的行为如下：

| 按键 | 输入中（正在打码） | 无输入时 |
|---|---|---|
| <kbd>Enter</kbd> | 上屏当前编码（原始字母） | 换行 |
| <kbd>Shift</kbd> | 输入大写+小写英文，按空格上屏 | 切换中英文 |
| <kbd>Esc</kbd> | 清空当前输入（清码） | |

- **Enter 上屏编码**：由 `default.custom.yaml` 的 `editor.bindings` 中 `Return: commit_raw_input` 实现，只把已输入的编码字母上屏，不切换英文。
- **Shift 切换中英文**：`ascii_composer.switch_key` 里左右 Shift 设为 `noop`，再由 `lua_processor@*shift_toggle`（`lua/shift_toggle.lua`）接管：无输入时切换中英文，输入中不响应。
- **Esc 清码**：回车不再承担清码，改为用 Esc 清空当前输入。

相关配置片段（`default.custom.yaml`）：

```yaml
  editor:
    bindings:
      Return: commit_raw_input      # 回车 = 上屏编码字母，不切英文

  ascii_composer:
    switch_key:
      Shift_L: noop
      Shift_R: noop
```

> [!TIP]
> 若想恢复「回车清码」，删除 `editor.bindings` 中的 `Return: commit_raw_input`，并在 `key_binder` 中加回 `- { when: composing, accept: Return, send: Escape }`。

### 🧹 3. 空码时自动清码

默认配置是不会自动清的，想要自动清码，修改文件  `wubi86_jidian.schema.yaml` 中 `speller` 这一栏，将前面的 `#` 号删除即可，如下
```yaml
  auto_clear: max_length                # 空码时自动清空
```

### 💡 4. 五笔编码提示

五笔主方案及混输方案当前默认显示候选五笔码。主五笔方案由 `engine.filters` 中的 `lua_filter@*wubi_hint` 提供，整词优先使用码表中的词组编码；没有整词编码时按五笔词组规则推导。要关闭时，从对应方案 `engine.filters` 中移除或注释该过滤器。

例如，候选“人民”显示为 `人民 (wwna)`。

```yaml
engine:
  filters:
    # 注释这一项可关闭五笔码提示
    # - lua_filter@*wubi_hint
```

### ✍️ 5. 手工造词

按使用场景，有三种方式：

**① 直接编辑词库文件**

手动往词库中添加词组，保存后重新部署。

> [!WARNING]
> 词组与编码之间必须用 `tab` 分隔，写成空格这个词不会被识别。

**② Ctrl + Enter 区间造词**

按 <kbd>Ctrl</kbd>+<kbd>Enter</kbd> 进入造词状态，逐字输入并上屏词语，再按一次 <kbd>Ctrl</kbd>+<kbd>Enter</kbd> 保存；中途按 <kbd>Esc</kbd> 取消。词条编码按五笔 86 规则自动生成。

**③ Ctrl + Shift + Enter 一键造词**

- **有候选时**：把当前高亮的候选直接上屏，同时写入用户词典；词库中已有的词只上屏，不重复写入。
- **无候选时**：把最后一次上屏的文本补记为词条——整句输入时是整段文字，逐字输入时只含最后一次上屏的字词，适合打完之后才想起要记下来的场景。

> 自动造词（`enable_encoder`）仍保持关闭，避免把偶然出现的字串收进词库。

**候选标记含义**

| 标记 | 含义 | 示例 |
| --- | --- | --- |
| `*` | 该词来自用户词典 | `委托人 *(trww)` |
| `△` | 词条未在词库中，如整句输入拼出的词，加标记便于手工造词 | `祖国河山 △(pyim)` |

<p align="center">
  <img width="463" alt="auto-create-words" src="./imgs/zaoci.png">
</p>

还可以使用配套工具管理词库：

<p align="center">
  <img width="1362" alt="Screenshot 2022-12-16 at 21 28 54" src="./imgs/dict_manager.png">
</p>

### 🤖 6. 自动造词与手工造词的区别

> [!WARNING]
> **不要同时开启自动造词和手工造词。** 默认启用手工造词（`lua_processor@*word_creator`），自动造词关闭。若要改用自动造词，启用 `enable_encoder` 的同时，需在 `engine.processors` 中注释掉 `lua_processor@*word_creator`。

默认配置使用上文介绍的手工造词，自动造词关闭。若自行启用 Rime 自动编码，需要修改 `wubi86_jidian.schema.yaml` 中的配置：

> [!NOTE]
> 启用 `auto_select` 会影响候选自动上屏行为。

```bash
speller:
  # max_code_length: 4
  auto_select: false

translator:
  enable_user_dict: true
  enable_encoder: true
```

`enable_encoder: true` 会启用自动造词；它不同于默认已启用的 `Ctrl+Enter` 手工造词。修改后请重新部署。

### 🔤 7. 单字派

如果你是单字派，只打单字，可以修改 `wubi86_jidian.schema.yaml` 这个文件，找到以下位置，根据需要去除对应行前面的 `#`，重新部署即可生效
```yaml
  filters:
#   - lua_filter@single_char_first_filter # 单字优先
#    - lua_filter@single_char_only # 纯单字
```

### ⌨️ 8. 常用快捷键一览

| 按键 | 功能 | 说明 |
|---|---|---|
| <kbd>1</kbd>–<kbd>5</kbd> | 选择对应候选 | 每页 5 个，可在 `menu/page_size` 调整 |
| <kbd>空格</kbd> | 上屏首选候选 | |
| <kbd>;</kbd> / <kbd>'</kbd> | 选择第 2 / 第 3 候选 | 候选出现时生效 |
| <kbd>[</kbd> / <kbd>]</kbd> | 上 / 下翻页 | |
| <kbd>-</kbd> / <kbd>=</kbd> | 上 / 下翻页 | |
| <kbd>Tab</kbd> / <kbd>Shift</kbd>+<kbd>Tab</kbd> | 下 / 上翻页 | |
| <kbd>↑</kbd> / <kbd>↓</kbd> | 上下选择候选 | |
| <kbd>Enter</kbd> | 上屏当前编码（原始字母） | 不切换英文 |
| <kbd>Esc</kbd> | 清空当前输入 / 取消造词 | |
| <kbd>Ctrl</kbd>+<kbd>Delete</kbd> | 删除或降权当前候选 | 自造词从用户词典删除，词库词降权 |
| <kbd>Ctrl</kbd>+<kbd>0</kbd> | 打开方案与选项菜单 | |
| <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>1</kbd> | 切换到五笔拼音混输 | |
| <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>2</kbd> | 切换到雾凇拼音 | |
| <kbd>Shift</kbd> | 切换中英文 | 仅在无输入时生效，输入中不响应 |
| <kbd>Caps Lock</kbd> | 系统大小写锁定 | 不切换中英文 |
| <kbd>V</kbd> + 分类码 | 输入符号（五笔方案） | 如 `Vsx` |
| <kbd>v</kbd> + 分类码 | 输入符号（雾凇拼音） | 如 `vsx` |
| `Vhelp` / `vhelp` | 符号分类目录 | 五笔 / 雾凇 |
| <kbd>z</kbd> + 拼音 | 纯五笔拼音反查 | 可用 `'` 作音节分隔 |
| `coco` + 算式 | 计算器 | 如 `coco56*34` |
| <kbd>Ctrl</kbd>+<kbd>Enter</kbd> | 开始 / 提交手工造词 | 中途按 <kbd>Esc</kbd> 取消 |
| <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Enter</kbd> | 上屏当前候选并造词 | 无候选时补记最后一次上屏的文本 |
| <kbd>Ctrl</kbd>+<kbd>P</kbd> 等 | Emacs 风格编辑键 | **默认关闭**，避免与浏览器、编辑器的快捷键冲突；启用方法见 `default.custom.yaml` 注释 |

