{ pkgs, ... }:
pkgs.runCommand "nvim-config"
  {
    src = ./config;
    nativeBuildInputs = with pkgs; [ luaPackages.fennel ];
  }
  ''
    cd $src
    compile() {
      local source="$1"
      local target="$2"

      echo "Compiling $source -> $target"
      mkdir -p "$(dirname "$target")"

      fennel \
        --add-macro-path "${pkgs.vimPlugins.nfnl}/fnl/?.fnlm" \
        --add-macro-path "${pkgs.vimPlugins.nfnl}/fnl/?/init.fnlm" \
        --add-macro-path "$src/fnl/?.fnlm" \
        --add-macro-path "$src/fnl/?/init.fnlm" \
        --compile "$source" > "$target"
    }
    shopt -s globstar nullglob
    compile init.fnl $out/init.lua
    for source in fnl/**/*.fnl; do
      relative="''${source#fnl/}"
      compile "$source" "$out/lua/''${relative%.fnl}.lua"
    done

    if [[ -d lsp ]]; then
      cp -r lsp "$out/lsp"
    fi
  ''
