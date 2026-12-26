class Neopane < Formula
  desc "One Neovim in the background, shown in every terminal attached to it"
  homepage "https://github.com/spiritledsoftware/neopane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.1/neopane-aarch64-apple-darwin.tar.gz"
      sha256 "aeb03d643bd5cf5c532f5b70fa4744f464497a93d33c111f910c67e80e157cda"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.1/neopane-x86_64-apple-darwin.tar.gz"
      sha256 "0b8cfe5934a652ed688a54cfe87acc48376f3c534588c3c210c14dcd113ee49a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.1/neopane-aarch64-unknown-linux-musl.tar.gz"
      sha256 "af775f4df671698f9f8b402f6f806efeeae843719f2ec5b0cd7724c31a6a4a9c"
    else
      url "https://github.com/spiritledsoftware/neopane/releases/download/v0.3.1/neopane-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af1aca9540a29cfa08aeae6b2e085fc0494a92ae0b655b5d26b75de32416712d"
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
