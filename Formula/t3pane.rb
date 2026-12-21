class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.4.1/t3pane-darwin-arm64.tar.gz"
      sha256 "4d675333a8edbf114133b52db4601f192e41f291f6a50fd65cf261440f29d4b4"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.4.1/t3pane-darwin-x64.tar.gz"
      sha256 "bd5b393ee0cc39e9de9805e3433a8414b7bda8c62b94e5ddbce7c9cab63341b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.4.1/t3pane-linux-arm64.tar.gz"
      sha256 "215a01bd21f46a25414696e41a428c9cefbaf9ec2770dfb19df84fd47820f2b3"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.4.1/t3pane-linux-x64.tar.gz"
      sha256 "643e1f337daa573b22eae7bc184b0ccf5af2389e801482fbed64effc0b1fa00b"
    end
  end

  def install
    bin.install "t3pane"
  end

  def caveats
    <<~EOS
      t3pane connects to a running T3 Code server (local ~/.t3 or remote --url).
      A warm background daemon keeps the binary it started with: after an upgrade,
      run 't3pane quit' and relaunch 't3pane'.
    EOS
  end

  test do
    assert_match "t3pane #{version}", shell_output("#{bin}/t3pane --version")
  end
end
