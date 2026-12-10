cask "med" do
  version "0.2.11"
  sha256 "1a448ef53fe066319a742e11f9aed9744fd9d463ebe078cec38fc05fc2453c1b"

  url "https://github.com/iceice666/med/releases/download/v#{version}/med_#{version}_aarch64.app.zip"
  name "med"
  desc "Modal (vim-style) code editor"
  homepage "https://github.com/iceice666/med"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "med.app"
  binary "#{appdir}/med.app/Contents/MacOS/med"
  bash_completion "#{appdir}/med.app/Contents/Resources/completions/med.bash"
  zsh_completion "#{appdir}/med.app/Contents/Resources/completions/_med"
  fish_completion "#{appdir}/med.app/Contents/Resources/completions/med.fish"

  # Signed by no Apple developer: without this, macOS calls it damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/med.app"]
  end

  zap trash: [
    "~/.config/med",
    "~/.local/state/med",
  ]
end
