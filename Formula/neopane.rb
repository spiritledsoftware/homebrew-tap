class Neopane < Formula
  desc "One Neovim in the background, shown in every terminal attached to it"
  homepage "https://github.com/spiritledsoftware/neopane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.9/neopane-aarch64-apple-darwin.tar.gz"
      sha256 "552f29a5acd386578ccd08c0fdeacd66a04d4fa465b4ca6fc733a6e26be3e480"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.9/neopane-x86_64-apple-darwin.tar.gz"
      sha256 "9df89380e0dd563da85e639573cd95dc5d189208ce6c05afb0ced04fd6887e59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.9/neopane-aarch64-unknown-linux-musl.tar.gz"
      sha256 "95df09f0b8dbea2bcdc408713be8e51f3ca73885f2c46ce56013b3ff764f3d58"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.9/neopane-x86_64-unknown-linux-musl.tar.gz"
      sha256 "733be92581f25278daef34b7a7c229def274974e6cc75a2b9de2c1513e05c0fb"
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
