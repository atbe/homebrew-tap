class Subhop < Formula
  desc "Unified, crash-safe account switcher for Claude Code and Antigravity CLIs"
  homepage "https://github.com/atbe/subhop"
  version "0.10.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.3/subhop_v0.10.3_darwin_arm64.tar.gz"
      sha256 "25ac8fcbae407fc8e668d26124b9c63dafd6af0633309bbd267db00ee6546075"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.3/subhop_v0.10.3_darwin_amd64.tar.gz"
      sha256 "4f6c361c851294c166994c183ca08114e69db43ec4a8ef5040179236c2a7441d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.3/subhop_v0.10.3_linux_arm64.tar.gz"
      sha256 "5ffc09aadcf39b935ed754bea2b584418767d04be69ed1d893cef3f6f5ae140e"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.3/subhop_v0.10.3_linux_amd64.tar.gz"
      sha256 "55ce178bd3bac821b79293e4b45f411beef2669833e035a25e5d5be4494d1521"
    end
  end

  def install
    bin.install "subhop"
  end

  test do
    assert_match "subhop", shell_output("#{bin}/subhop version")
  end
end
