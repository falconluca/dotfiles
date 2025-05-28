# dotfiles

## 切换默认 Shell 为新版 Bash

macOS 自带的 bash 太老了，先换成 Homebrew 的新版：

```bash
# 安装 bash（通过 Homebrew）
brew install bash

# 将新 bash 添加到合法 shell 列表中
sudo nano /etc/shells
```

在文件末尾添加这一行：

```bash
/opt/homebrew/bin/bash
```

然后执行：

```bash
# 设置为默认 shell
chsh -s /opt/homebrew/bin/bash

# 验证是否切换成功
echo $SHELL
# 应该输出：/opt/homebrew/bin/bash
```

## 配置 dotfiles

```bash
# 回到主目录
cd ~

# 克隆 dotfiles 仓库
git clone https://github.com/falconluca/dotfiles.git

cp dotfiles/.bashrc.private.template ~/.bashrc.private

# 创建符号链接（软连接）
ln -s dotfiles/.bashrc.private ~/.bashrc.private
ln -s dotfiles/.bashrc ~/.bashrc
```

## 验证是否生效

```bash
# 重启终端或手动加载配置
source ~/.bashrc
```
