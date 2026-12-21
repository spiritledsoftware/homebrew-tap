class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.0/t3pane-darwin-arm64.tar.gz"
      sha256 "687aee585dfa070b88590ba2dee1f487532890da924301856948e780b2077e3b"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.0/t3pane-darwin-x64.tar.gz"
      sha256 "a1af6901a11d344a0d3e55ba491493850879aa6c12864573bd909247f5df1124"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.0/t3pane-linux-arm64.tar.gz"
      sha256 "3e11272899ef50d2964a7edcae3a8234f766c70d4e76642cdd1ce80b9d823f4a"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.0/t3pane-linux-x64.tar.gz"
      sha256 "8ca9e011724d59e1ea6655016a8d5fafd15144e27ed5ff491f0ef20d0dbb1c6f"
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
