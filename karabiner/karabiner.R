#!/usr/bin/env -S arf -f
## MAC Karabiner-Elements Configs
source("~/.config/karabiner/main_pkgs.R")

windows <- app("com.microsoft.rdc.macos")
not_windows <- app("com.microsoft.rdc.macos", TRUE)

editors <- app(c("com.microsoft.VSCode", "dev.zed.Zed"))

# 专用规则优先于通用规则，避免右侧按键被提前匹配。
rules <- list(
  rule(
    "select to file home/end (k380/editors)",
    maps(
      c(
        "command+right_command" = "left_command+home", # home: mac
        "control+right_command" = "left_command+home", # home: win -> mac
        "command+right_option" = "left_command+end", # end : mac, k380 `right_ctrl` is `right_option`
        "control+right_control" = "left_command+end" # end : win -> mac
      ),
      cond = list(k380, editors),
      optional = c("caps_lock", "shift")
    )
  ),
  rule(
    "所有设备：右 Command → Home，右 Option → End",
    maps(
      c(
        # "right_control" = "right_command+left_arrow", #? 远程调试 win -> mac
        "right_command" = "home",
        "right_option" = "end"
      ),
      optional = "any"
    )
  ),
  rule(
    "所有键盘：F7 → Option+S（排除 Windows App）",
    maps(
      c("f7" = "left_option+s"),
      cond = list(not_windows),
      optional = c("fn", "caps_lock")
    )
  ),
  rule(
    "K380 / Excel：Ctrl+Enter → Ctrl+Option+Enter",
    list(
      remap(
        "left_command+return_or_enter", "left_control+left_option+return_or_enter",
        cond = list(app("com.microsoft.Excel"), k380)
      )
    )
  ),
  rule(
    "K380 / Word：Command+←/→ 翻页，Command+↑/↓ 到文档首尾",
    maps(
      c(
        "control+left_arrow" = "left_command+page_up",
        "control+right_arrow" = "left_command+page_down",
        "control+up_arrow" = "left_command+home",
        "control+down_arrow" = "left_command+end"
      ),
      cond = list(app("com.microsoft.Word"), k380)
    )
  ),
  rule(
    "K380：Windows App 左 Command → Alt、左 Option → Win，左 Ctrl 不变", # windows app passed
    maps(
      c("left_command" = "left_option", "left_option" = "left_command"),
      cond = list(k380, windows),
      optional = "any"
    )
  ),
  rule(
    "K380：左 Ctrl ↔ Command（排除 Windows App）",
    maps(
      c("left_control" = "left_command", "left_command" = "left_control"),
      cond = list(k380, not_windows),
      optional = "any"
    )
  )
)

config_file <- path.expand("~/.config/karabiner/karabiner.json")
build_karabiner(rules, output = config_file)
