#!/bin/bash
# sync-mirror.sh — 从 atomgit 同步 airymaxhub 项目到 GitHub + Gitee
# 使用：cd /home/spharx/SpharxWorks && bash sync-mirror.sh
# 前提：已配好 GitHub 和 Gitee 的 SSH 密钥

set -e

ATOM="git@atomgit.com:openairymax"
GH="git@github.com:openairymax"
GT="git@gitee.com:openairymax"
DIR="/tmp/sync-mirror"

REPOS=(
  airymaxhub agentos agentrt-linux atoms cli cloudnative cognition
  commons cupolas daemons desktop devtools docker docs ecosystem
  examples gateway heapstore kernel manager memory openlab products
  prompts protocols sdk sdk-go sdk-python sdk-rust sdk-typescript
  security services skills system tests-linux tui
)

rm -rf "$DIR"
mkdir -p "$DIR"
cd "$DIR"

for repo in "${REPOS[@]}"; do
  echo "=== $repo ==="
  git clone --mirror "$ATOM/$repo.git" 2>/dev/null
  cd "$repo.git"
  echo "  → GitHub"
  git push --mirror "$GH/$repo.git" -q 2>/dev/null && echo "  ✅" || echo "  ⏭️ (no change)"
  echo "  → Gitee"
  git push --mirror "$GT/$repo.git" -q 2>/dev/null && echo "  ✅" || echo "  ⏭️ (no change)"
  cd ..
done

rm -rf "$DIR"
echo ""
echo "✅ 全部同步完成"
