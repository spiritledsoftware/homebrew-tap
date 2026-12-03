class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.4.0/offrig-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "b9f5a5d1040e9ad6fdd1a45cc9cdf7f5675e1e700a15c00d53323607abce999c"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.4.0/offrig-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "8ec847a41ce2e759f7a6cad2fc644cddf6d70a9aa2d41923cbc12c9d3f9a64c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.4.0/offrig-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fc9a500b4d48fdacc880c3934bb303036c0bca98b02a14e064e726960f46fb50"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.4.0/offrig-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17eb61ce5974a2465b7830d10af8bcb9cdef0257b070171fac4aac8c6a15cb40"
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
