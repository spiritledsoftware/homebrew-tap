class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.4.0/t3pane-darwin-arm64.tar.gz"
      sha256 "5ea8882fc75382e750d0f9b6644346feb1c0970ed13cd8052fdde0e8354519fa"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.4.0/t3pane-darwin-x64.tar.gz"
      sha256 "4410b420ad91261f8f2d0cf4d7f4875cb59f3eefe56c0cbc1a7cac6b123d6a75"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.4.0/t3pane-linux-arm64.tar.gz"
      sha256 "dd100ed7e8e9618268266d17b690d85a3b49e89953b7646af0353fdb01e7edc8"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.4.0/t3pane-linux-x64.tar.gz"
      sha256 "089c5029a973bcaaeb8dbeba0e374c5a37d19dba6cf1b80579a8e0d1cb1ad791"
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
