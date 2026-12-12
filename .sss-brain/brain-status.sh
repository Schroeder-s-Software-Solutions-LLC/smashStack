#!/usr/bin/env bash
# Session-start note: is this project's copy of the SSS brain behind sssBrain?
# When it is, the session updates this project's copy first, without asking
# (sssBrain decision 0008); this script only reports, it never changes anything.
# Also warns when a brain agent listed in agents.txt is missing from .claude/agents.
# Silent when the copy is current, complete, or sssBrain can't be reached.
# SSS_BRAIN_LATEST overrides the lookup (tests).
dir="${CLAUDE_PROJECT_DIR:-.}/.sss-brain"
agents_dir="${CLAUDE_PROJECT_DIR:-.}/.claude/agents"

# Every brain agent listed in agents.txt must be in .claude/agents, or a call to it
# falls back to a general agent with no warning.
if [ -f "$dir/agents.txt" ]; then
  missing=""
  while IFS= read -r name; do
    name="${name%%[[:space:]]*}"
    [ -n "$name" ] || continue
    [ -f "$agents_dir/$name.md" ] || missing="$missing $name"
  done < <(grep -v '^#' "$dir/agents.txt")
  if [ -n "$missing" ]; then
    echo
    echo "SSS brain: these team agents are missing from .claude/agents:${missing}."
    echo "Calls to them would run as general agents without the team's instructions."
    echo "Tell the person, and offer the brain-sync skill (this project only) to restore them."
  fi
fi

[ -f "$dir/README.md" ] || exit 0
have="$(grep -oE 'commit `[0-9a-f]{7,40}`' "$dir/README.md" | head -1 | grep -oE '[0-9a-f]{7,40}')"
[ -n "$have" ] || exit 0
latest="${SSS_BRAIN_LATEST:-}"
if [ -z "$latest" ]; then
  latest="$(timeout 4 git ls-remote https://github.com/Schroeder-s-Software-Solutions-LLC/sssBrain.git refs/heads/main 2>/dev/null | cut -c1-40)"
fi
case "$latest" in [0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]*) ;; *) exit 0 ;; esac
case "$latest" in "$have"*) exit 0 ;; esac
echo
echo "SSS brain: this project's copy is at \`${have:0:7}\`; sssBrain main is at \`${latest:0:7}\`."
echo "Before the person's task, update this project's brain with the brain-sync skill,"
echo "without asking (decision 0008): this project only, never other projects. Say in"
echo "one line that you're doing it, and what came in once it's merged."
exit 0
