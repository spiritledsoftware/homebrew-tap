class Bottomless < Formula
  desc "Local-first, object-storage-backed virtual filesystem for developer workstations"
  homepage "https://bottomless.spiritledsoftware.com"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.5.0/bottomless-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "71e76449a510cf7a60b88c145816a715ade79332c137ced64c1e1d8829ff7fbb"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.5.0/bottomless-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "2c7c02bc0ed0834b616b12a79198df931da1d4c65b6daef7b97c507441c78137"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.5.0/bottomless-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ab74ae755af1c77e32078b275f4341585fc8dc4ef2969482b77421f7b8d8410"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.5.0/bottomless-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "24502dc0eda76fd371cac37d62383d2cbd00612882117055d87ccc71699e75ab"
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
