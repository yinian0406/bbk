#!/usr/bin/env bash
# new Env('BBK-挖宝并发助力版');
# export JD_LOG_XYZ_TOKEN="从机器人获取的token"
# export Proxy_Url="代理网址 例如：星空、熊猫 生成选择txt 一次一个"
# export WABAO_SUSSCESS_COUNT="111" #挖宝助力次数限制，助力111次
# export WABAO_BINGFA="true" #挖宝并发版任务默认不执行，启用需设置环境变量
# export WABAO_BAN_PINS="123&456" #挖宝助力时这里指定的pin将不助力(黑名单)
# 需要`wabaolist.txt`，存放需要助力的URL,一行一个

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMON_SCRIPT="$SCRIPT_DIR/bbk_common.sh"

if [[ ! -f "$COMMON_SCRIPT" ]]; then
  echo "缺少依赖文件: $COMMON_SCRIPT" >&2
  exit 1
fi

source "$COMMON_SCRIPT"

main() {
  bbk_execute_task "$SCRIPT_DIR" "wabao_bingfa" "$@"
}

main "$@"
