class Neopane < Formula
  desc "One Neovim in the background, shown in every terminal attached to it"
  homepage "https://github.com/spiritledsoftware/neopane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.2/neopane-aarch64-apple-darwin.tar.gz"
      sha256 "78b24eaf919fb03be9920e5730682c28879b77cccb2e98a36027169a73502130"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.2/neopane-x86_64-apple-darwin.tar.gz"
      sha256 "a4b1b062864cec9cd0362939f538497f78d8c93fa7b668ebab31813c33ea792d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.2/neopane-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdc109285bf5cdaae86e4a4eeab9463230665aa3da488247bd45ac20a71f85b8"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.2/neopane-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a03e08c99131ece56b81585ed6da39db65178d36f89f7a8716be3d2e83e766b8"
    end
  end

  def install
    bin.install "neopane"
    bin.install_symlink "neopane" => "npane"
  end

  def caveats
    <<~EOS
      neopane needs Neovim 0.12 or later, as nvim on PATH.
      A running daemon keeps the binary it started with: after an upgrade,
      end it (neopane kill) and start a new one.
    EOS
  end

  test do
    assert_match "neopane #{version}", shell_output("#{bin}/neopane --version")
    assert_match "neopane #{version}", shell_output("#{bin}/npane --version")
  end
end
