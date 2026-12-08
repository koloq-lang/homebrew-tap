# Koloq Homebrew tap

The Homebrew formulae of [Koloq](https://koloq.org), for macOS (universal) and Linux
(x86_64, arm64):

- `koloq`, the development kit: the compiler, the virtual machine, the package manager
  and the tools;
- `koloq-runtime`, Koloq Runtime: the virtual machine and `kqapp`, to install and run
  Koloq programs.

```sh
brew install koloq-lang/tap/koloq
koloq skills install --user   # the skills for coding agents, optional
```

or `brew install koloq-lang/tap/koloq-runtime`. The two cannot be installed together: the
kit holds the runtime's commands too.

`Formula/koloq.rb` and `Formula/koloq-runtime.rb` are written at each release by the
release workflow of [koloq-lang/koloq](https://github.com/koloq-lang/koloq)
(`install/homebrew.sh`), from the release's signed `SHA256SUMS`: do not edit them here.
Issues go to [koloq-lang/koloq](https://github.com/koloq-lang/koloq/issues).
