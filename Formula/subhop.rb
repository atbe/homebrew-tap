class Subhop < Formula
  desc "Unified, crash-safe account switcher for Claude Code and Antigravity CLIs"
  homepage "https://github.com/atbe/subhop"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.4.0/subhop_v0.4.0_darwin_arm64.tar.gz"
      sha256 "b789a9434e323c5215b40627296abbd73a6131b5702098056368341ffc819728"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.4.0/subhop_v0.4.0_darwin_amd64.tar.gz"
      sha256 "103ac02befc7d1cdbe44d9b429631a30f2f642dc40a35bb33d10b398978c81a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.4.0/subhop_v0.4.0_linux_arm64.tar.gz"
      sha256 "49d470679ff087af8dfded0531bae9ae62286702b90b15ded36edb1272756a6c"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.4.0/subhop_v0.4.0_linux_amd64.tar.gz"
      sha256 "f63f13880eb604ad76d2c97a83b7fbd44b06612a80a08203db38028fe9be242b"
    end
  end

  def install
    bin.install "subhop"
  end

  test do
    assert_match "subhop", shell_output("#{bin}/subhop version")
  end
end
