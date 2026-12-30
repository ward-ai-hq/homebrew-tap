# Homebrew tap for Ward

[Ward](https://github.com/RicardoRB/ward-ai) runs quality gates for code written by coding agents.
The formula installs the released binary, for macOS and Linux on x86_64 and ARM64.

```bash
brew install ward-ai-hq/tap/ward
```

Update with `brew update && brew upgrade ward-ai-hq/tap/ward`.

> **Ward 0.14.0:** its update notice recommends `install.sh`, which would install a second copy.
> Use the command above instead. From 0.14.1, the notice names the right command.

Each Ward release writes `Formula/ward.rb`; do not edit it by hand. Report problems in the
[Ward repository](https://github.com/RicardoRB/ward-ai/issues).
