class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.8.0/offrig-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "de4e6a78061e45b168490f0b8627a52812b8ed449314f20fce23302948eb12d6"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.8.0/offrig-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "c2b8d0282629a622f444811ba14d5d044e81ce577213929a4783f4ce776f958e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.8.0/offrig-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ba871a159c4e6207b7d161f30a30be5e191388b68ddc97ef22c8eefeba45184"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.8.0/offrig-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "258cc9a487efab5102cf5f73b24376a9034ad626dfd27ccc7bd63cfe18def3dd"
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
