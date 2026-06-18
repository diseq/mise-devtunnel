#!/usr/bin/env bash
set -euo pipefail

plugin_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin_name="devtunnel-test"
version="${DEVTUNNEL_TEST_VERSION:-1.0.1886+37d3b95bd3}"

cleanup() {
	mise plugin remove "$plugin_name" >/dev/null 2>&1 || true
}

trap cleanup EXIT

mise plugin remove "$plugin_name" >/dev/null 2>&1 || true
mise plugin link "$plugin_name" "$plugin_dir"
mise ls-remote "$plugin_name" | grep -q "$version"
mise install "$plugin_name@$version"
install_path="$(mise where "$plugin_name@$version")"
test -x "$install_path/bin/devtunnel"

if [[ "${DEVTUNNEL_SMOKE_RUN_BINARY:-0}" == "1" ]]; then
	mise x "$plugin_name@$version" -- devtunnel --version
fi