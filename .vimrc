"高亮查找结果
set hlsearch
"tab字符占据的列数, 默认是8列
set tabstop=4
"新行缩进与上一行相同的列数
set autoindent

" 关闭 Vi 兼容模式，启用 Vim 增强功能
set nocompatible

" 让退格键更正常：可删除缩进、换行、插入前字符
set backspace=indent,eol,start

" 设置 Vim 内部编码为 UTF-8
set encoding=utf-8

" 打开文件时按顺序尝试这些编码，减少中文乱码
set fileencodings=utf-8,gbk,latin1

" 开启语法高亮
syntax on

" 显示行号
set number

" 显示光标位置，如行号和列号
set ruler

" 显示正在输入的命令
set showcmd

" 开启命令行补全菜单
set wildmenu
