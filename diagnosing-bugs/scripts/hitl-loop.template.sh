#!/usr/bin/env bash
# 需要人工参与的故障复现循环。
# 复制本文件，编辑下方步骤，然后运行。
# 智能体运行脚本，用户在自己的终端中按照提示操作。
#
# 用法
#   bash hitl-loop.template.sh
#
# 两个辅助函数
#   step "<instruction>"          → 显示操作说明，等待用户按回车键
#   capture VAR "<question>"      → 显示问题，将回答读入 VAR
#
# 最后，以 KEY=VALUE 格式输出采集到的值，供智能体解析。
#
# `capture` 会把采集到的值回显到终端，智能体可以读取这些值。
# 因此只用它记录观察结果，登录操作用 `step` 交给用户完成。

set -euo pipefail

step() {
  printf '\n>>> %s\n' "$1"
  read -r -p "    [完成后按回车键] " _
}

capture() {
  local var="$1" question="$2" answer
  printf '\n>>> %s\n' "$question"
  read -r -p "    > " answer
  printf -v "$var" '%s' "$answer"
}

# --- 编辑下方内容 ---------------------------------------------------------

step "打开 http://localhost:3000 上的应用并登录。"

capture ERRORED "点击“导出”（Export）按钮。是否报错？(y/n)"

capture ERROR_MSG "粘贴错误消息（如果没有，请输入 'none'）："

# --- 编辑上方内容 ---------------------------------------------------------

printf '\n--- Captured ---\n'
printf 'ERRORED=%s\n' "$ERRORED"
printf 'ERROR_MSG=%s\n' "$ERROR_MSG"
