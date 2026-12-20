# bootstrap

Kompilator `xore` jest napisany w xore (`selfhost/`), więc jego pierwszą wersję trzeba
zbudować bez kompilatora xore. Służy do tego ten katalog.

| plik | co to jest |
|---|---|
| `seed/xore.xrb` | **ziarno**: kompilator xore zapisany jako LLVM bitcode (≈1,4 MB). `clang -x ir` robi z niego działający kompilator. Bitcode nie zależy od procesora (tylko x86-64 Linux) ani od ścieżek na dysku. |
| `rust/` | archiwum: pierwsza wersja kompilatora, napisana w Rust (Cargo workspace). Zamrożona: nie zna funkcji dodanych później w selfhoście (zagnieżdżone napisy w `f"..."`, porządek napisów `<`/`>`, przypisanie jako ramię `match`). Nie jest potrzebna do budowania. |

```sh
./bootstrap.sh                 # ziarno → clang → stage1 → stage2; sprawdza stage1 = stage2
./bootstrap.sh --update-seed   # zapisuje nowe ziarno z gotowego kompilatora
./bootstrap.sh --from-rust     # stage0 z archiwum w Rust (potrzebny cargo)
```

Ziarno trzeba odświeżyć (`--update-seed`), gdy selfhost zaczyna korzystać z czegoś, czego
stary kompilator nie umie skompilować. Nowe ziarno jest deterministyczne: ten sam kod
selfhosta daje ten sam plik.

Archiwum w Rust:

```sh
cargo test --release --manifest-path bootstrap/rust/Cargo.toml   # jego testy
selfhost/compare.sh build                                         # selfhost vs Rust na wszystkich projektach
```

Porównania z selfhostem (`compare.sh` i dwa testy oznaczone `#[ignore]`) pokazują teraz
zamierzone różnice: nowsze funkcje i lepsze komunikaty selfhosta. `--from-rust` działa, dopóki
źródła selfhosta nie korzystają z tych funkcji — gdy zaczną, jedyną drogą zostaje ziarno.
