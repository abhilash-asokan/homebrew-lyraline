class Lyraline < Formula
  desc "Anime/cyber Powerline prompt, splash screen and RPG HUD for your terminal"
  homepage "https://github.com/abhilash-asokan/lyraline"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.2/lyraline-aarch64-apple-darwin.tar.gz"
      sha256 "d99924d69a6b7521bb49827bbb839abdf71c2bf2b2743216705a031a3557ed77"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.2/lyraline-x86_64-apple-darwin.tar.gz"
      sha256 "3f1e54c734557ba5db538e744113648af1ce9fd2d9b707676dec98231652b8fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.2/lyraline-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a4e6ecb6291667a9ce8f34b02aff048dcf07eb01728c1928da1ba234340d7816"
    end
    on_intel do
      url "https://github.com/abhilash-asokan/lyraline/releases/download/v0.3.2/lyraline-x86_64-unknown-linux-musl.tar.gz"
      sha256 "006f211732bf3f91f1e570f33baa7bec3410021791885bf8858a1ac9f7ee26ee"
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
