class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.12.0/offrig-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "d766ed53df9079bc0367be195d87f366fbaf52dcf20f6b1c605a859d10d58dc4"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.12.0/offrig-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "fc38123a4aefc2f0044be6271ac26c235476dc00ed695e024f2ebf8846762ce5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.12.0/offrig-v0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fed3df8c21e86bb9368f5dd8c28f50fc30e720ef65613d26bf4117feb1cc6afb"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.12.0/offrig-v0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3169bab46f912349e4c4d1ea9b581146ab921d28f6173cc3cb94b77aa1e4c8ec"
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
