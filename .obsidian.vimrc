" ==============================================================================
"                    Obsidian .obsidian.vimrc 精简适配版
" ==============================================================================

" --- 剪贴板与基础设置 ---
" 同步系统剪贴板（复制/粘贴直接对接系统）
set clipboard=unnamed

" --- 按键禁用与强制映射 ---
" 禁用宏录制模式（Record 模式），防止误触按到 q 开始录制
nmap q <Nop>

" 禁用方向键，强制使用 hjkl
unmap <Left>
unmap <Right>
unmap <Up>
unmap <Down>
nmap <Left>  :obcommand noop
nmap <Right> :obcommand noop
nmap <Up>    :obcommand noop
nmap <Down>  :obcommand noop

imap <Left>  <Esc>
imap <Right> <Esc>
imap <Up>    <Esc>
imap <Down>  <Esc>

" --- 模式快速切换与按键微调 ---
" 快速退出编辑模式回到 Normal 模式
imap jj <Esc>
imap jk <Esc>
imap kj <Esc>

" H 和 L 快速跳转到行首和行尾
nmap H ^
nmap L $

" 大范围翻页 (J/K 代替 Ctrl+d / Ctrl+u)
nmap J <C-d>
nmap K <C-u>
vmap J <C-d>
vmap K <C-u>

" 搜索结果跳转并居中
nmap n nzz
nmap N Nzz

" --- Leader 键与搜索 ---
" 取消默认空格映射，将空格设为 Leader 键
unmap <Space>

" 空格 + Enter：清除搜索高亮
exmap nohl obcommand editor:clear-search-highlight
nmap <Space><CR> :nohl<CR>

" --- Obsidian 专属扩展：界面与文件操作映射 ---
" 保存与关闭当前标签页
exmap saveVault obcommand workspace:save-file
nmap W :saveVault<CR>

exmap closeTab obcommand workspace:close
nmap Q :closeTab<CR>

" 智能折行上下移动（Obsidian 中建议开启，按视觉行移动）
nmap j gj
nmap k gk

" ==============================================================================
"                                  配置结束
" ==============================================================================