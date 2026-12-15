class Lyraline < Formula
  desc "Anime/cyber Powerline prompt, splash screen and RPG HUD for your terminal"
  homepage "https://github.com/abhilash-asokan/lyraline"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.4.0/lyraline-aarch64-apple-darwin.tar.gz"
      sha256 "e58d7863313c2eb9f06dd3b15f8d280af47099f424abe202a76cdb0f23cd8596"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.4.0/lyraline-x86_64-apple-darwin.tar.gz"
      sha256 "45f0e711a968776b6635d04c9cd1fa0ca7972ac6f96e0ac9e56c1a409e375d67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.4.0/lyraline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06048dc415f8818f8242988eed8ba3ab1b16bcafb7822a14b35cfaab0217a66e"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.4.0/lyraline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9e4980dbb9c9250c11829557c0a29961cf2dc297d67fef689bd545f43e4a6dd"
    end
  end

  def install
    bin.install "lyraline"
  end

  def caveats
    <<~EOS
      Hook LyraLine into your shell, then open a new tab:
        lyraline setup
      (It detects zsh, bash or fish; lyraline setup --undo removes it.)
      Turn off other prompt themes (powerlevel10k, starship) first.
      For the icons, use a Nerd Font, or set icons = "plain" in ~/.config/lyraline/config.toml.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyraline --version")
    assert_match "lyraline", shell_output("#{bin}/lyraline init zsh")
  end
end
