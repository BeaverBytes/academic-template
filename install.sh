#!/usr/bin/env bash
# Install the academic Typst template into the local package namespace.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
MANIFEST="$SCRIPT_DIR/typst.toml"

fail() {
  printf 'Error: %s\n' "$1" >&2
  exit 1
}

# Read the package name and version from the manifest.
package_field() {
  awk -v field="$1" '
    /^\[package\][[:space:]]*$/ { in_package = 1; next }
    /^\[/ { in_package = 0 }
    in_package && $0 ~ "^[[:space:]]*" field "[[:space:]]*=" {
      sub(/^[^=]*=[[:space:]]*"/, "")
      sub(/".*$/, "")
      print
      exit
    }
  ' "$MANIFEST"
}

[[ -f "$MANIFEST" ]] || fail "typst.toml not found next to install.sh."
for item in template vendor starter; do
  [[ -d "$SCRIPT_DIR/$item" ]] || fail "Required directory missing: $item/"
done
[[ -f "$SCRIPT_DIR/starter/main.typ" ]] || fail "Missing starter/main.typ."
[[ -f "$SCRIPT_DIR/starter/project.typ" ]] || fail "Missing starter/project.typ."

PACKAGE_NAME="$(package_field name)"
PACKAGE_VERSION="$(package_field version)"
[[ "$PACKAGE_NAME" =~ ^[a-z0-9][a-z0-9-]*$ ]] || fail "Invalid package name in typst.toml."
[[ "$PACKAGE_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+([-.][a-zA-Z0-9.-]+)?$ ]] || fail "Invalid package version in typst.toml."

# Respect a custom Typst package path; otherwise use the OS default.
if [[ -n "${TYPST_PACKAGE_PATH:-}" ]]; then
  PACKAGE_ROOT="$TYPST_PACKAGE_PATH"
elif [[ "$(uname -s)" == "Darwin" ]]; then
  PACKAGE_ROOT="$HOME/Library/Application Support/typst/packages"
else
  PACKAGE_ROOT="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages"
fi
PACKAGE_PARENT="$PACKAGE_ROOT/local/$PACKAGE_NAME"
TARGET="$PACKAGE_PARENT/$PACKAGE_VERSION"
mkdir -p -- "$PACKAGE_PARENT"

# Refuse to replace an unknown directory or a symlink.
if [[ -L "$TARGET" ]]; then
  fail "Target is a symbolic link: $TARGET"
fi
if [[ -e "$TARGET" && ! -f "$TARGET/typst.toml" ]]; then
  fail "Target exists but is not a recognizable Typst package: $TARGET"
fi

# Stage a complete package before replacing an older installation.
STAGING="$(mktemp -d "$PACKAGE_PARENT/.${PACKAGE_VERSION}.new.XXXXXX")"
BACKUP=""
cleanup() {
  if [[ -n "$STAGING" && -d "$STAGING" ]]; then
    rm -rf -- "$STAGING"
  fi
  if [[ -n "$BACKUP" && -d "$BACKUP" && ! -e "$TARGET" ]]; then
    mv -- "$BACKUP" "$TARGET"
  fi
}
trap cleanup EXIT

cp -a -- \
  "$MANIFEST" \
  "$SCRIPT_DIR/template" \
  "$SCRIPT_DIR/vendor" \
  "$SCRIPT_DIR/starter" \
  "$STAGING/"

# The repository starter targets Typst Universe. Rewrite only the staged
# local copy so `typst init @local/...` works without manual edits.
ADAPTER="$STAGING/starter/project.typ"
PREVIEW_IMPORT="#import \"@preview/$PACKAGE_NAME:$PACKAGE_VERSION\": make-document"
LOCAL_IMPORT="#import \"@local/$PACKAGE_NAME:$PACKAGE_VERSION\": make-document"
awk -v from="$PREVIEW_IMPORT" -v to="$LOCAL_IMPORT" '
  $0 == from { print to; matches++; next }
  { print }
  END { if (matches != 1) exit 1 }
' "$ADAPTER" > "$ADAPTER.tmp" || fail "Expected exactly one @preview import in starter/project.typ."
mv -- "$ADAPTER.tmp" "$ADAPTER"

if [[ -d "$TARGET" ]]; then
  BACKUP="$(mktemp -d "$PACKAGE_PARENT/.${PACKAGE_VERSION}.backup.XXXXXX")"
  rmdir -- "$BACKUP"
  mv -- "$TARGET" "$BACKUP"
fi

mv -- "$STAGING" "$TARGET"
STAGING=""
if [[ -n "$BACKUP" ]]; then
  rm -rf -- "$BACKUP"
  BACKUP=""
fi

printf '\nInstalled @local/%s:%s\n' "$PACKAGE_NAME" "$PACKAGE_VERSION"
printf 'Location: %s\n' "$TARGET"
if command -v typst >/dev/null 2>&1; then
  printf '\nCreate a new project with:\n'
  printf '  typst init @local/%s:%s my-paper\n' "$PACKAGE_NAME" "$PACKAGE_VERSION"
else
  printf '\nNote: typst is not on PATH. Install Typst before creating a project.\n'
fi
