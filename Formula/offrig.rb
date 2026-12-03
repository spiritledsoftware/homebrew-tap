class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.5.0/offrig-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c4c6d42368ed5f6822d1eca73a859f63736d67e0a45c3821969b6b5dfdc4bf0"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.5.0/offrig-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "6d9bd3c5876d69b686fde26108cd58f55f0cccc42f816c928b2b8faf775c63b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.5.0/offrig-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "add2366cc0e4c81f13acf128c09cebb002f1d46af534265f5a8885d432f5978e"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.5.0/offrig-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a33f9f9ffe85876155b2add8bc5a58e3287505250e92061c0f4e041d35163580"
    end
  end

  def install
    bin.install "bin/offrig"
    libexec.install Dir["libexec/*"]
  end

  def caveats
    <<~EOS
      Run `offrig doctor` to verify Docker/SSH Rigs and bundled Linux offrigd sidecars.
      To install the bundled coding-agent skill, run:
        offrig skill install
      To enable opt-in load-aware command Shims, run:
        offrig shim install pnpm cargo
        eval "$(offrig shim env)"
    EOS
  end

  test do
    require "json"
    assert_match "offrig #{version}", shell_output("#{bin}/offrig --version")
    report = JSON.parse(shell_output("#{bin}/offrig doctor --offline --json"))
    assert_equal 1, report["schema_version"]
    assert_equal true, report["ok"]
    assert_equal 0, report["fail"]
    skill = JSON.parse(shell_output("#{bin}/offrig skill show --json"))
    assert_equal 1, skill["schema_version"]
    assert_equal "offrig", skill["name"]
  end
end
