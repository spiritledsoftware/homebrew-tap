class Neopane < Formula
  desc "One Neovim in the background, shown in every terminal attached to it"
  homepage "https://github.com/spiritledsoftware/neopane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.5/neopane-aarch64-apple-darwin.tar.gz"
      sha256 "41d7d30e2c6648a18bc339692e0847ef41ea679ae02053b464178df9efd679bf"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.5/neopane-x86_64-apple-darwin.tar.gz"
      sha256 "b436edc61919b0b51c7219b1ecbcc82eabe6047d043c8a3a1c70e655a684e594"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.5/neopane-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ddce36449078c5a6e77ad901a7c7d7a46ea79595a5d8fe3c3487e451f2069f95"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.5/neopane-x86_64-unknown-linux-musl.tar.gz"
      sha256 "26dac543d6366ccc1d53da70617dfd356ba0e3307858e55eecb6e5dec7c006d6"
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
