#!/usr/bin/env bash
# new Env('BBK-刹车');

set -euo pipefail

readonly BBK_PROCESSES=(
  "linux-386.bbk"
  "linux-amd64.bbk"
  "linux-arm64.bbk"
  "linux-arm.bbk"
)

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

list_pids() {
  local target="$1"
  if command_exists pgrep; then
    pgrep -f -- "$target" 2>/dev/null || true
  else
    ps -eo pid=,args= | awk -v name="$target" 'index($0, name) {print $1}'
  fi
}

terminate_process() {
  local name="$1"
  local -a pids=()

  while IFS= read -r pid; do
    [[ -n "$pid" ]] && pids+=("$pid")
  done < <(list_pids "$name")

  if ((${#pids[@]} == 0)); then
    echo "$name 未运行"
    return 0
  fi

  printf '检测到 %s 进程: %s\n' "$name" "${pids[*]}"

  local pid
  for pid in "${pids[@]}"; do
    if kill "$pid" 2>/dev/null; then
      printf '已发送 SIGTERM -> %s\n' "$pid"
    fi
  done

  sleep 1

  local -a remaining=()
  while IFS= read -r pid; do
    [[ -n "$pid" ]] && remaining+=("$pid")
  done < <(list_pids "$name")

  if ((${#remaining[@]} == 0)); then
    echo "$name 已停止"
    return 0
  fi

  echo "$name 仍在运行，发送 SIGKILL"
  for pid in "${remaining[@]}"; do
    kill -9 "$pid" 2>/dev/null || true
  done
}

main() {
  local -a targets=()
  if (($# > 0)); then
    targets=("$@")
  else
    targets=("${BBK_PROCESSES[@]}")
  fi

  local name
  for name in "${targets[@]}"; do
    terminate_process "$name"
  done
}

main "$@"
