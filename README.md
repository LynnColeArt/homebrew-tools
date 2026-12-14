# Lynn Cole Art Homebrew tap

## [Region 127](https://github.com/LynnColeArt/region127)

Build the local AWS emulator and its offline snapshot importer from the versioned source archive on macOS or Linux. The formula verifies the source and Zig 0.16.0 toolchain checksums before compiling. It installs no background service.

```sh
brew install --build-from-source lynncoleart/tools/region127
brew test lynncoleart/tools/region127
region127 serve
```

The default endpoint is `http://127.0.0.1:9000`. Use `region127-import-go --help` for the importer. See the [quick start and SDK examples](https://github.com/LynnColeArt/region127#run-locally).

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
