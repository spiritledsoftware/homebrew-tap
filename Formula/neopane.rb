class Neopane < Formula
  desc "One Neovim in the background, shown in every terminal attached to it"
  homepage "https://github.com/spiritledsoftware/neopane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.7/neopane-aarch64-apple-darwin.tar.gz"
      sha256 "4e46022eeab0818daacc3c83dc0d93bccd7ae39fe0642765adf78d487a674a92"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.7/neopane-x86_64-apple-darwin.tar.gz"
      sha256 "452136bdb134559756d86d764901f5c16eaabc99f77f56c8500b111c95ab3da2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.7/neopane-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f79ff8f2fd0bb725b50581a1d3d7e370cb7e6891f9ad253eb91785cbb36de209"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.7/neopane-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34066ddf74efea9de5927f33e0a6a6f75da2cd6072959403a517874bb083fa75"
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
