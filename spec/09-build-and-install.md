# 09 — Build and install

## Original

```sh
make                 # cc -o sar sar.c -Wall -Wextra
sudo make install    # mv sar /usr/local/bin/
```

## Port (Blood)

Requires Blood toolchain `0.0.24` (verified with `blood 0.0.24`).

```sh
blood check                              # static checks
blood test                               # unit tests
blood build --release -o sar             # build the binary
sudo install -m 755 sar /usr/local/bin/sar
```

Configuration lives in `package.blood`:

```text
Package {
    name: "sar"
    version: "0.1.0"
    entry: "sar.main"
}
```

The repository's own `sarc` self-hosts these steps:

```sh
./sar build     # blood build --release -o sar
./sar test      # blood test
./sar install   # install -m 755 sar /usr/local/bin/sar
```

## Clean-install verification

1. Build in a clean checkout with the commands above.
2. Copy `sar` into a fresh directory on `PATH`.
3. Run `sar` in a directory containing a sample `sarc` and verify listing and task
   execution.

## CI / release

None added yet — CI and public release automation are gated on review approval
(see [PARITY.md](../PARITY.md)).
