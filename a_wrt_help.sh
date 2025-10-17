#!/usr/bin/env bash
# new Env('BBK-万人团助力');
# export JD_LOG_XYZ_TOKEN="从机器人获取的token"
# export Proxy_Url="代理网址 例如：星空、熊猫 生成选择txt 一次一个"
# export WANRENTUAN_HELP_PINS="jd_xxx&jd_xxx" ## 指定要被助力的pin
# 另外 也可在a_wrt_help.sh同目录下创建 wanrentuan_list.txt ，存放需要助力的URL(口令解析出来的地址),一行一个 也可以助力，如果配置WANRENTUAN_HELP_PINS变量则优先使用
# 入口：京东首页-京东农场-水滴任务-找到农特产任务进去

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMON_SCRIPT="$SCRIPT_DIR/bbk_common.sh"

if [[ ! -f "$COMMON_SCRIPT" ]]; then
  echo "缺少依赖文件: $COMMON_SCRIPT" >&2
  exit 1
fi

source "$COMMON_SCRIPT"

main() {
  bbk_execute_task "$SCRIPT_DIR" "wanrentuan_help" "$@"
}

main "$@"
