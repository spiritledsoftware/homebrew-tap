class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.1/offrig-v0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "2017dc812ac728603d817dedae7dfb76f996ce08717d13361cd233b58d678df3"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.1/offrig-v0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "b8b71119e8742653d684fb4577ddca1bc6f9e14186029ca60d0a52d0a859e027"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.1/offrig-v0.14.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2645d1b8be5601494b48d33acf8bbecb56b3058639701706b729585522bd7941"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.14.1/offrig-v0.14.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "738f1c979eaf4047150264a9205d67c16955a556f5efb50f560dee81f7022665"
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
