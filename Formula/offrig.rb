class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.2/offrig-v0.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "1dc619509778964f0d3181bae7612aaf44f4d51ab1b51dc1f6dff60ebf3b4bb5"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.2/offrig-v0.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "6c82af24431c3b9aa0fdad248be7770bfabae1ccc471d7bed0be858a415f58ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.2/offrig-v0.14.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "22344ef3c74eae556c41ef1d208ea0867d327abff67b47cd693f023975a0b1d2"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.2/offrig-v0.14.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "04bf29669f722584ec417295824428ea6dc2ece60ee2d225458090395e070cb4"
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
