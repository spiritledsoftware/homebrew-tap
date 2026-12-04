class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.7.0/offrig-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "d7acf30fc7b97831b634daa7ae8d853d2a2ef57ba1451227c8b02a1ec7a1f982"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.7.0/offrig-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "c55b1bfff4d586def6a58f836bf4f910b2aa5199201452e04bc95eb9f0fb9248"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.7.0/offrig-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b87c321d7f501480d223911291dca3536af60720a69d21e5e34ceb29096d08c"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.7.0/offrig-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d6ab51dc8658dd48cfc3d50cc1d7c7b43cbde804bc6981297a185b75405c31b"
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
