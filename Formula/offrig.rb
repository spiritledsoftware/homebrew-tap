class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.6.0/offrig-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "2472f6f4619eccf527ac6fcb03930ac2ca685e258f4449bdb768318401f1c0ee"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.6.0/offrig-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "87f7f10db465ed35545bb2193a914339615bdb2eca23c344f1ab58af9ef1eb8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.6.0/offrig-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cecee7503c04a0ddb710a8ecab9f45194a76231298002e6645fce118153e1670"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.6.0/offrig-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa8a31c4e6c08553b73ac4e83d4b7dfe5239e2501996a134c8ade8237887916a"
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
