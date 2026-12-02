class Offrig < Formula
  desc "Offload local commands onto snapshotted remote containers and VMs"
  homepage "https://github.com/spiritledsoftware/offrig"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.3.1/offrig-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "1c6b9b59202cb168c96fa23d741f7cc66bffd184407d656f7f77055c184ad4a6"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.3.1/offrig-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "5f4d962668c283fecea4cd3642b95e1c5af0609eaa29423c83b72410a1900d6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.3.1/offrig-v0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7512d0de31b99c1ec3292e8d5dd109a1973617e040c46cdfd7d4c191ddab55cc"
    else
      url "https://github.com/spiritledsoftware/offrig/releases/download/v0.3.1/offrig-v0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3005de4ef474bdef3b94af896c975870cb64926072d6ce5e7ed030d45c2869f"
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
