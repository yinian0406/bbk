#!/usr/bin/env bash
# new Env('BBK-平行时空助力');
# export JD_LOG_XYZ_TOKEN="从机器人获取的token"
# export Proxy_Url="代理网址 例如：星空、熊猫 生成选择txt 一次一个"
# export PXSK_HELP_PINS="jd_xxx" #获取指定pin的助力码并助力

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMON_SCRIPT="$SCRIPT_DIR/bbk_common.sh"

if [[ ! -f "$COMMON_SCRIPT" ]]; then
  echo "缺少依赖文件: $COMMON_SCRIPT" >&2
  exit 1
fi

source "$COMMON_SCRIPT"

main() {
  bbk_execute_task "$SCRIPT_DIR" "pingxingshikong_help" "$@"
}

main "$@"
