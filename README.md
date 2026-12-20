# Xore-L

Kompilowany język programowania **xore** (LLVM). Kompilator `xore` jest w Rust (`crates/`),
a jego druga wersja — pisana w samym xore — w `selfhost/`.

| katalog | co tam jest |
|---|---|
| `docs/xore-manual.pdf` | **podręcznik języka** (źródło: `docs/manual/manual.md`, budowanie: `docs/manual/build.sh`) |
| `crates/` | kompilator w Rust: lekser, parser, loader, sema, codegen (LLVM), linker |
| `lib/` | biblioteki `core` (wszędzie) i `std` (programy dla systemu) |
| `examples/` | przykładowe programy |
| `kernel/` | jądro „Hello, world!” w xore z bootloaderem Limine (`kernel/build.sh run`) |
| `selfhost/` | kompilator xore napisany w xore |
| `bench/` | testy wydajności: C, Rust, Zig, Python i xore |

```sh
cargo build --release
./target/release/xore run examples/hello/main.xore
```
