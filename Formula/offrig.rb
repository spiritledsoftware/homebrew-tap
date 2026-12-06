class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.10.0/offrig-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "92aea5b589bdb71744334d24fc72ee065cc56dc89cfed05cdc17bbb5051b3262"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.10.0/offrig-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "e4184f5999f7bc42f6dc0287084d7c6ccfa3eb8504893859f8abfe7689bce209"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.10.0/offrig-v0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0534a3134639c1dba2833750ce047903ff2cd608427354ceb7465c512ae9b25b"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.10.0/offrig-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c66018c5a209b8c1f2eaf19aa5b6107e99366c7f208b59eb5d34900a14458935"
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
