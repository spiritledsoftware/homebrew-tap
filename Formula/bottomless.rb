class Bottomless < Formula
  desc "Local-first, object-storage-backed virtual filesystem for developer workstations"
  homepage "https://bottomless.spiritledsoftware.com"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.3.0/bottomless-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "507c4d805c79d3cbc7a37b129a63df31fc7cf370a74e32c9dd3b939639ab5411"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.3.0/bottomless-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "0642519e66daac512d64f9956321788e3f48dc92803216928c32b91d26cfb0a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.3.0/bottomless-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2090de7bf6a86b826b28e3461fb980d5308f3e31cf4cd6253e9d81158cc59c38"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.3.0/bottomless-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4bb88fac4d0904604c1f505ed1280ce313fe11bf6f12857a0927827104963cb"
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
