# homebrew-tap

Homebrew tap for the apps whose casks are in [`Casks/`](Casks) and whose
formulae are in [`Formula/`](Formula). Each app's release workflow writes its
own files here; adding an app adds its files and changes nothing else.

## Installing

Homebrew 7 loads a cask from a tap outside Homebrew only once it is trusted:
`brew install --cask` with the full name trusts that one cask, and `brew trust
ajdailey/tap` trusts every cask in the tap. Trust the tap first:

```sh
brew tap ajdailey/tap && brew trust ajdailey/tap
```

An app (macOS, signed and notarized):

```sh
brew install --cask ajdailey/tap/<app>
```

Release candidates and final releases:

```sh
brew install --cask ajdailey/tap/<app>@beta
```

A command-line formula, where an app ships one:

```sh
brew install ajdailey/tap/<formula>
```

`<app>` and `<app>@beta` cannot be installed together; uninstall one before
installing the other. `brew upgrade` follows the installed channel once the
tap is trusted.

Removal: `brew uninstall --cask <app>` (add `--zap` to delete its settings),
then `brew untap ajdailey/tap`.
