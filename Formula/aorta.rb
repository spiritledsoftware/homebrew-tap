class Aorta < Formula
  desc "High-performance ECMAScript and TypeScript runtime written in Blood"
  homepage "https://aorta.spiritledsoftware.com"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/spiritledsoftware/aorta/releases/download/v0.2.1/aorta-v0.2.1-aarch64-apple-darwin.tar.gz"
    sha256 "447d834d852030e7c822ddc1c428b2bc602395866b21df8ea9e8dfbf1cdfbd4b"
  end

  on_linux do
    on_arm do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.2.1/aorta-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f2a49ddc1bd4d50a5f1e5c6d40421b9993776940e6ef91a22562626ab1f5252"
    end

    on_intel do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.2.1/aorta-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cccc4ec8b83036ed27edfa783521d090913e032d4414cc2be6e19040b063d4ec"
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
