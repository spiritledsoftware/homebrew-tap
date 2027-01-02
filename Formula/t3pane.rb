class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.3/t3pane-darwin-arm64.tar.gz"
      sha256 "45f1b63305f3cecad98f7d80461996d30d94737eb070b2deafba4a41972406e3"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.3/t3pane-darwin-x64.tar.gz"
      sha256 "df05bee942b5b256c6dabfe9a853813cb876316babc97c9828cefc829886c609"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.3/t3pane-linux-arm64.tar.gz"
      sha256 "fc29af12a676b8f57792774947b7f4163021a993b79c8d7bf329a46b660e062d"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.3/t3pane-linux-x64.tar.gz"
      sha256 "e99a563a6e89739469b980472971d6c8f4b2b0a6fa8a5edd4e4a7c19319c5fcf"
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
