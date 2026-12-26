class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.3/offrig-v0.11.3-aarch64-apple-darwin.tar.gz"
      sha256 "187537f110861135e91af0b08a176cc74b24af39b3b9122d64d5cce6053bc0e0"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.3/offrig-v0.11.3-x86_64-apple-darwin.tar.gz"
      sha256 "8a2eb4314b97913d4674d464ec05b1ad0da69e6ef65e0998acc4b1ef9e25b65f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.3/offrig-v0.11.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4d2f270ab4d01f9abb68c007fcae697a2154a022252baaf02fc5bba83c7f2fbe"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.11.3/offrig-v0.11.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7ea3ac8fed91e6ee53fdfb336c614aa11dc66f6a634eb1791fdd7ed810df5b2"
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
