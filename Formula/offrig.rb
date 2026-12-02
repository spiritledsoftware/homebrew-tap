class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.3.0/offrig-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "3935ff522006900106b337adc9b82ee9276ac3f95c5754f6e32de99142aed565"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.3.0/offrig-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "af4669d3d626723d481d000e7b90a4580c73266ad4ca6b454e3c2c945c3748c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.3.0/offrig-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "27be6c39e0936159d34e2c2b5e8923e24a1c2d15283d1d41513d32b2b12f77e4"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.3.0/offrig-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "70be186e35876a03fdb5c85b5ba6bb61ade981b9160d617f52bc7ab050865951"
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
