class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.2.0/offrig-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "f5226b1515e23ffea757e20f05e8e78cfe19005ab8eb4828d16c2e7d97307854"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.2.0/offrig-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "02f9e3fe464aaad56daff896f4f3327ee8c5f54ad2565759b90ed2a2d8b5bf8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.2.0/offrig-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f27e3f97f28ae2db75ff755783e1ac12c64d6ab1e805f7e4c1a7ddd443e0291f"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.2.0/offrig-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af443755b3127f1bc525602b80b84925305b953473a4d2e12a913c04e2d4c570"
    end
  end

  def install
    bin.install "bin/offrig"
    libexec.install Dir["libexec/*"]
  end

  def caveats
    <<~EOS
      Run `offrig doctor` to verify Docker/SSH Rigs and bundled Linux offrigd sidecars.
      To enable opt-in load-aware command Shims, run:
        offrig shim install pnpm cargo
        eval "$(offrig shim env)"
    EOS
  end

  test do
    require "json"
    assert_match "offrig #{version}", shell_output("#{bin}/offrig --version")
    report = JSON.parse(shell_output("#{bin}/offrig doctor --offline --json"))
    assert_equal 1, report["schema_version"]
    assert_equal true, report["ok"]
    assert_equal 0, report["fail"]
  end
end
