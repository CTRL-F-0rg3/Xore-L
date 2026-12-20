# Wtyczki xore do edytorów

| katalog | edytor | instalacja ręczna |
|---|---|---|
| `vim/` | vim, neovim | skopiuj do `~/.vim/pack/xore/start/xore` albo `~/.local/share/nvim/site/pack/xore/start/xore` |
| `vim/` + LazyVim | lazy.nvim | `editors/install.sh` dopisuje `~/.config/nvim/lua/plugins/xore.lua` (lazy.nvim nie ładuje `pack/*/start`) |
| `vscode/` | VS Code, VSCodium, Code - OSS | `python3 vscode/make_vsix.py`, potem `codium --install-extension vscode/build/xore-0.3.0.vsix` |

Najprościej: `editors/install.sh` (wszystkie edytory, które są w systemie),
`editors/install.sh --link` (dowiązania — zmiany w plikach widać od razu po ponownym otwarciu pliku),
`editors/install.sh --uninstall`. Główny `install.sh` wywołuje ten skrypt sam.

vim/neovim: `syntax/xore.vim` (kolory), `ftdetect/` (`.xore`, `.xro`, `.xrh`), `ftplugin/`
(komentarze `//`, wcięcie 4 spacje), `indent/`, `compiler/xore.vim` (`:make` = `xore build %`,
błędy na liście quickfix).

VS Code: `syntaxes/xore.tmLanguage.json` (gramatyka TextMate), `language-configuration.json`
(nawiasy, komentarze, wcięcia), w `package.json` dopasowanie błędów `$xore` do zadań.

Ikony: `vscode/icons/xore-file.svg` (ikona plików `.xore`/`.xro`/`.xrh`: sześciokątny „rdzeń”
z literą „x”, rysowany w polu 16×16 px jak ikony motywu Seti — VS Code pokazuje go przy plikach,
gdy motyw ikon nie ma własnej ikony dla xore; po instalacji: „Developer: Reload Window”),
`vscode/icons/xore-logo.svg` → `xore-logo.png` (ikona rozszerzenia; `rsvg-convert -w 128 xore-logo.svg -o xore-logo.png`).
W LazyVim ikoną plików jest znak Nerd Font `` (U+F121) w kolorze `MiniIconsOrange`.
