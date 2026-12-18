class Subhop < Formula
  desc "Unified, crash-safe account switcher for Claude Code and Antigravity CLIs"
  homepage "https://github.com/atbe/subhop"
  version "0.10.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.4/subhop_v0.10.4_darwin_arm64.tar.gz"
      sha256 "32de87dce4195e208a014fc77b86de01e8364ef726f9011ce09b1fb81c732ada"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.4/subhop_v0.10.4_darwin_amd64.tar.gz"
      sha256 "dbb519b65a19f35d33842067459cfb57e3e225fd3ccc01d79fd110c185a3c2fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/subhop/releases/download/v0.10.4/subhop_v0.10.4_linux_arm64.tar.gz"
      sha256 "4d127d17f215c3aeac98699b2745f5d9b22908fa6327beaea4ac3a32e2995894"
    else
      url "https://github.com/atbe/subhop/releases/download/v0.10.4/subhop_v0.10.4_linux_amd64.tar.gz"
      sha256 "b3f164ff80f2b53ec7667a9ca2f85911a95a0c40f348e19ac0cbacd9a1ea7286"
    end
  end

  def install
    bin.install "subhop"
  end

  test do
    assert_match "subhop", shell_output("#{bin}/subhop version")
  end
end
