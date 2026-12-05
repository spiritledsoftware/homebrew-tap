class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.7.1/offrig-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "ddac6134cea509c254a7c77c169ce040bcb2cc0fb4fefa95cf1c8463f744089e"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.7.1/offrig-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "cbe67511997d0697faf92d8f73e527dca8d6e9883d7877386bcd35afe25b3b25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.7.1/offrig-v0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "64ee4721b4195b4ff472b67dd9773421670f63fa7eabb4e07a8b5fc23aa13b34"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.7.1/offrig-v0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebe56a7dbe62f5893a77795364c0e594abd6da5e7b3955ecaa00f51e6b9b4ba4"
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
      Anonymous usage and crash telemetry can be inspected with `offrig telemetry preview`
      or disabled anytime via `offrig telemetry disable` or `DO_NOT_TRACK=1`.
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
