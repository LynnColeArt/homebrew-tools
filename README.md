# Lynn Cole Art Homebrew tap

## Stick Man

Install on an Apple silicon Mac running macOS 26 Tahoe or later.

```sh
brew install lynncoleart/tools/stick-man
```

Homebrew compiles Stick Man locally with Zig 0.16 and installs the GTK runtime dependencies. The build needs Apple's free Command Line Tools for Xcode. If Homebrew reports that they are missing, run `xcode-select --install`.

Run `stick-man` to open the editor. You can also launch the app bundle with `open "$(brew --prefix stick-man)/libexec/Stick Man.app"`.

Example projects are in `$(brew --prefix stick-man)/share/stick-man/examples`. The local MCP server is in the adjacent `tools` directory. When configuring that server, pass `--binary` with the absolute path printed by `command -v stick-man`.

The formula uses the versioned source archive from [Stick Man Releases](https://github.com/LynnColeArt/stickman/releases). That archive becomes publicly downloadable when the upstream repository is public.

For a new release, update the URL and SHA-256 in `Formula/stick-man.rb`.
