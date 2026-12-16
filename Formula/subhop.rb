class Subhop < Formula
  desc "Unified, crash-safe account switcher for Claude Code and Antigravity CLIs"
  homepage "https://github.com/atbe/subhop"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.0/subhop_v0.10.0_darwin_arm64.tar.gz"
      sha256 "ab762f96e6882c24fb9f8b084e3cf19e48fdf2b4b425cb985d829789c9e730b9"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.0/subhop_v0.10.0_darwin_amd64.tar.gz"
      sha256 "1db3a0a4f69240f7a0239aa26de747302b0fa64573d64b9612a060a35eb8e61f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.0/subhop_v0.10.0_linux_arm64.tar.gz"
      sha256 "a40d8527487448307a84d0008f2d03355c7db88edc1e95b2442a35ba0015e069"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.0/subhop_v0.10.0_linux_amd64.tar.gz"
      sha256 "26d203227c4a87ab558b6d7316ebbebd600490c5da868969b1f58066bd3c21ff"
    end
  end

  def install
    bin.install "subhop"
  end

  test do
    assert_match "subhop", shell_output("#{bin}/subhop version")
  end
end
