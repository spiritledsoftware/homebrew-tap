class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.0/offrig-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "f9e71a38d9ac2722ce12204552bdd327016ccc3c1d6528942d6f65abc1834c98"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.0/offrig-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "bf1fad9c30c863f67af647def81112728a176e7dab2eb917cf118fa8617e36be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.0/offrig-v0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "df6c68f1fc6f235e91df495db20f12b73c0f1cef0c9ff473669945f7d50ba708"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.0/offrig-v0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b721782043ab34513311036537b38c887fb8c77414c0f75b59fc4488815d9ea2"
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
