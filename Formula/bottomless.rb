class Bottomless < Formula
  desc "Local-first, object-storage-backed virtual filesystem for developer workstations"
  homepage "https://bottomless.spiritledsoftware.com"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.4.1/bottomless-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "0fe1cce583bf753fc21755efa62fe8065cfb83327c64e93dcdd2cb2e47de0e38"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.4.1/bottomless-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "b5ab6a5adb33e37753d11a51d1b4e8f3427fe9b4adda514a2b658c5eed53a10a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.4.1/bottomless-v0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6095706261d49d0e6f8e906af009d7fbe11ba6ab3cb19ca54af61004169fddba"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.4.1/bottomless-v0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d62d6e80ef5918c9aef1c44cec40727766eee8d07c0fbbb210eaeb76220f1a8c"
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
