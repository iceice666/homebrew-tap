# homebrew-tap

Homebrew casks for [med](https://github.com/iceice666/med), a modal
(vim-style) code editor.

```sh
brew install --cask iceice666/tap/med
```

This installs med.app in Applications, puts `med` on the PATH and adds
its completions for bash, zsh and fish. med is signed by no Apple
developer, so the cask clears the quarantine flag that would make macOS
call it damaged.

`Casks/med.rb` is written by med's release workflow
(`scripts/homebrew-cask.sh`), at each release from the one after v0.2.9.
