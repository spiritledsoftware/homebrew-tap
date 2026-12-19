class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.1.0/t3pane-darwin-arm64.tar.gz"
      sha256 "eb58b3bd6917ab6a258a2f45c88c09d8fc8a44d1f7aec0d7f8e2f2d1bc5749bd"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.1.0/t3pane-darwin-x64.tar.gz"
      sha256 "75674a33211c35b4720c3ccb8b3c20cea8763fb97005ceb1da81b7da24b61655"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.1.0/t3pane-linux-arm64.tar.gz"
      sha256 "248d87047041078c8ee117e6037a45c81a544d3fe68c30d41e419e90297695b7"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.1.0/t3pane-linux-x64.tar.gz"
      sha256 "8a0e533207d7fbab0c73b9239b270f9ad953a8b02665d6dcb29cdab0f6d8727a"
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
