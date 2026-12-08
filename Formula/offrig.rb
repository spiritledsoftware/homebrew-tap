class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.1/offrig-v0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "02b726aa10e0bee6673bc911542ba98de4c643e5fce63523bf94de5b22e4884c"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.1/offrig-v0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "b599d8430cdc90e1fbcf40ef86a4b628385e030b939b7622a649909d27afeb49"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.1/offrig-v0.11.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ea8036ebe762b863991229ec9568f4cdf38a3b2cc2b83b341ba2fc4bb23e2289"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.1/offrig-v0.11.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0c2877232537f9d2f50d683db6850988eb522947c689720bf57a2266de23b1ac"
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
