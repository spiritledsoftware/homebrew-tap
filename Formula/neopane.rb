class Neopane < Formula
  desc "One Neovim in the background, shown in every terminal attached to it"
  homepage "https://github.com/spiritledsoftware/neopane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.6/neopane-aarch64-apple-darwin.tar.gz"
      sha256 "017eae7bad84fd15606e6c4a44a7ca7a5cda7fe61b8f01c82d8b3985ffc79b78"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.6/neopane-x86_64-apple-darwin.tar.gz"
      sha256 "82194d0d35ec3065417235ba78f26fb88a2403c30b96ab56384a60675fd09c66"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.6/neopane-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d62f46014e6aa0aa51f84edeb19479740fedc6320bbdb7c0a9294accda8548e"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.2.6/neopane-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3304fc67e5279f7d0a709192a6dc4faa4f41d4b2f28b10c372e160f63c80b1c4"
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
