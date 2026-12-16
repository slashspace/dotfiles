# Neovim 用法

这是这套配置怎么用，以及为什么这样用。完整键位和 Zed 对照在仓库根目录的 `KEYMAP.md`。

在项目目录里执行 `nvim`。不带文件名时先看到启动页。`y` / `p` 和系统剪贴板互通。

打开文件后，顶部一行是 winbar：左边是修改标记和文件名，右边是所在目录，目录太深时只留最后六层。浮窗、启动页和终端里不显示。

按完 `Space` 停大约 0.4 秒，屏幕下方会列出下一键。忘了某个键就按 `Space s k`。

## 业界现在怎么用 Neovim

当前配置的参照是两份东西：

- **Neovim 0.11 自带的语言服务键**：`K` 悬停，`grr` 引用，`gra` 代码动作，`grn` 重命名，`gri` 实现，`grt` 类型，`]d` / `[d` 诊断，插入模式 `Ctrl-s` 签名。`gd` 跳定义是所有现代配置都会加上的一层。
- **LazyVim 的分组**：`Space` 是 leader，一个字母一个领域。`f` 文件，`s` 搜索，`c` 代码，`g` Git，`w` 窗口，`e` 项目树，`x` 诊断列表。`Space Space` 找文件，`Space /` 全文搜索，`Space ,` 或 `Space f b` 在已打开的文件之间切换。

下面几条是 Vim 用户长期形成的习惯。键位表解决不了它们，但日常速度主要来自这里。

**普通模式是家。** `i` 进入插入，`Esc` 或 `Ctrl-c` 立刻回来。改一个词、删一行、复制一段，都在普通模式里用「动作 + 范围」完成，而不是先插入再删。

**动作加工范围。** `d` 删除，`c` 改（删掉并进入插入），`y` 复制。后面接移动或文本对象：

| 键 | 范围 |
| --- | --- |
| `w` / `b` | 下一个词 / 上一个词 |
| `iw` / `aw` | 词的内部 / 连同周围空白 |
| `i"` `a"` `i(` `a(` `i{` `a{` | 引号或括号的内部 / 连同括号 |
| `ip` | 一段 |
| `it` / `at` | 一个标签的内部 / 连同标签 |

`ciw` 改掉光标下的词，`da)` 删掉一对括号和里面的内容，`yi"` 复制引号里的文字。`.` 重复上一次修改。数字放在前面：`d2w` 删两个词，`3j` 下移三行。

**文件用缓冲区，标签页用来摆布局。** 打开十个文件时，它们是十个缓冲区，用 `Space ,` 或 `Space f b` 挑一个，用 `]b` / `[b` 按顺序翻。`Space b b` 切到上一个，`Space b d` 关掉当前这个、窗格还在，`Space b o` 关掉其它缓冲。标签页是「一整套窗格的另一页」，用来把「写代码」和「看 diff」分成两页，不用来代替文件列表。

**找文件用搜索，看结构、改名、新建、删除用项目树。** `Space Space` 按名字找，`Space /` 按内容找。`Space e` 打开树：`a` 新建（名字以 `/` 结尾是文件夹），`r` 改名，`d` 删除。

**诊断和格式化交给工具。** 保存时自动格式化。诊断沿 `]d` / `[d` 走，要看整份列表再用 `Space x x`。语言服务负责跳转和重命名，不靠眼睛搜。

**Git 分两层。** 行号旁的标记和 `]h` / `[h` 处理眼前这一块改动。提交、推送、看历史进 `Space g g` 的 Lazygit。

## 打开和切换

`Space Space` 按文件名找。结果在上面，预览在右边。回车在当前窗格打开，`Ctrl-t` 放到新标签页，`Ctrl-c` 关掉列表。

`Space f r` 最近文件。`Space f g` 只看 Git 跟踪的文件。`Space f c` 只搜这份 Neovim 配置。`Space f p` 切到最近的项目。`Space f y` 复制当前路径。

`Space /` 全文搜索。`Space s w` 搜光标下的词或选区。`Space s s` 列出当前文件的符号，`Space s S` 搜整个项目的符号。`Space s c` 搜 Neovim 命令。`Space s R` 恢复上一次搜索。

当前文件里用 `/` 搜索，`n` / `N` 跳到下一处和上一处，光标保持在屏幕中间。`Ctrl-c` 清掉高亮。`*` 搜光标下的词，只限当前文件。

`Space ,` 或 `Space f b` 在已打开的缓冲区里挑一个。列表里 `dd` 关掉光标所在的那一项。`]b` 翻到下一个，`[b` 翻到上一个。两个文件来回切用 `Ctrl-6`。`Ctrl-o` 回到光标上一个跳转位置，`Ctrl-i` 再向前。`gf` 打开光标下的路径。

