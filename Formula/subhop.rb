class Subhop < Formula
  desc "Unified, crash-safe account switcher for Claude Code and Antigravity CLIs"
  homepage "https://github.com/atbe/subhop"
  version "0.10.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.2/subhop_v0.10.2_darwin_arm64.tar.gz"
      sha256 "8f7c1ba010452189aededa905219575bb96a221b9828ee5dcada58ac449fdc5e"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.2/subhop_v0.10.2_darwin_amd64.tar.gz"
      sha256 "bfd14b86f6557f237045dec6d1e478f28e24b4cc2d33c278e83b54b9e3d9b6e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.2/subhop_v0.10.2_linux_arm64.tar.gz"
      sha256 "72ebb445be3284797fc861d7b8296daf2b68866171d1df46daa756c8554c1bc9"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.2/subhop_v0.10.2_linux_amd64.tar.gz"
      sha256 "542084cf11aa4313fb3dbc29a5ee1e3127abd25ae59a1ffa7dcae49649607945"
    end
  end

  def install
    bin.install "subhop"
  end

  test do
    assert_match "subhop", shell_output("#{bin}/subhop version")
  end
end
