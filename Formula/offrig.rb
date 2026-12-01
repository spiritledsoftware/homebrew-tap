class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.1.0/offrig-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "52cf5e5e06c46b37d56d4f18ea0bdf8b4823b87c0c5715b3421d069e9d3a96d3"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.1.0/offrig-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "d5a959476f87ae7c50df6d5d96255705f8867f8ce2e3b4f0e6a166a231a69630"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.1.0/offrig-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6b77f7c2efb0566cffa2d98ed49bd4d8f94a8493844b98fcc633d1d9db833f8"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.1.0/offrig-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54e18184f11f278143893710e1d3b4607e142d7bf4cdc2f8a25178bc78888863"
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
