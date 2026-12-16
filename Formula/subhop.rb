class Subhop < Formula
  desc "Unified, crash-safe account switcher for Claude Code and Antigravity CLIs"
  homepage "https://github.com/atbe/subhop"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.1/subhop_v0.10.1_darwin_arm64.tar.gz"
      sha256 "c32a4fb33fbf79818ad9a8a3e392e53f0f74a5871ee4c448acafcade4aad60fd"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.1/subhop_v0.10.1_darwin_amd64.tar.gz"
      sha256 "3ff8907db99a2564ef0db74784d428141762b77374e48707f770fd3ec3578b67"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.1/subhop_v0.10.1_linux_arm64.tar.gz"
      sha256 "345b62a31ed03d08d4bb284b3ea007771a0544e826ee591fb1d151cb43104c35"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.1/subhop_v0.10.1_linux_amd64.tar.gz"
      sha256 "d7d4fe35463fbf0d81cff82314d4fb8b5e56c578a1f4b07f967b182d410e1ecb"
    end
  end

  def install
    bin.install "subhop"
  end

  test do
    assert_match "subhop", shell_output("#{bin}/subhop version")
  end
end
