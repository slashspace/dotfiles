# 键位

Leader 是 Space。按完空格停大约 0.4 秒，下面会列出这一层还能按什么。忘了某个键时按 `Space s k`。

普通模式是默认状态。`i` 开始输入，`Esc` 或 `Ctrl-c` 回到普通模式。`y` / `p` 走系统剪贴板。

已经打开的 Neovim 要重启一次，这些键才生效。Zed 会自己重载 `keymap.json`。

Neovim 的日常用法在 `nvim/.config/nvim/USAGE.md`。

## 和 Zed 对照

| 要做的事 | Neovim | Zed |
| --- | --- | --- |
| 找文件 | `Space Space` 或 `Space f f` | 同样 |
| 全文搜索 | `Space /` 或 `Space s g` | 同样 |
| 搜光标下的词 | `Space s w` | `Space s w` 打开项目搜索 |
| 当前文件的符号 | `Space s s` | `Space s s` 打开大纲 |
| 整个项目的符号 | `Space s S` | 大纲仍是当前文件 |
| 最近文件 | `Space f r` | `Space f r` 列出已打开的标签 |
| 最近项目 | `Space f p` | `Space f p` |
| 切换缓冲 / 标签 | `Space ,` 或 `Space f b`，`]b` / `[b` 按顺序翻 | `Space ,` 或 `Space f b` |
| 项目树 | `Space e` | `Space e` 开关右侧栏 |
| 改名、新建、删除 | 项目树里 `r` / `a` / `d` | 项目面板里 `r` / `a` / `d` |
| 跳到定义 | `gd` | `gd` |
| 声明 | `gD` | `gD` |
| 引用 | `grr` | `grr` |
| 实现 | `gri` | `gri` |
| 类型定义 | `grt` | `grt` |
| 悬停文档 | `K` | `K` |
| 重命名符号 | `Space c r`，或 `grn` | 同样 |
| 代码动作 | `Space c a`，或 `gra` | 同样 |
| 格式化 | 保存时自动做；手动是 `Space c f` | 同样 |
| 这一行的诊断 | `Space c d` | `Space c d` 打开当前文件的诊断 |
| 诊断之间跳 | `]d` / `[d` | 同样 |
| 诊断列表 | `Space x x` 整个项目，`Space x X` 当前文件 | 诊断面板 |
| 行 blame | `Space g b` | `Space g b` |
| 当前 diff | `Space g d` 列出改动块 | `Space g d` 展开光标处的 diff |
| Lazygit | `Space g g` 打开，再按一次藏起；里面按 `q` 退出 | 右侧 Git 面板 |
| 终端 | `Space f t` | `Space f t` |
| 窗格 | `Ctrl-h` `Ctrl-j` `Ctrl-k` `Ctrl-l` | 同样 |
| 左右分屏 / 上下分屏 | `Space w \|` / `Space w -` | 同样 |
| 关掉分屏 / 最大化 | `Space w d` / `Space w m` | `Space w d` 关掉当前标签，`Space w m` 最大化 |
| 移动行 | `Alt-j` / `Alt-k` | 同样 |
| 跳转 | `s` 两个字符，`S` 按语法节点 | |
| 前 9 个标签 | | `Space 1` … `Space 9` |
| 内联提示 | `Space u h` | `Space u h` |
| 光标上一个 / 下一个位置 | `Ctrl-o` / `Ctrl-i` | 同样 |

Zed 的 `K` 在键位文件里写成 `shift-k`，按下去就是 Shift 加 k。

## 不用 Leader

| 键 | 动作 |
| --- | --- |
| `gd` / `gD` | 定义 / 声明 |
| `K` | 悬停文档 |
| `grr` | 引用 |
| `gra` | 代码动作。普通模式和可视模式都能用 |
| `grn` | 重命名 |
| `gri` | 实现 |
| `grt` | 类型定义 |
| `]d` / `[d` | 下一条 / 上一条诊断 |
| `]b` / `[b` | 下一个 / 上一个缓冲区 |
| `gf` | 打开光标下的路径 |
| `Ctrl-w f` | 在分屏里打开光标下的文件 |
| `Ctrl-h/j/k/l` | 左 / 下 / 上 / 右窗格 |
| `Alt-j` / `Alt-k` | 下移 / 上移行或选区。可视模式的 `J` 仍然是合并行 |
| 插入模式 `Ctrl-s` 或 `Ctrl-h` | 函数签名 |
| `Ctrl-y` | 接受补全。`Ctrl-n` / `Ctrl-p` 选择，`Ctrl-e` 关闭 |
| `s` / `S` | 打两个字符跳过去 / 按语法节点跳 |
| `gcc` / `gc` | 注释当前行 / 选区 |
| `gt` / `gT` | 下一个 / 上一个标签页 |
| `gi` | 回到上次插入的位置 |
| `Ctrl-o` / `Ctrl-i` | 跳转列表后退 / 前进。`Ctrl-i` 和 `Tab` 是同一键 |
| `gsa` / `gsd` / `gsr` | 加上 / 去掉 / 换掉成对符号 |
| `gS` | 把参数拆开或并回一行 |

`gr` 本身没有绑定。`gra`、`grn` 按下就生效。删掉一个字符再输入用 `cl`。

成对符号的例子：`gsaiw)` 给一个词加括号，`gsaiw"` 加引号，可视模式里 `gsa` 再按括号。`gsd)` 去掉括号，`gsr)` 换成别的。

## Leader

