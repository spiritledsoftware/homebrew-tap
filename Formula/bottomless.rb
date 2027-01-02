class Bottomless < Formula
  desc "Local-first, object-storage-backed virtual filesystem for developer workstations"
  homepage "https://bottomless.spiritledsoftware.com"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.5.1/bottomless-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "0f2d25766bff0513275cd007963e3aff85169b72426cdf8acba4823798ebb940"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.5.1/bottomless-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "e050f846a7587d94afdfaba04045841e8e9c930bd69a98df3147b3484bd7e7aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.5.1/bottomless-v0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8843a7640540c8c96f9784449c41080e8be4a0f26ba94b0facc3989806ecab14"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.5.1/bottomless-v0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "040ca032aef7bb8ae11b148e1ddaa485abed2fd1b784c5d1f9d682174c8de831"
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
