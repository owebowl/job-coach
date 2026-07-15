#!/usr/bin/env bash
# 安装 job-coach skill 到 Claude Code 个人技能目录
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skill/job-coach"
DEST="${HOME}/.claude/skills/job-coach"

if [ ! -f "${SRC}/SKILL.md" ]; then
  echo "错误：找不到 ${SRC}/SKILL.md，请在仓库根目录运行本脚本。" >&2
  exit 1
fi

if [ -d "${DEST}" ]; then
  echo "检测到已安装的 job-coach，将覆盖升级（你的资料包不受影响）。"
  rm -rf "${DEST}"
fi

mkdir -p "${HOME}/.claude/skills"
cp -r "${SRC}" "${DEST}"

echo "✅ 已安装到 ${DEST}"
echo "新开一个 Claude Code 会话，直接说你的求职困境即可，例如："
echo "  「我下个月要面试，很慌，不知道从哪开始」"