`s` 再打两个字符，光标跳到匹配的位置。`S` 按语法节点跳，比如跳到整个函数或整个括号。

## 改代码

保存会自动格式化。立刻格式化按 `Space c f`，可视模式里只格式化选区。

补全自己弹出。`Ctrl-n` / `Ctrl-p` 选择，`Ctrl-y` 确认，`Ctrl-e` 关掉。输入 `(` 或 `{` 时，另一半会补上。插入模式 `Ctrl-s` 或 `Ctrl-h` 看函数签名。

`gcc` 注释当前行，可视模式 `gc` 注释选区。在 JSX 里会按光标所在的位置换成那种语法的注释。

成对符号用 `gs` 开头。删掉一个字符再输入，用 `cl`：

- `gsaiw)` 给一个词加括号，`gsaiw"` 加引号
- 可视模式里 `gsa` 再按括号或引号
- `gsd)` 去掉括号，`gsr)` 换成别的

`gS` 把一行参数拆成多行，或把多行并回去。`Alt-j` / `Alt-k` 移动当前行或选区。可视模式的 `J` 仍然是把几行并成一行。

`Space s r` 打开项目替换。光标下的词，或可视模式里选中的文字，会填进搜索框，右边先给出将要改动的预览，确认后再写入。只想改当前文件时，把 Paths 填成这个文件名。`Space c w` 去掉行尾空格。

函数超出窗口时，窗口顶上会钉着当前这一层的签名，比如函数名和参数。最多三行。

`u` 撤销，`Ctrl-r` 重做。可视模式里 `p` 粘贴时，原来复制的内容还留在寄存器里。

折叠：`za` 折起或展开光标下这一层，`zR` 全部展开，`zM` 全部折起。

## 跳转和诊断

语言服务器附上之后，参数名和类型显示在行内。`Space u` 是界面开关：`h` 行内提示，`s` 拼写，`w` 换行，`l` 行号，`L` 相对行号，`d` 诊断标记，`c` 隐藏标记，`g` 缩进参考线，`D` 淡化其他代码，`T` 语法高亮。`f` 停掉当前文件的保存时格式化，`F` 停掉全部。

- `gd` 定义，`gD` 声明，`gri` 实现，`grt` 类型
- `grr` 引用，`K` 悬停文档
- `Space c r` 或 `grn` 重命名符号，`Space c R` 重命名文件
- `Space c a` 或 `gra` 代码动作，普通模式和可视模式都能用
- `Space c d` 弹出这一行的诊断
- `]d` / `[d` 在诊断之间跳
- `Space x x` 整个项目的诊断列表，`Space x X` 当前文件
- `]t` / `[t` 在 `TODO` / `FIXME` 之间跳，`Space s t` 把待办列出来

语言服务器还在报旧错时执行 `:LspRestart`。查看装了哪些语言服务器执行 `:Mason`。

## 窗格和标签页

窗格是同一页里的分屏，标签页是另一整页。

- `Space w |` 左右分，`Space w -` 上下分
- `Ctrl-h` `Ctrl-j` `Ctrl-k` `Ctrl-l` 移动焦点
- `Space w d` 关掉当前窗格，`Space w m` 放到最大，再按一次恢复
- `Ctrl-w` 再按 `=` 把窗格调成一样大
- `Ctrl-w f` 把光标下的文件在新窗格里打开
- `Ctrl-w` 再按 `Shift-t` 把当前窗格变成一个新标签页

标签页出现在窗口顶上时，只显示编号和文件名，底是透的，当前页是绿色。`Space f Tab` 列出所有标签页。

标签页：

- `Space Tab Tab` 新建一页
- 找文件时 `Ctrl-t` 在新标签页打开
- `gt` / `gT` 下一页 / 上一页
- `Space Tab ]` / `Space Tab [` 同样是下一页 / 上一页，`Space Tab d` 关闭

## 文件树和目录

`Space e` 打开项目树。回车或 `l` 打开文件，`h` 收起目录，退格回到上一级。以 `.` 开头的目录会显示出来，`.git` 和被 git 忽略的文件仍然藏着。在树上按 `H` 可以开关点开头的文件。

在树上：`a` 新建文件，名字以 `/` 结尾则是文件夹；`r` 改名；`d` 删除。`Tab` 可以多选，然后 `m` 移动、`c` 复制到当前目录。

## Git

行号旁标出改动。`]h` / `[h` 在改动块之间移动。

- `Space g h s` 暂存这块，可视模式里暂存选区；`Space g h r` 丢掉这块
- `Space g h S` / `Space g h R` 暂存或还原整个文件
- `Space g h u` 撤销刚才的暂存，`Space g h p` 预览
- `Space g b` 看这一行是谁改的，`Space g h B` 把说明固定在行尾
- `Space g d` 列出改动块，`Space g h d` 看当前文件相对索引的 diff
- `Space g s` 切换分支

