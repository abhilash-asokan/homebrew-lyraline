class Lyraline < Formula
  desc "Anime/cyber Powerline prompt, splash screen and RPG HUD for your terminal"
  homepage "https://github.com/abhilash-asokan/lyraline"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.1/lyraline-aarch64-apple-darwin.tar.gz"
      sha256 "12282303372ab9bef28a912330cc55a8abb6989821a82fb44f6a178720e050ae"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.1/lyraline-x86_64-apple-darwin.tar.gz"
      sha256 "ce937759a3a68aa5583675d8d8d6998bef8065cec4b3aeb9ac94cef334da065f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.1/lyraline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3836ecd5516f0d6d19e03dd914be5832eca73c6c03276d92e305a8ace976cfa7"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.1/lyraline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7335b3734b751231c4c08de378272767cb6106ffcfd8c70c9b334ccc2f97a114"
    end
  end

  def install
    bin.install "lyraline"
  end

  def caveats
    <<~EOS
      Hook LyraLine into your shell, then open a new tab:
        zsh:   echo 'eval "$(lyraline init zsh)"' >> ~/.zshrc
        bash:  echo 'eval "$(lyraline init bash)"' >> ~/.bashrc
        fish:  echo 'lyraline init fish | source' >> ~/.config/fish/config.fish
      Turn off other prompt themes (powerlevel10k, starship) first.
      For the icons, use a Nerd Font, or set icons = "plain" in ~/.config/lyraline/config.toml.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lyraline --version")
    assert_match "lyraline", shell_output("#{bin}/lyraline init zsh")
  end
end
