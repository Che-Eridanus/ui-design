#!/bin/sh
set -eu

fail() {
    printf 'ui-design: %s\n' "$1" >&2
    exit 1
}

exists() {
    [ -e "$1" ] || [ -L "$1" ]
}

check_tree() {
    root=$1
    shift
    for dir in "$root" "$root/agents" "$root/references"; do
        [ ! -L "$dir" ] && [ -d "$dir" ] || fail "Expected a real directory at $dir"
    done
    for file do
        path=$root/$file
        [ ! -L "$path" ] && [ -f "$path" ] && [ -s "$path" ] ||
            fail "Expected a non-empty regular file at $path"
    done
}

[ "$#" -eq 0 ] || fail "Usage: sh install.sh"
case ${HOME:-} in
    /*) ;;
    *) fail "HOME must be an absolute path." ;;
esac

src=$(CDPATH= cd -P "$(dirname "$0")" && pwd)/ui-design
skills=$HOME/.agents/skills
target=$skills/ui-design
legacy=$HOME/.codex/skills/ui-design
set -- SKILL.md agents/openai.yaml \
    references/content-integrity.md references/coverage.md references/design-to-code.md \
    references/first-use.md references/interaction-checks.md references/platform-guides.md \
    references/review-delivery.md references/session-continuity.md \
    references/systems.md references/visual-checks.md references/visual-quality.md

check_tree "$src" "$@"
exists "$legacy" && fail "Another installation exists at $legacy"
for dir in "$HOME/.agents" "$skills"; do
    [ ! -L "$dir" ] || fail "Refusing to install through symlink $dir"
done

status="Already installed"
if ! exists "$target"; then
    mkdir -p "$skills"
    stage=$(mktemp -d "$skills/.ui-design.XXXXXXXX")
    trap 'rm -rf "$stage"' 0
    trap 'exit 1' HUP INT TERM
    mkdir -p "$stage/ui-design/agents" "$stage/ui-design/references"
    for file do
        cp "$src/$file" "$stage/ui-design/$file"
    done

    # Move into the parent so concurrent installs cannot nest ui-design directories.
    mv -n "$stage/ui-design" "$skills/" || exists "$target" || fail "Cannot install at $target"
    if [ ! -d "$stage/ui-design" ]; then
        status=Installed
    fi
fi

check_tree "$target" "$@"
for file do
    cmp -s "$src/$file" "$target/$file" || fail "Existing file differs at $target/$file"
done
# Count the root and its two subdirectories as well as the required files.
entries=$(cd "$target" && find . -print)
[ "$(printf '%s\n' "$entries" | wc -l)" -eq "$(($# + 3))" ] ||
    fail "Unexpected files or directories at $target"
printf '%s at %s\n' "$status" "$target"