`Space g g` 打开 Lazygit，再按一次把窗口藏起来，程序还在。里面按 `q` 逐层退出。`Space g l` 看仓库日志，`Space g f` 看当前文件的历史，`Space g G` 在当前目录打开。

## 终端和插件界面

`Space f t` 在下方打开终端。`Ctrl-h` / `Ctrl-l` 回到编辑窗格，`Space w d` 关掉。

`Space l` 打开 Lazy，看插件、更新。`Space r e` 重启 Neovim。`Space X` 给当前文件加上可执行权限。

## 安装了什么

插件由 Lazy 管理。`Space l` 打开它的界面。每个插件不单独写一份文档，用法集中在下面：它是什么、为什么留着、按哪个键。

### 找文件、界面

| 插件 | 作用 |
| --- | --- |
| lazy.nvim | 安装和加载其余插件 |
| snacks.nvim | 文件搜索、全文搜索、项目树、缩进竖线、启动页、Lazygit 窗口、重命名文件、关掉缓冲区 |
| mini.icons | 文件图标。顶替 nvim-web-devicons，颜色跟这套主题 |
| which-key.nvim | `Space` 停住时列出下一键 |
| flash.nvim | `s` 按两个字符跳转，`S` 按语法节点跳转 |
| vim-tmux-navigator | `Ctrl-h/j/k/l` 在窗格之间移动 |
| vim-maximizer | `Space w m` 把当前窗格放到最大 |
| lualine.nvim | 底部状态栏。分支、改动数、诊断个数、文件类型和光标位置。文件名在顶部 winbar 里 |
| eldritch.nvim | 配色，已改成这套 Linkarzu 暗色，背景透明 |
| nvim-colorizer.lua | 在颜色代码上直接涂出那个颜色 |

### 编辑

| 插件 | 作用 |
| --- | --- |
| nvim-treesitter | 按语法高亮、缩进，也给折叠和注释提供结构 |
| nvim-treesitter-context | 函数超出窗口时，把当前函数签名钉在顶上，省得往上翻 |
| grug-far.nvim | `Space s r` 在整个项目里替换，写入前能看到预览 |
| blink.cmp | 补全菜单和文档。配套 LuaSnip、friendly-snippets |
| mini.pairs | 输入括号或引号时自动补上另一半 |
| ts-comments.nvim | 让自带的 `gcc` / `gc` 在 JSX 里换成正确的注释符 |
| mini.surround | `gsa` / `gsd` / `gsr` 添加、去掉、替换成对符号 |
| mini.splitjoin | `gS` 拆开或合并参数 |
| mini.trailspace | `Space c w` 去掉行尾空格 |
| mini.notify | 右上角通知，圆角绿边 |
| conform.nvim | 保存时格式化。JS/TS/CSS/JSON 用 biome，Lua 用 stylua，HTML/YAML 等用 prettier，Markdown 用 mdformat |
| nvim-lint | Python 用 pylint。JS/TS 的检查在保存时由 biome 做 |
| nvim-ufo | 按语法折叠。`za` 切换，`zR` 全开，`zM` 全关 |
| todo-comments.nvim | 高亮 `TODO` / `FIXME`，`Space s t` 列出来 |
| render-markdown.nvim | Markdown 在缓冲区内渲染标题、列表和代码块 |
| nvim-emmet | HTML、CSS、JSX、Vue、Svelte 里 `Space c e` 把缩写展成标签 |

### 语言服务

| 插件 | 作用 |
| --- | --- |
| mason.nvim | 安装语言服务器和工具。`:Mason` 打开 |
| mason-lspconfig、mason-tool-installer | 保证下面这些已安装 |
| nvim-lspconfig | 接上语言服务器，并绑定 `gd`、`K`、`gr*` |
| rustaceanvim | 接 Rust。检查用 clippy，二进制仍由 Mason 安装 |
| lazydev.nvim | 写 Neovim 自己的 Lua 配置时，补全 `vim` 和插件的 API |

Mason 会装这些语言服务器：lua_ls、ts_ls、cssls、tailwindcss、gopls、astro、emmet、marksman、rust_analyzer。工具有 biome、prettier、stylua、pylint。

### Git

| 插件 | 作用 |
| --- | --- |
| gitsigns.nvim | 行号旁的改动标记，暂存和还原 hunk，blame |

Lazygit 本体是单独的程序。Neovim 里由 snacks 打开，并套上这套配色。

### 诊断列表

| 插件 | 作用 |
| --- | --- |
| trouble.nvim | `Space x x` 项目诊断，`Space x X` 当前文件，`Space x t` 待办 |
