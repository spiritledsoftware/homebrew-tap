class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.2.0/t3pane-darwin-arm64.tar.gz"
      sha256 "5747392ca7546d48c69058e453e7222060d8c25f01ebb725616addc16a99499d"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.2.0/t3pane-darwin-x64.tar.gz"
      sha256 "34022c3d2f622ad0a96333b5708e1bc8d4b9e543d1c71d17a212c013a37749c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.2.0/t3pane-linux-arm64.tar.gz"
      sha256 "ed3224f41e3fd907ac572cc674f044c7b30c3fe3241a2a561b158089cf4e76b0"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.2.0/t3pane-linux-x64.tar.gz"
      sha256 "6aaf10debd02e21bdf19cec008ecaf50a34444a1ce75c57a6b293e02dbf54825"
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
