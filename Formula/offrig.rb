class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.9.0/offrig-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "12eabddbf3186794868e74b42886f7055eb607e1eb8c72bcccb8f35b0e444f9d"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.9.0/offrig-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "3b86ecdc928eaf72fe8cd8a340d49cc044d3f68059d8aff692820e93b710991b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.9.0/offrig-v0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe8022d7805eab52f9a606d7d72c42550daaf3144184b5727bc8750906555994"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.9.0/offrig-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67703cf9c2aeb19ee79825e2f921ed83ca5611387705bf979ce39ae7f33095e0"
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
