class Aorta < Formula
  desc "High-performance ECMAScript and TypeScript runtime written in Blood"
  homepage "https://aorta.spiritledsoftware.com"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/spiritledsoftware/aorta/releases/download/v0.5.0/aorta-v0.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "85c62798d7f1aad46c0cd8c55e0190c56aac2c7e4b490432a53130ea9c4d0ade"
  end

  on_linux do
    on_arm do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.5.0/aorta-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df30c9b60f451345cbc929a9bc3c67347c3b083d94c7b1f9f81e18b78b2c3818"
    end

    on_intel do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.5.0/aorta-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "788b6a8061d2821efc486a1a38db905a3f9b3550db5633cc63f345255c2b62ec"
    end
  end

  def install
    bin.install "bin/aorta"
  end

  test do
    assert_match "aorta #{version}", shell_output("#{bin}/aorta --version")
    assert_equal "4\n", shell_output("#{bin}/aorta -e 'console.log(2 + 2)'")
  end
end
