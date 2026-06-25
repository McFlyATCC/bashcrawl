#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
WORK=$(mktemp -d "${TMPDIR:-/tmp}/bashcrawl-qa.XXXXXX")
trap 'rm -rf "$WORK"' EXIT

fail() {
    echo "FAIL: $*" >&2
    exit 1
}

copy_game() {
    rm -rf "$WORK/bashcrawl"
    mkdir -p "$WORK/bashcrawl"
    tar -C "$ROOT" --exclude .git -cf - . | tar -C "$WORK/bashcrawl" -xf -
}

create_fakebin() {
    fakebin="$WORK/fakebin"
    rm -rf "$fakebin"
    mkdir -p "$fakebin"

    cat > "$fakebin/ln" <<'EOF'
#!/usr/bin/env bash
sleep 0.2
exec /bin/ln "$@"
EOF

    cat > "$fakebin/sleep" <<'EOF'
#!/usr/bin/env bash
if [ "${1:-}" = "0.1" ]; then
    exit 0
fi
exec /bin/sleep "$@"
EOF

    chmod +x "$fakebin/ln" "$fakebin/sleep"
}

test_portal_command_resolves_before_chapel_reveal() {
    copy_game
    cd "$WORK/bashcrawl/entrance/cellar/armoury/chamber"

    output=$(printf 'y\n' | ./spell)
    command=$(printf '%s\n' "$output" | grep -E '^ln -[A-Za-z]+ .+ portal$' | tail -1)
    [ -n "$command" ] || fail "spell did not print a portal creation command"

    eval "$command"
    [ -L portal ] || fail "portal was not created as a symlink"
    [ -d portal ] || fail "portal symlink target does not resolve"

    cd portal
    [ -x monster ] || fail "portal did not lead to the aviary hall"
}

test_button_door_is_available_when_script_returns() {
    copy_game
    create_fakebin

    cd "$WORK/bashcrawl/entrance/.rift/spire/mezzanine"
    rm -f door

    printf 'y\n' | PATH="$fakebin:$PATH" ./button > "$WORK/button.out"
    grep -q "doors slide open" "$WORK/button.out" || fail "button did not open the door"
    [ -L door ] || fail "door symlink was not available when button returned"
    [ -d door ] || fail "door symlink target does not resolve"

    cd door
    [ -x display ] || fail "door did not lead to the elevator"
}

test_display_door_is_available_when_script_returns() {
    copy_game
    create_fakebin

    cd "$WORK/bashcrawl/entrance/.rift/spire/mezzanine/.elevator"
    rm -f door
    echo UP > .direction

    PATH="$fakebin:$PATH" ./display > "$WORK/display-up.out"
    grep -q "doors slide open" "$WORK/display-up.out" || fail "display did not open the upper door"
    [ -L door ] || fail "upper elevator door symlink was not available when display returned"
    [ "$(readlink door)" = ".satellite" ] || fail "upper elevator door pointed at the wrong target"
    cd door
    [ -f notebook ] || fail "upper elevator door did not lead to the satellite"

    cd "$WORK/bashcrawl/entrance/.rift/spire/mezzanine/.elevator"
    rm -f door
    echo DOWN > .direction

    PATH="$fakebin:$PATH" ./display > "$WORK/display-down.out"
    grep -q "doors slide open" "$WORK/display-down.out" || fail "display did not open the lower door"
    [ -L door ] || fail "lower elevator door symlink was not available when display returned"
    [ "$(readlink door)" = ".." ] || fail "lower elevator door pointed at the wrong target"
    cd door
    [ -x button ] || fail "lower elevator door did not lead to the mezzanine"
}

test_scriptorium_optional_boss_flow() {
    copy_game

    cd "$WORK/bashcrawl/entrance"
    [ -d .scriptorium ] || fail "hidden Scriptorium branch is missing"
    [ ! -e scriptorium ] || fail "Scriptorium should start hidden"

    cd cellar
    export I=
    ./treasure > "$WORK/cellar-treasure.out"

    cd "$WORK/bashcrawl/entrance"
    [ -d scriptorium ] || fail "Scriptorium was not revealed with the other hidden branches"

    cd scriptorium/catalog
    grep -i silence ledger > "$WORK/silence-lines.out"
    sort ledger | uniq > "$WORK/unique-ledger.out"
    [ "$(wc -l < "$WORK/silence-lines.out" | tr -d ' ')" -ge 1 ] || fail "ledger did not include the boss weakness clue"
    grep -qi "silence" "$WORK/unique-ledger.out" || fail "filter commands did not expose the weakness"

    cd ../seal
    [ ! -x ward ] || fail "ward should start non-executable"
    chmod +x ward
    ./ward > "$WORK/ward.out"
    [ -f ../.warded ] || fail "ward did not mark the Scriptorium as warded"

    cd ../stacks
    export I=sword,amulet,
    export HP=20
    printf 'silence\n' | ./archivist > "$WORK/archivist.out"
    [ -f .archivist-defeated ] || fail "Archivist boss was not defeated"
    [ -x archive-medal ] || fail "Archivist did not create the reward script"
}

test_portal_command_resolves_before_chapel_reveal
test_button_door_is_available_when_script_returns
test_display_door_is_available_when_script_returns
test_scriptorium_optional_boss_flow

echo "qa-game-flow ok"
