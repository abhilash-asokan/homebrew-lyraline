class Lyraline < Formula
  desc "Anime/cyber Powerline prompt, splash screen and RPG HUD for your terminal"
  homepage "https://github.com/abhilash-asokan/lyraline"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.3/lyraline-aarch64-apple-darwin.tar.gz"
      sha256 "38e8d24098c713f107bc4d5ffc8e33c0b3b455884001511481bb5b93e3632549"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.3/lyraline-x86_64-apple-darwin.tar.gz"
      sha256 "dcc6d0f62bd37be4751e928ea373d1315b73f6d53787922541e9e066329ab793"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.3/lyraline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "264b1ffa1f445e2756d24e0b32309dcc923eb00cb01d9c7311c760f8349aa459"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.3/lyraline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f55fd980b7d199d1301665a520c54372339c9508b7ee3b83aa0cb8324624307"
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
