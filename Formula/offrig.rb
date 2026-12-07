class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.10.1/offrig-v0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "01fac00d650a3d973c39d23aeed4c81d7aa8ab3b60ffbdeb00e119d07778ed27"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.10.1/offrig-v0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "9942d62afc001fe5bd3e385457f4d53241baee857a85b61e4c0aa47978978d2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.10.1/offrig-v0.10.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e60665b2076694bbd9563d3943ac36e67e644c25cd8f3382f92a880d3d2cc282"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.10.1/offrig-v0.10.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "044640d74b3f85a1a46fd3344bbdffcfba1ace8edaeea5b899bf4e6faa5889af"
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
