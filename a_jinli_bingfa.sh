#!/usr/bin/env bash
# new Env('BBK-锦鲤并发助力版');
# export JD_LOG_XYZ_TOKEN="从机器人获取的token"
# export KOIS_PINS="第1个要助力的pin&第2个要助力的pin" # 英文'&'分隔
# export Proxy_Url="代理网址 例如：星空、熊猫 生成选择txt 一次一个"
# export AUTO_OPEN_JINLI_READPACKET="true" # 助力满自动开红包，默认不开
# export JINLI_REDPACKET_IDS="要助力的红包ID&要助力的红包ID" # 英文'&'分隔，设置了此变量就直接助力,不获取助力码了
# export JINLI_BINGFA="true" #锦鲤并发版任务默认不执行，启用需设置环境变量
# export JINLI_BAN_PINS="123&456" #锦鲤助力时这里指定的pin将不助力(黑名单)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMON_SCRIPT="$SCRIPT_DIR/bbk_common.sh"

if [[ ! -f "$COMMON_SCRIPT" ]]; then
  echo "缺少依赖文件: $COMMON_SCRIPT" >&2
  exit 1
fi

source "$COMMON_SCRIPT"

main() {
  bbk_execute_task "$SCRIPT_DIR" "jinli_bingfa" "$@"
}

main "$@"
