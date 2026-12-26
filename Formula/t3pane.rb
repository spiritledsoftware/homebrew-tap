class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.2/t3pane-darwin-arm64.tar.gz"
      sha256 "986f83b36572eba7ed23f50592a9a2f84091da2b7d8ff27685340412bdd955d0"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.2/t3pane-darwin-x64.tar.gz"
      sha256 "21ae198f6441fa47c101faf159967499dffd96f30c8489a6018518a8a7e74c64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.2/t3pane-linux-arm64.tar.gz"
      sha256 "1037bc6c6e7e15633adee91ee628dc1780227db35a04607c0558d27a07a353af"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.2/t3pane-linux-x64.tar.gz"
      sha256 "706280f57b9857908ad5ced9baae5567c272b5b491b0c94f10dc09c76d5c1fbb"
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
