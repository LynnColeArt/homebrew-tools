# Lynn Cole Art Homebrew tap

Install Stick Man on an Apple silicon Mac running macOS 26 Tahoe or later.

```sh
brew install --cask lynncoleart/tools/stick-man
```

Homebrew installs **Stick Man.app** and the `stick-man` command, along with GTK 3 and the libraries the app uses for icons and file types. The app is ad hoc signed. Apple has not notarized this build, so Gatekeeper blocked the quarantined app in our Homebrew first-launch test. A Developer ID-signed, notarized release is needed for a normal first launch. See [Apple's guidance](https://support.apple.com/en-us/102445).

The cask downloads the versioned archive from [Stick Man Releases](https://github.com/LynnColeArt/stickman/releases). While the upstream repository is private, the cask's download URL is unavailable to Homebrew.

After publishing a new release, update the version and SHA-256 in `Casks/stick-man.rb` using the release checksum.
