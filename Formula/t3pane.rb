class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.3.0/t3pane-darwin-arm64.tar.gz"
      sha256 "034a4ed0acb3f770b00df69254831038302a33ae004ae6eb6b79aab9c747ea78"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.3.0/t3pane-darwin-x64.tar.gz"
      sha256 "c3be4a51553ae4de1e13f62e1bd2cfc65e0f75099ae18015f659fb498ac90aa4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.3.0/t3pane-linux-arm64.tar.gz"
      sha256 "1a604b8aa165c568d97443b91c559770e07db1f9d229eedb45a28c5e573857da"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.3.0/t3pane-linux-x64.tar.gz"
      sha256 "75edafc8cde74933f986b3cb12fd6470e6298ebed0970241a1b4752869347362"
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
