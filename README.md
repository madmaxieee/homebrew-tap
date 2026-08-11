# homebrew-tap

Third-party Homebrew formulae and casks published by madmaxieee.

## Loglit

Install Loglit, a syntax highlighter for log streams and files, with:

```sh
brew install madmaxieee/tap/loglit
```

Upgrade an existing installation with:

```sh
brew upgrade loglit
```

## Tâi-gí Telex

Install the Taiwanese macOS input method with:

```sh
brew install --cask madmaxieee/tap/taigi-telex
```

Tâi-gí Telex is unsigned and unnotarized. The cask removes the
`com.apple.quarantine` attribute only from the installed
`/Library/Input Methods/TaigiTelex.app`, so macOS can load the input method.

To uninstall it:

```sh
brew uninstall --cask taigi-telex
```
