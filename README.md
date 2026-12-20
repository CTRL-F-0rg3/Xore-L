# Xore-L

Kompilowany język programowania **xore** (LLVM). Kompilator `xore` jest napisany w samym
xore (`selfhost/`) i kompiluje sam siebie. Do zbudowania go potrzebny jest tylko clang:
pierwszą wersję robi z „ziarna” (`bootstrap/seed/xore.xrb`, kompilator zapisany jako LLVM
bitcode). Pierwsza wersja kompilatora, w Rust, leży w archiwum `bootstrap/rust/`.

| katalog | co tam jest |
|---|---|
| `docs/xore-manual.pdf` | **podręcznik języka** (źródło: `docs/manual/manual.md`, budowanie: `docs/manual/build.sh`) |
| `selfhost/` | **kompilator `xore`**, napisany w xore: lekser, parser, loader, sema, codegen (LLVM), linker |
| `bootstrap.sh` | ziarno → clang → stage1 → stage2 (sam przez siebie) = stage1 → `selfhost/build/xore` |
| `bootstrap/` | ziarno (`seed/xore.xrb`) i archiwum pierwszej wersji kompilatora, w Rust (`rust/`) |
| `tests/` | testy kompilatora: `tests/run.sh` porównuje wyniki z zapisanymi w `tests/expected/`; programy w `tests/programs/`, błędy w `tests/errors/` |
| `lib/` | biblioteki `core` (wszędzie) i `std` (programy dla systemu) |
| `examples/` | przykładowe programy |
| `kernel/` | jądro „Hello, world!” w xore z bootloaderem Limine (`kernel/build.sh run`) |
| `bench/` | testy wydajności: C, Rust, Zig, Python i xore |
| `editors/` | wtyczki: vim/neovim (`editors/vim`) i VS Code/VSCodium (`editors/vscode`) |
| `install.sh`, `uninstall.sh` | instalacja kompilatora (do `PATH`), bibliotek, manuala i wtyczek |

```sh
./install.sh                 # bootstrap, kompilator do ~/.local/bin + wtyczki do edytorów
xore run examples/hello/main.xore
```

Bez instalacji:

```sh
./bootstrap.sh               # ok. 40 s: ziarno → stage1 → stage2 = stage1
selfhost/build/xore run examples/hello/main.xore
```

Praca nad kompilatorem:

```sh
selfhost/build/xore build selfhost/main.xore --out-dir /tmp/next   # nowa wersja, budowana sobą
tests/run.sh                 # testy (≈215 przypadków); XORE=/tmp/next/main tests/run.sh — nowej wersji
tests/run.sh --bootstrap     # do tego: kompilator odtwarza sam siebie
tests/asan.sh                # to samo na kompilatorze z AddressSanitizerem (błędy pamięci)
tests/run.sh --update        # po zamierzonej zmianie wyników (przejrzyj `git diff tests/expected`)
./bootstrap.sh --update-seed # nowe ziarno, gdy selfhost używa czegoś, czego stare ziarno nie zna
```
