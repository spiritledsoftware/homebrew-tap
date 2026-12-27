class Aorta < Formula
  desc "High-performance ECMAScript and TypeScript runtime written in Blood"
  homepage "https://aorta.spiritledsoftware.com"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/spiritledsoftware/aorta/releases/download/v0.2.0/aorta-v0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "23ee927d7faf02b7d99e711e095cde889f12bfeb8c5fcdbb3001b283a4b47241"
  end

  on_linux do
    on_arm do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.2.0/aorta-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c83cfaf3d74949ad53fa1cd0f58b33ab8c4380247f29a2b553732b7b092f62d2"
    end

    on_intel do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.2.0/aorta-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5816a9614b1f28723a4c18a5f0a8bf191b9c454642cf933dda707e3cc3817ca2"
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
