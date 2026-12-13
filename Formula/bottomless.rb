class Bottomless < Formula
  desc "Local-first, object-storage-backed virtual filesystem for developer workstations"
  homepage "https://bottomless.spiritledsoftware.com"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.2.0/bottomless-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "f1d6e10b082d116a9f8674f74eca8348532637b39325f5cd6ef635d5e3341ce2"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.2.0/bottomless-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b1b7d198a7033b467c4deb74346e599c426ec1300754b4c7391314572b918778"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.2.0/bottomless-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f3670d10e86c13ee1d68b26edc00f0c6153b308b89c36e21167bf28079f8e61"
    else
      url "https://github.com/spiritledsoftware/bottomless/releases/download/v0.2.0/bottomless-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c59d6dc889102c02d3ab6836f216d17aab50b724605f62eb904a46ebf0e5cfb3"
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
