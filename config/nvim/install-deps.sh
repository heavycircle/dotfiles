#!/usr/bin/env bash

# Installs the tools this config expects on $PATH: language servers (lua/gapped/plugins/lsp.lua),
# formatters (format.lua), debug adapters (dap.lua) and the parser compiler for nvim-treesitter.
# Airgapped: point cargo, uv and bun at your mirrors in their own configs before running.

set -euo pipefail

need() {
	command -v "$1" >/dev/null || {
		echo "missing '$1': install it first" >&2
		exit 1
	}
}

if command -v dnf >/dev/null; then
	sudo dnf install -y clang-tools-extra fish gcc gdb shfmt
elif command -v apt-get >/dev/null; then
	sudo apt-get install -y clangd clang-format fish gcc gdb shfmt
else
	echo "no supported system package manager (dnf, apt-get)" >&2
	exit 1
fi

need uv
UV_TOOLS=(cmakelang debugpy ruff ty)
for tool in "${UV_TOOLS[@]}"; do
	uv tool install "$tool"
done

need cargo
CARGO_TOOLS=(emmylua_ls neocmakelsp stylua taplo-cli tree-sitter-cli)
cargo install --locked "${CARGO_TOOLS[@]}"

need bun
BUN_TOOLS=(bash-language-server fish-lsp prettier vscode-langservers-extracted @prisma/language-server @vtsls/language-server)
bun add -g "${BUN_TOOLS[@]}"

echo "Not packaged, install by hand:"
echo "  marksman  https://github.com/artempyanykh/marksman/releases"
echo "  zig, zls  https://ziglang.org/download, https://github.com/zigtools/zls"
echo "  codelldb  https://github.com/vadimcn/codelldb/releases (C/C++ debugging)"
