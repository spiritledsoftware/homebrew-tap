class Lspctl < Formula
  desc "Agent-facing Language Server Protocol command-line client"
  homepage "https://github.com/spiritledsoftware/lspctl"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/lspctl/releases/download/v0.1.5/lspctl-v0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "1b5cc0ef7c6a6c147064ed1191d01c0358dd744ba77be2312b0c65b867aca434"
    else
      url "https://github.com/spiritledsoftware/lspctl/releases/download/v0.1.5/lspctl-v0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "5e7c9745c7f95b37bae9970641b78cbea29e9e8badc3057b82ecd47e5130c7d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/lspctl/releases/download/v0.1.5/lspctl-v0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f683616993f7313480ebd342152b32a7f6819ed811c186b1124ee63fa642bec"
    else
      url "https://github.com/spiritledsoftware/lspctl/releases/download/v0.1.5/lspctl-v0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c4349f10f9b9d6fdab1b86a25d54c596eae0866f22695a7e8c1c90fc5d35c72"
    end
  end

  def install
    bin.install "lspctl"
  end

  test do
    assert_match '"version":"0.1.5"', shell_output("#{bin}/lspctl version")
  end
end
