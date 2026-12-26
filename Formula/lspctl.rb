class Lspctl < Formula
  desc "Agent-facing Language Server Protocol command-line client"
  homepage "https://github.com/spiritledsoftware/lspctl"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/lspctl/releases/download/v0.1.6/lspctl-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "cfc8175d56ea882dd660456ea923ff70b19e2603831771fbdda6ac7d17219d70"
    else
      url "https://github.com/spiritledsoftware/lspctl/releases/download/v0.1.6/lspctl-v0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "025344ad1164b0f9b3b5727d2b48efb5abecf3bb5ebf857755930462bcf6d9e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/lspctl/releases/download/v0.1.6/lspctl-v0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bdb7b472f55b06c7da231915d79cf3fffcd1ab93165cc9b546a84fa80be8722a"
    else
      url "https://github.com/spiritledsoftware/lspctl/releases/download/v0.1.6/lspctl-v0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b15b0fc5d987b7f24cef3bdbaa8663b149de1d9ce16903882ae06ca3f5484f3"
    end
  end

  def install
    bin.install "lspctl"
  end

  test do
    assert_match '"version":"0.1.6"', shell_output("#{bin}/lspctl version")
  end
end
