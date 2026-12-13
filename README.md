# Zydra Homebrew tap

```sh
brew install zydra-sh/tap/zydra
```

`Formula/zydra.rb` installs `zydra`, the Zydra client (multiplexer locally, desktop at `ssh zydra.sh`), from the release archives of [Zydra-sh/zydra-client](https://github.com/Zydra-sh/zydra-client) on macOS (Apple silicon and Intel) and Linux (x86_64 and arm64).

Since Homebrew 6, a tap's formulae need your trust before they install. Typing the full name, as above, trusts this one formula.

`brew upgrade zydra` updates it. `zydra update` points you there too, since it doesn't replace a Homebrew install itself.

The release workflow of zydra-client writes the formula for every release, so edits here would be overwritten. Issues and pull requests go to [zydra-client](https://github.com/Zydra-sh/zydra-client/issues).
