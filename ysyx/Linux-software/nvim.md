# replace
```
:%s/WORKDIR/WORK_DIR/g
```

| **参数**       | **说明**                                                         |     |
| ------------ | -------------------------------------------------------------- | --- |
| `%`          | 代表对**整个文件（整篇文档）**的每一行进行操作                                      |     |
| `s`          | `substitute`（替换）命令                                             |     |
| `/WORKDIR/`  | 查找的目标字符串                                                       |     |
| `/WORK_DIR/` | 替换后的新字符串                                                       |     |
| `g`          | `global` 标志，表示如果**一行中有多个** `WORKDIR`，全部都替换（如果不加 `g`，每行只会替换第一个） |     |
|              |                                                                |     |

```
I flag note that we do not ignore the uppercase/lowcase
```



| 范围写法    | 含义                                                                                                                                                                                                                                                                                                             |
| ------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `%`     | **整个文件**（所有行）[](https://raw.githubusercontent.com/practicalli/neovim/main/docs/using-neovim/search-replace/substitute.md#1)[](https://raw.githubusercontent.com/armourinfosec/Linux-Administration-and-Server-Hardening/refs/heads/main/Text-Editors/Search-and-Replace-in-Vim.md#1)                           |
| `1,10`  | 第 1 行到第 10 行（含边界）[](https://raw.githubusercontent.com/armourinfosec/Linux-Administration-and-Server-Hardening/refs/heads/main/Text-Editors/Search-and-Replace-in-Vim.md#1)[](https://stackoverflow.com/revisions/f8652650-607e-4b26-ad7d-66b26ea2d7c2/view-source)                                             |
| `.`     | **当前行**（光标所在行）[](https://raw.githubusercontent.com/armourinfosec/Linux-Administration-and-Server-Hardening/refs/heads/main/Text-Editors/Search-and-Replace-in-Vim.md#1)[](https://linuxhandbook.com/find-replace-vim/)                                                                                         |
| `$`     | **最后一行**[](https://raw.githubusercontent.com/practicalli/neovim/main/docs/using-neovim/search-replace/substitute.md#1)[](https://raw.githubusercontent.com/armourinfosec/Linux-Administration-and-Server-Hardening/refs/heads/main/Text-Editors/Search-and-Replace-in-Vim.md#1)                                |
| `.,$`   | 从当前行到文件末尾[](https://raw.githubusercontent.com/practicalli/neovim/main/docs/using-neovim/search-replace/substitute.md#1)[](https://raw.githubusercontent.com/armourinfosec/Linux-Administration-and-Server-Hardening/refs/heads/main/Text-Editors/Search-and-Replace-in-Vim.md#1)                               |
| `.,+5`  | 当前行及其后 5 行（共 6 行）[](https://raw.githubusercontent.com/armourinfosec/Linux-Administration-and-Server-Hardening/refs/heads/main/Text-Editors/Search-and-Replace-in-Vim.md#1)[](https://github.com/armourinfosec/Linux-Administration-and-Server-Hardening/blob/main/Text-Editors/Search-and-Replace-in-Vim.md#1) |
| `'a,'b` | 从标记 `a` 到标记 `b`[](https://raw.githubusercontent.com/armourinfosec/Linux-Administration-and-Server-Hardening/refs/heads/main/Text-Editors/Search-and-Replace-in-Vim.md#1)                                                                                                                                       |
| `'<,'>` | **可视模式**下选中的行（选中后按 `:` 会自动填入）                                                                                                                                                                                                                                                                                  |
# readonly mode
```
when i buiding npc i need NEMU as a ref
and i just want to read the code of nemu, and 
"nvim -M" guarantees that files coundnt change
```