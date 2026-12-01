# 1 mac系统的推荐软件

## 1.1 系统配置
- `karabiner`     : 快捷键自定义，配合罗技K380（其他则需要自己适配快捷键定义），**以贴近Windows体验**
- `hammerspoon`   : lua编程式系统快捷键定义，<https://github.com/kongdd/config-hammerspoon>

- `snipaste`      : 截图、贴图工具（多系统适配）
- `Maccy`         : 类似于win+v历史粘贴板
- `Rectangle`     : 窗口快捷键定义，**以贴近Windows体验**
- `BetterDisplay` : 显示器色彩校准，以及高分辨显示器150%缩放
- `sumatrapdf`    : 经典pdf软件（占用资源极小），无文件锁定（绘图的时候不需要先关闭再打开，调图时非常高效），需自行编译安装<https://github.com/sumatrapdfreader/sumatrapdf>
- `skim`          : pdf软件，弥补sumatrapdf打印功能缺失
- `Office全家桶`    : <https://github.com/alsyundawy/Microsoft-Office-For-MacOS>
- `Windows app`   : 远程Windows
- `rustdesk`      : 被远程
- `智谱autoglm`    : 语音输入法

## 1.2 编程必备
- `kitty`         : 支持显示image的终端，可在pi中贴图、显示图
- `herdr`
- `zed`,`vscode`, `sublime-merge`

k380键盘需配合<https://github.com/kongdd/k380_fn.rs>使用。

## 1.3 Remote IDE

- `code-server`
- `px0`

```bash
chrome://net-internals/#hsts
```
在 Delete domain security policies 输入`ecohydro.top`，这样http网址可以在chrome中打开

## 1.4 手机远程

- `termius`: +ssh，手机远程电脑（需要有网络知识基础，ip互通）；
- `rathole`: ip打洞，需要有一个具有公网ip的云服务器；

# 2 安装方式
能通过命令安装的软件

```bash
brew install kitty kerdr git sublime-merge
```

# 3 如何使用本repo的配置

```bash
git clone https://github.com/kongdd/mac-config ~/.config
```
