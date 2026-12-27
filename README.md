# homebrew-tap

Homebrew tap for the [mormitech](https://github.com/mormitech) tools.

## mormiDiskFree

[mormiDiskFree](https://github.com/mormitech/mormidiskfree) is a free disk space analyzer.

```
brew install mormitech/tap/mormidiskfree
```

It is one cask for macOS (Apple silicon, the app) and Linux (x64, the binary; needs GTK 3 and WebKitGTK 4.1 from the distribution, and a current Homebrew that installs casks on Linux).
After `brew tap mormitech/tap`, `brew search disk` and `brew search --desc "disk usage"` find it.

The cask is generated from a published release: in the mormidiskfree repository, `node scripts/make-cask.mjs > ../homebrew-tap/Casks/mormidiskfree.rb`.
The app is not notarized yet, so the cask clears the download quarantine flag after installing.

## mormiPrint

[mormiPrint](https://github.com/mormitech/mormiprint) scans pages of documents from network scanners (eSCL / AirScan).

```
brew install mormitech/tap/mormiprint
```

It is one cask for macOS (Apple silicon, the app) and Linux (x64, the binary; needs GTK 3 and WebKitGTK 4.1 from the distribution, and a current Homebrew that installs casks on Linux).
The cask is generated from a published release: in the mormiprint repository, `node scripts/make-cask.mjs > ../homebrew-tap/Casks/mormiprint.rb`.
The app is not notarized yet, so the cask clears the download quarantine flag after installing.

## mormiView

[mormiView](https://github.com/mormitech/mormiview) is a fast picture viewer with a small Paint-like editor, animated GIF frame editing and a built-in chat for Claude.

```
brew install mormitech/tap/mormiview
```

It is one cask for macOS (Apple silicon, the app) and Linux (x64, the binary; needs GTK 3 and WebKitGTK 4.1 from the distribution, and a current Homebrew that installs casks on Linux).
The cask is generated from a published release: in the mormiview repository, `node scripts/make-cask.mjs > ../homebrew-tap/Casks/mormiview.rb`.
The app is not notarized yet, so the cask clears the download quarantine flag after installing.

## mormiPlayer

[mormiPlayer](https://github.com/mormitech/mormiPlayer) is an MPC-HC style video player on libmpv: the same menus and shortcuts, and it plays nearly everything.

```
brew install mormitech/tap/mormiplayer
```

It is one cask for macOS (Apple silicon, the app) and Linux (x64, the binary; libmpv and FFmpeg are in the package; needs glibc 2.39 or newer).
The cask's hashes come from the release's `SHA256SUMS.txt`.
The app is not notarized yet, so the cask clears the download quarantine flag after installing.

## DOSlib

[DOSlib](https://github.com/mormitech/dos-library) is a library for your folder of old DOS games: it runs each game with an open-source remake or DOSBox.

```
brew install mormitech/tap/doslib
```

It is a cask for macOS (Apple silicon and Intel, the app). For Linux and Windows, use the installers from the [releases](https://github.com/mormitech/dos-library/releases).
For a new release, change `version` and `sha256` in `Casks/doslib.rb`; the hash is the one GitHub shows for the `.dmg`.
The app is not notarized yet, so the cask clears the download quarantine flag after installing.

## mctwain

Homebrew tap for [mctwain](https://github.com/mormitech/mctwain), a local helper that lets web pages scan from
network scanners.

```
brew install mormitech/tap/mctwain
brew services start mctwain
```

## Updating the formula for a new mctwain release

1. In `Formula/mctwain.rb`, change the version in `url`.
2. Update `sha256`:
   `curl -fsSL https://github.com/mormitech/mctwain/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256`
3. `brew install --build-from-source ./Formula/mctwain.rb && brew test mctwain`, then commit and push.
