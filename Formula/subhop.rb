class Subhop < Formula
  desc "Unified, crash-safe account switcher for Claude Code and Antigravity CLIs"
  homepage "https://github.com/atbe/subhop"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.3.0/subhop_v0.3.0_darwin_arm64.tar.gz"
      sha256 "5e3621d0900ca4c56242419242dfdd901d04b026ac85bd0742db76b33040de48"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.3.0/subhop_v0.3.0_darwin_amd64.tar.gz"
      sha256 "7eb3256e4ae9f2ad8d75b06cb9fd39dfeb065f6c1b38e9a9bd4b7b19b4198822"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.3.0/subhop_v0.3.0_linux_arm64.tar.gz"
      sha256 "3a3d4ad433cf9ddcc637094f7a184e7f1f3ec410e31909ce1938869a0cadf52d"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.3.0/subhop_v0.3.0_linux_amd64.tar.gz"
      sha256 "acdbf439ef8e121f4b1110a2ee6c1fe1694b047ed596f7a989eb575128f452a9"
    end
  end

  def install
    bin.install "subhop"
  end

  test do
    assert_match "subhop", shell_output("#{bin}/subhop version")
  end
end
