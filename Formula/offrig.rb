class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.13.0/offrig-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "99da5ddf5559e323a26d8652b9c2b440ebab3207e15f9224db3c4d4cf7c7b15f"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.13.0/offrig-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "09db0c63f85721bb66f12d3cb319caa3cbb61955a0d298817b584bf88c44313c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.13.0/offrig-v0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0e282bc2f8eaf2ccd211a4b20d77cefd72d9a7eb70f6c8563a2de09b3ef56471"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.13.0/offrig-v0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb65880d3353bf8ffd594a5b2616355f0692ba344b6c5fe2753f94873bdcb82d"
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
