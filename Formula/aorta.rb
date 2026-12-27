class Aorta < Formula
  desc "High-performance ECMAScript and TypeScript runtime written in Blood"
  homepage "https://aorta.spiritledsoftware.com"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/spiritledsoftware/aorta/releases/download/v0.3.0/aorta-v0.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "d2317146ecb29a15fc9e352b0328fa199f4ca745ebb54b922bb86cc3a25dbdfb"
  end

  on_linux do
    on_arm do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.3.0/aorta-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0757928560019bd93346bcfc8b7fd12a0cbd5a53bbc211b3725abe18b3f0a84e"
    end

    on_intel do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.3.0/aorta-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22532ccd43f174f0987f749503a78d8d8c0b0cae0b9eac0ba6991112c8d5f230"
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
