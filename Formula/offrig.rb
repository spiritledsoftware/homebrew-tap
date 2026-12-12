class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.2/offrig-v0.11.2-aarch64-apple-darwin.tar.gz"
      sha256 "7829c904d995da397fb7ec36990f4cda21d18d5988dc2d09e5091fda74c96ef1"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.2/offrig-v0.11.2-x86_64-apple-darwin.tar.gz"
      sha256 "bfb8721a59d59e8aa273b79a6cba1a9764ac1ee21c8131e5eb0037b90eb16eb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.2/offrig-v0.11.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "661edba413cf26603f205bfed5fe799cd9f41fb33930e0f2b38e4a4847d137c8"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.2/offrig-v0.11.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b13244f356dfa2f8fd0d6cbc64ab2e9e4d6a4cba8a8326f8c0bb7bfdc40369e0"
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
