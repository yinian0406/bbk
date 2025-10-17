#!/usr/bin/env bash

bbk_to_lower() {
  local input="$1"
  printf '%s' "$input" | tr '[:upper:]' '[:lower:]'
}

bbk_arch_from_machine() {
  local machine
  machine=$(bbk_to_lower "$1")
  case "$machine" in
    x86_64|amd64)
      echo "linux-amd64"
      ;;
    i386|i486|i586|i686|x86)
      echo "linux-386"
      ;;
    armv5tel|armv5tejl|armv6|armv6l|armv7|armv7l|armv7hf|armv8l|armhf|arm)
      echo "linux-arm"
      ;;
    aarch64|arm64)
      echo "linux-arm64"
      ;;
    *)
      return 1
      ;;
  esac
}

bbk_normalize_directory() {
  local path="$1"
  local base="$2"

  if [[ -z "$path" ]]; then
    return 1
  fi

  if [[ "$path" = /* ]]; then
    printf '%s' "$path"
    return 0
  fi

  if [[ -z "$base" ]]; then
    base="$PWD"
  fi

  (
    cd "$base" 2>/dev/null && cd "$path" 2>/dev/null && pwd
  )
}

bbk_find_binary() {
  local arch="$1"
  local script_dir="$2"
  local -a candidates=()
  local normalized_dir

  if [[ -n "${BBK_DIR:-}" ]]; then
    if normalized_dir=$(bbk_normalize_directory "$BBK_DIR" "$script_dir"); then
      candidates+=("$normalized_dir")
    else
      echo "警告: BBK_DIR=$BBK_DIR 不存在或不可访问" >&2
    fi
  fi

  candidates+=("$script_dir/BBK" "$script_dir")

  if [[ "$PWD" != "$script_dir" ]]; then
    candidates+=("$PWD/BBK" "$PWD")
  fi

  local path
  for path in "${candidates[@]}"; do
    [[ -n "$path" ]] || continue
    if [[ -d "$path" ]]; then
      local candidate="$path/$arch.bbk"
      if [[ -f "$candidate" ]]; then
        printf '%s' "$candidate"
        return 0
      fi
    fi
  done

  return 1
}

bbk_run_binary() {
  local binary="$1"
  shift
  chmod +x -- "$binary"
  "$binary" "$@"
}

bbk_execute_task() {
  local script_dir="$1"
  local task="$2"
  shift 2

  local machine
  machine=$(uname -m 2>/dev/null || echo "")
  if [[ -z "$machine" ]]; then
    echo "无法检测系统架构" >&2
    return 1
  fi

  local arch
  if ! arch=$(bbk_arch_from_machine "$machine"); then
    echo "不支持的架构: $machine" >&2
    return 1
  fi

  printf '检测到架构: %s，匹配二进制: %s\n' "$machine" "$arch"

  local binary
  if ! binary=$(bbk_find_binary "$arch" "$script_dir"); then
    echo "未找到 ${arch}.bbk，可将二进制文件放置在以下目录之一: " >&2
    if [[ -n "${BBK_DIR:-}" ]]; then
      printf '  - %s\n' "$BBK_DIR" >&2
    fi
    printf '  - %s/BBK\n' "$script_dir" >&2
    printf '  - %s\n' "$script_dir" >&2
    if [[ "$PWD" != "$script_dir" ]]; then
      printf '  - %s/BBK\n' "$PWD" >&2
      printf '  - %s\n' "$PWD" >&2
    fi
    return 1
  fi

  printf '执行: %s -t %s' "$binary" "$task"
  local arg
  for arg in "$@"; do
    printf ' %q' "$arg"
  done
  printf '\n'

  bbk_run_binary "$binary" -t "$task" "$@"
}
