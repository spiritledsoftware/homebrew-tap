class T3pane < Formula
  desc "Terminal UI for T3 Code with native multiplexer panes and single-pane mode"
  homepage "https://github.com/spiritledsoftware/t3pane"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.1/t3pane-darwin-arm64.tar.gz"
      sha256 "dda05b25019790376683e6df0d90a7df4064cf056bd94aad72501734c145a6e2"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.1/t3pane-darwin-x64.tar.gz"
      sha256 "6246cf55caee9b357bb565c0626850883effbee0f2c37116e1feb99e536f6eb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.1/t3pane-linux-arm64.tar.gz"
      sha256 "83240ff038f380a5cb717e07f521c8c4a2d6b9fb7b716e1c59570cf10cb68c61"
    else
      url "https://github.com/spiritledsoftware/t3pane/releases/download/v0.5.1/t3pane-linux-x64.tar.gz"
      sha256 "8aadf236f50c8a7fa5bafac21164c5c555c1a152d90e2be8d42548f5d32e6030"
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
