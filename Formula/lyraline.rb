class Lyraline < Formula
  desc "Anime/cyber Powerline prompt, splash screen and RPG HUD for your terminal"
  homepage "https://github.com/abhilash-asokan/lyraline"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.0/lyraline-aarch64-apple-darwin.tar.gz"
      sha256 "b0f548053ec610c10c7f8dcbd13b410e4b0281cc1de57a3a2c3ab326cea594cf"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.0/lyraline-x86_64-apple-darwin.tar.gz"
      sha256 "8f75585e57a4af3c9c69ab937dcf5ed6513333674156851d6a3a7dcad8fdef04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.0/lyraline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "02301eed65894838df170ec2475297777af247141896d507adb305f8bf37e2fa"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.0/lyraline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "49d4198c9f1e951a018936bb0bbcdc546e1c8733d06ecba44c843b6ae5fb22ca"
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
