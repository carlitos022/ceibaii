#!/usr/bin/env bash
set -euo pipefail
test "$(uname -s)" = Linux
test "$(uname -m)" = x86_64
for ceiba_cmd in curl tar unzip sha256sum python3; do command -v "$ceiba_cmd" >/dev/null; done
CEIBA_TOOLS_DIR="${CEIBA_TOOLS_DIR:-$HOME/.local/share/ceiba-toolchain}"
CEIBA_CACHE_DIR="${CEIBA_CACHE_DIR:-$HOME/.cache/ceiba-toolchain}"
mkdir -p "$CEIBA_TOOLS_DIR" "$CEIBA_CACHE_DIR" "$CEIBA_TOOLS_DIR/bin"
ceiba_fetch() {
  local ceiba_url="$1" ceiba_file="$2" ceiba_hash="$3"
  if [ -f "$ceiba_file" ] && printf '%s  %s\n' "$ceiba_hash" "$ceiba_file" | sha256sum --check --status; then return; fi
  curl -fsSL --retry 3 --connect-timeout 20 --max-time 600 "$ceiba_url" -o "$ceiba_file.part"
  printf '%s  %s\n' "$ceiba_hash" "$ceiba_file.part" | sha256sum --check
  mv "$ceiba_file.part" "$ceiba_file"
}
CEIBA_NODE_NAME=node-v24.23.0-linux-x64
if [ ! -x "$CEIBA_TOOLS_DIR/$CEIBA_NODE_NAME/bin/node" ]; then
  curl -fsSL https://nodejs.org/dist/v24.23.0/SHASUMS256.txt -o "$CEIBA_CACHE_DIR/node-shasums.txt"
  CEIBA_NODE_SHA=$(awk -v n="$CEIBA_NODE_NAME.tar.xz" '$2==n {print $1}' "$CEIBA_CACHE_DIR/node-shasums.txt")
  test -n "$CEIBA_NODE_SHA"
  ceiba_fetch "https://nodejs.org/dist/v24.23.0/$CEIBA_NODE_NAME.tar.xz" "$CEIBA_CACHE_DIR/node.tar.xz" "$CEIBA_NODE_SHA"
  tar -xJf "$CEIBA_CACHE_DIR/node.tar.xz" -C "$CEIBA_TOOLS_DIR"
fi
export PATH="$CEIBA_TOOLS_DIR/bin:$CEIBA_TOOLS_DIR/$CEIBA_NODE_NAME/bin:$PATH"
ceiba_fetch 'https://github.com/anomalyco/opencode/releases/download/v2.4.5/opencode-linux-x64.tar.gz' "$CEIBA_CACHE_DIR/opencode.tar.gz" '51a439e5522d4dd05c2ac8e97cf3cfddeffdc3d4116f644acb901741d940fdff'
tar -xzf "$CEIBA_CACHE_DIR/opencode.tar.gz" -C "$CEIBA_TOOLS_DIR/bin"
ceiba_fetch 'https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_x64_linux_hotspot_25.0.5.1_2.tar.gz' "$CEIBA_CACHE_DIR/jdk.tar.gz" '760f91b22c3efc9bd1b64ff950598231be82928cc807e30691a0e7a2995a62c0'
if [ ! -x "$CEIBA_TOOLS_DIR/jdk25/bin/java" ]; then mkdir -p "$CEIBA_TOOLS_DIR/jdk25"; tar -xzf "$CEIBA_CACHE_DIR/jdk.tar.gz" -C "$CEIBA_TOOLS_DIR/jdk25" --strip-components=1; fi
ceiba_fetch 'https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip' "$CEIBA_CACHE_DIR/ghidra.zip" '2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67'
if [ ! -f "$CEIBA_TOOLS_DIR/ghidra_12.2_PUBLIC/Ghidra/application.properties" ]; then unzip -q "$CEIBA_CACHE_DIR/ghidra.zip" -d "$CEIBA_TOOLS_DIR"; fi
npm install --prefix "$CEIBA_TOOLS_DIR/rea" rea-agents@7.0.0 --omit=dev --omit=optional --no-audit --no-fund
ln -sfn "$CEIBA_TOOLS_DIR/rea/node_modules/.bin/rea" "$CEIBA_TOOLS_DIR/bin/rea"
export JAVA_HOME="$CEIBA_TOOLS_DIR/jdk25"
export GHIDRA_INSTALL_DIR="$CEIBA_TOOLS_DIR/ghidra_12.2_PUBLIC"
export PATH="$JAVA_HOME/bin:$PATH"
rea setup --client codex --client opencode --yes --json
# OpenCode 2 reads mcp.servers; register it with its own CLI.
opencode mcp add --global --env "JAVA_HOME=$JAVA_HOME" --env "GHIDRA_INSTALL_DIR=$GHIDRA_INSTALL_DIR" rea -- "$(command -v node)" "$CEIBA_TOOLS_DIR/bin/rea" mcp
rea doctor --client codex --provider ghidra --skill --json
printf 'export PATH=%q:%q/bin:%q/bin:$PATH\nexport JAVA_HOME=%q\nexport GHIDRA_INSTALL_DIR=%q\n' "$CEIBA_TOOLS_DIR/bin" "$CEIBA_TOOLS_DIR/$CEIBA_NODE_NAME" "$JAVA_HOME" "$JAVA_HOME" "$GHIDRA_INSTALL_DIR" > "$CEIBA_TOOLS_DIR/env.sh"
printf 'Herramientas preparadas. Cargar: source %s/env.sh\n' "$CEIBA_TOOLS_DIR"
opencode --version
rea --version
java --version
