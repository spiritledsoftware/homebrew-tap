class Aorta < Formula
  desc "High-performance ECMAScript and TypeScript runtime written in Blood"
  homepage "https://aorta.spiritledsoftware.com"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/spiritledsoftware/aorta/releases/download/v0.1.0/aorta-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "2a9026e4dad52cd1ce05fea99cb40846bcf5b3a01f738a44e9b11864ec85f81d"
  end

  on_linux do
    on_arm do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.1.0/aorta-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83a4777aa3c2cbbda5e9de052128fa15240078486ffcfd320448ba969273413e"
    end

    on_intel do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.1.0/aorta-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03fe38ef0982e58a1493842051815b7d5e43865507b932d73277bf635902fc9b"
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
