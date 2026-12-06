class Xagent < Formula
  desc "Cross-model subagent delegation CLI and MCP server"
  homepage "https://github.com/atbe/xagent"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/xagent/releases/download/v0.4.0/xagent_v0.4.0_darwin_arm64.tar.gz"
      sha256 "6dbe2d018283b3ee0c3d118da70f9b7001cbe709b1ba885c09c00298dc64c33e"
    else
      url "https://github.com/atbe/xagent/releases/download/v0.4.0/xagent_v0.4.0_darwin_amd64.tar.gz"
      sha256 "3e6ef646953f74fefdefe7a2aad9becbd2902fc9fa6b3686f426a151e2457391"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/xagent/releases/download/v0.4.0/xagent_v0.4.0_linux_arm64.tar.gz"
      sha256 "cd352e31206dc32bbc80a4ede1bd40076cd39a121b5716d0bc7bd55070610009"
    else
      url "https://github.com/atbe/xagent/releases/download/v0.4.0/xagent_v0.4.0_linux_amd64.tar.gz"
      sha256 "de5fb6fd6865e005243302d3f3c0cc4fc1f1a62414787328be754d5ed6f72361"
    end
  end

  def install
    bin.install "xagent"
  end

  test do
    assert_match "xagent", shell_output("#{bin}/xagent version")
  end
end
