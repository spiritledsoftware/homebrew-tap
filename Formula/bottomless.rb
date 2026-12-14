class Bottomless < Formula
  desc "Local-first, object-storage-backed virtual filesystem for developer workstations"
  homepage "https://bottomless.spiritledsoftware.com"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.4.0/bottomless-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "9749013024b50aa14bca5680c459543a728eb97da1b3c6b9709357262b3748c4"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.4.0/bottomless-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "3d53965a7f35692433836c5182214f6352047e089173d14e52ef04fd9e81406b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.4.0/bottomless-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85c68d6e4e1837f8cc1e6e41165fb9cb5c79779e90503d3dd84b69679db6db7b"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.4.0/bottomless-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9c5928e818b95f18f0eba9d6176efa2e883346747cbd620d20d8cf8736374c4e"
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
