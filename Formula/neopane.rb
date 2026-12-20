class Neopane < Formula
  desc "One Neovim in the background, shown in every terminal attached to it"
  homepage "https://github.com/spiritledsoftware/neopane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.0/neopane-aarch64-apple-darwin.tar.gz"
      sha256 "55aedb1bd28560ddb04203f823d19effd1e7f898a8c3878554c8bd87cc8b1c01"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.0/neopane-x86_64-apple-darwin.tar.gz"
      sha256 "af29c55c1fb75bbd12789fc81716c704a21173bcaeb2fd8c0d35ddae8881d56c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.0/neopane-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d40f96f27636fccbdd84bbafdc96f374010523d3810b33ca7ba421c03d60ab4d"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.0/neopane-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33ea55d5565ba25e27b27a5640df15aa948d16b12bd2edc4d1b8152e512a80a7"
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
