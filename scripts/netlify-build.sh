#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
task_quarto_version="1.11.10"
case "$(uname -m)" in
  x86_64) task_quarto_arch="amd64" ;;
  aarch64|arm64) task_quarto_arch="arm64" ;;
  *) echo "Unsupported Netlify build architecture" >&2; exit 1 ;;
esac

task_quarto_dir="$(mktemp -d)"
trap 'rm -rf "$task_quarto_dir"' EXIT
curl --fail --silent --show-error --location --retry 2 \
  "https://github.com/quarto-dev/quarto-cli/releases/download/v${task_quarto_version}/quarto-${task_quarto_version}-linux-${task_quarto_arch}.tar.gz" \
  --output "$task_quarto_dir/quarto.tar.gz"
tar -xzf "$task_quarto_dir/quarto.tar.gz" -C "$task_quarto_dir"
# Official release archives may wrap bin/ in a versioned directory.
task_quarto_bin="$(find "$task_quarto_dir" -type f -path '*/bin/quarto' -print -quit)"
if [[ -z "$task_quarto_bin" ]]; then
  echo "Quarto executable not found in official archive" >&2
  exit 1
fi
"$task_quarto_bin" render portfolio
test -f portfolio/_site/index.html
test -f portfolio/_site/writing.html
test ! -e portfolio/_site/posts/article-template.html
test ! -e portfolio/_site/planning
