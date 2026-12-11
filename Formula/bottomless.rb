class Bottomless < Formula
  desc "Local-first, object-storage-backed virtual filesystem for developer workstations"
  homepage "https://bottomless.spiritledsoftware.com"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.1.0/bottomless-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "26f065674cfeb0fad6acc506e035e4a77da7d3e2e5a2a0c1273a9a1e5b99a823"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.1.0/bottomless-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ac25a5d2b4f665535f14a690a981ac613a280faca36f58b0c28a9ef177a72e2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.1.0/bottomless-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf91c56c98d5ab1d1c053f11212a5f764ba5bb68b56042b9b19023879bb3c290"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.1.0/bottomless-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "893096b557c7643c314815abdad2e485d515864b17f78b180177f22f2f2c866a"
    end
  end

  def install
    bin.install "bin/bottomless"
  end

  def caveats
    <<~EOS
      On macOS, install macFUSE 5.5+ (FSKit backend) and enable its File System Extension:
        brew install --cask macfuse

      On Linux, ensure FUSE3 (fusermount3) is installed for unprivileged mounts:
        sudo apt-get install fuse3

      Run `bottomless doctor` to verify your host setup, then initialize a Volume:
        bottomless init --name default --remote s3://your-bucket/prefix
    EOS
  end

  test do
    assert_match "bottomless #{version}", shell_output("#{bin}/bottomless --version")
    assert_match "Bottomless Doctor", shell_output("#{bin}/bottomless doctor")
  end
end
