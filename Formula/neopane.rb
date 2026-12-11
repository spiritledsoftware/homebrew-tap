class Neopane < Formula
  desc "One Neovim in the background, shown in every terminal attached to it"
  homepage "https://github.com/spiritledsoftware/neopane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.8/neopane-aarch64-apple-darwin.tar.gz"
      sha256 "ebfebb7957021f3ef45d261285358d2f965149c57351831c192901987837b8ec"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.8/neopane-x86_64-apple-darwin.tar.gz"
      sha256 "2fdf274abde166bb7f752533886b574e4f5826029ddd23c33468de08bd26cae9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.8/neopane-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a78d22bc0c3167008d08892e351d81af332357403fb363673e940dd7e2d9a3b6"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.8/neopane-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e80800bcefbcff21be74f4f4f2c677a764340cd645dadf9496be0c7317227d0e"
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
