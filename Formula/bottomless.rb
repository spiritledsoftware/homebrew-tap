class Bottomless < Formula
  desc "Local-first, object-storage-backed virtual filesystem for developer workstations"
  homepage "https://bottomless.spiritledsoftware.com"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.1.1/bottomless-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "0ae628f84960c055f108efdd008af73f478b4fcdf21cd9f1992d0190a9222670"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.1.1/bottomless-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "729c675f5b1727f927d317fdd8208899a463c56dd85416b2a90a3dba57a9ee9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.1.1/bottomless-v0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bf1d89b5ca89236c2e62cd1d53767ad0877b781074779430abe042ac8b46278"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.1.1/bottomless-v0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "005a1af37034d52a5e98e20de8900e27c67abef756cbd6af5339dd5c9efdd8af"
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