| 前缀 | 键 | 动作 | 两端 |
| --- | --- | --- | --- |
| 查找 | `Space Space` | 找文件 | 都有 |
| | `/` | 全文搜索 | 都有 |
| | `,` | 缓冲区；Zed 里是标签切换器 | 都有 |
| `f` 文件 | `ff` | 找文件 | 都有 |
| | `fb` | 已打开的缓冲；Zed 里是已打开的标签 | 都有 |
| | `f Tab` | 所有标签页 | Neovim |
| | `fg` | Git 跟踪的文件 | Neovim |
| | `fr` | 最近文件；Zed 里是已打开的标签 | 都有 |
| | `fp` | 最近项目 | 都有 |
| | `fc` | 这份 Neovim 配置 | Neovim |
| | `ft` | 终端 | 都有 |
| `s` 搜索 | `sg` | 全文搜索 | 都有 |
| | `sw` | 光标下的词 | 都有 |
| | `ss` | 当前文件的符号 | 都有 |
| | `sS` | 整个项目的符号 | Neovim |
| | `sc` | 搜 Neovim 命令 | Neovim |
| | `sk` | 搜键位 | Neovim |
| | `sh` | 帮助 | Neovim |
| | `sr` | 在项目里替换。光标下的词会填进搜索框，右边能预览 | Neovim |
| | `sR` | 恢复上一次搜索 | Neovim |
| | `st` / `sT` | 待办 / 待办里的 FIXME | Neovim |
| | `gs` | 切换 Git 分支 | Neovim |
| `e` | `e` | 项目树 | 都有 |
| `c` 代码 | `ca` | 代码动作 | 都有 |
| | `cr` | 重命名符号 | 都有 |
| | `cR` | 重命名文件 | Neovim |
| | `cd` | 当前行诊断；Zed 里是当前文件的诊断列表 | 都有 |
| | `cf` | 格式化 | 都有 |
| | `cw` | 去掉行尾空格 | Neovim |
| `g` Git | `gg` | Lazygit，仓库根。再按一次藏起 | Neovim |
| | `gG` | Lazygit，当前目录 | Neovim |
| | `gl` | Lazygit 日志 | Neovim |
| | `gd` | 改动块列表；Zed 里展开光标处的 diff | 都有 |
| | `gf` | 当前文件的历史，在 Lazygit 里打开 | Neovim |
| | `gb` | 这一行的 blame | 都有 |
| | `ghs` / `ghr` | 暂存 / 还原这个 hunk | Neovim |
| | `ghS` / `ghR` | 暂存 / 还原整个文件 | Neovim |
| | `ghu` | 撤销上一次暂存 | Neovim |
| | `ghp` | 预览 hunk | Neovim |
| | `ghd` / `ghD` | 和索引比 / 和上一提交比 | Neovim |
| | `ghB` | 开关行内 blame | Neovim |
| | `]h` / `[h` | 下一个 / 上一个 hunk | Neovim |
| `w` 窗口 | `w\|` | 左右分屏 | 都有 |
| | `w-` | 上下分屏 | 都有 |
| | `wd` | 关掉当前分屏；Zed 里关掉当前标签 | 都有 |
| | `wm` | 最大化 | 都有 |
| `<tab>` | `<tab>` | 新建标签页 | Neovim |
| | `]` / `[` | 下一个 / 上一个 | Neovim |
| | `d` | 关闭 | Neovim |
| `b` 缓冲 | `bb` | 切到上一个缓冲，和 `Ctrl-6` 相同 | Neovim |
| | `bd` | 关掉当前缓冲，窗格还在 | Neovim |
| | `bo` | 关掉其它缓冲 | Neovim |
| 数字 | `1`–`9` | 当前窗格里的前几个标签 | Zed |
| `u` 界面 | `uh` | 开关行内类型提示 | 都有 |
| | `us` / `uw` | 拼写 / 自动换行 | Neovim |
| | `ul` / `uL` | 行号 / 相对行号 | Neovim |
| | `ud` / `uc` | 诊断标记 / 隐藏标记 | Neovim |
| | `ug` / `uD` | 缩进参考线 / 淡化其他代码 | Neovim |
| | `uT` | 语法高亮 | Neovim |
| | `uf` / `uF` | 当前文件 / 全局的保存时格式化 | Neovim |
| `x` | `xx` / `xX` | 工作区 / 当前文件的诊断列表 | Neovim |
| | `xt` | 待办列表 | Neovim |
| | `xq` / `xl` | quickfix / location list | Neovim |
| `l` | `l` | 打开 Lazy | Neovim |

当前文件里搜索用 `/`，`n` / `N` 到下一处和上一处，光标保持在屏幕中间。普通模式 `Ctrl-c` 清掉搜索高亮。

项目树 `Space e` 里：`a` 新建（以 `/` 结尾是文件夹），`r` 改名，`d` 删除。`Tab` 多选后 `m` 移动、`c` 复制。

补全菜单自己弹出。保存会自动格式化。Rust 用 clippy 检查。语言服务器没起来时，`:LspRestart` 重启它，`:Mason` 查看安装。

## 留下的个人键

`Ctrl-d` / `Ctrl-u` / `n` 之后光标居中。可视模式粘贴时，原来复制的内容还留在寄存器里。`Space X` 给当前文件加上可执行权限。`Space r e` 重启 Neovim。`u` 撤销。Markdown 里的标题和任务键保持原样。

Zed 里另外留着 `Space c z` 居中布局，以及 `Space m P` 在旁边打开 Markdown 预览。
