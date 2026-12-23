#!/usr/bin/env bash

set -euo pipefail
repo="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
package_dir="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages/local/compte_rendu_ENSIAS"
bin_dir="$HOME/.local/bin"

link() {
  local source="$1" destination="$2"
  if [[ -e "$destination" || -L "$destination" ]]; then
    if [[ "$(readlink -f -- "$destination")" == "$(readlink -f -- "$source")" ]]; then
      return
    fi
    printf 'Already exists: %s\nMove it aside before installing.\n' "$destination" >&2
    return 1
  fi
  ln -s -- "$source" "$destination"
}

mkdir -p "$package_dir" "$bin_dir"
link "$repo/package" "$package_dir/0.1.0"
link "$repo/bin/typst-run" "$bin_dir/typst-run"
printf 'Installed @local/compte_rendu_ENSIAS:0.1.0 and typst-run.\n'
if [[ ":$PATH:" != *":$bin_dir:"* ]]; then
  printf 'Add %s to PATH in your shell configuration.\n' "$bin_dir"
fi
