class Aorta < Formula
  desc "High-performance ECMAScript and TypeScript runtime written in Blood"
  homepage "https://aorta.spiritledsoftware.com"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/spiritledsoftware/aorta/releases/download/v0.4.0/aorta-v0.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "ee44289f7ccade77a84d4989319024f68eebffdcf8b1627859d7c54a4de9215a"
  end

  on_linux do
    on_arm do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.4.0/aorta-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4771dd06e5e9cf930ef45a56f3ce6d3034d39df22ccfdc1789e4d7890a95f634"
    end

    on_intel do
      url "https://github.com/spiritledsoftware/aorta/releases/download/v0.4.0/aorta-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08126a4a527a3b6c41c67f18864cede94cbd7c8aaa223ba14a7813a119baab46"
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
