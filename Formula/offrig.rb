class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.0/offrig-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "00f62fd57fc48b674832b2d7f25eb101de50c8e212fba369b6dbd8c56b01c215"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.0/offrig-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "5680a02a36ad2ae249092f90581cd507603ccd38ca5967f6413c88dffb3ac988"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.0/offrig-v0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3313d2285983302a9f7633113d025ddf4044639734da4c867f5a9b484450d1ff"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.0/offrig-v0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "daf33f4c4b187a0e4b15b80dcf56fe4c36f0a0897202ba32238f383c4578888f"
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
