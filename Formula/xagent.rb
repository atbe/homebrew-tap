class Xagent < Formula
  desc "Cross-model subagent delegation CLI and MCP server"
  homepage "https://github.com/atbe/xagent"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/xagent/releases/download/v0.4.1/xagent_v0.4.1_darwin_arm64.tar.gz"
      sha256 "feef645cd97caf03274ec2e05638bd512e18135587c491a1e9b7e97b5c6883b1"
    else
      url "https://github.com/atbe/xagent/releases/download/v0.4.1/xagent_v0.4.1_darwin_amd64.tar.gz"
      sha256 "d27daf58acbf828a92031660afd2fe9ad90dc5fe32cb323acd4c168213f5b443"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atbe/xagent/releases/download/v0.4.1/xagent_v0.4.1_linux_arm64.tar.gz"
      sha256 "8b17c9ac6d73a62efead7341b83b5cc8e9f54118e1bd6da6b42015cf5e37a657"
    else
      url "https://github.com/atbe/xagent/releases/download/v0.4.1/xagent_v0.4.1_linux_amd64.tar.gz"
      sha256 "1f5fee3f68836e6b446f543e7ab56a78ff14649ffb5fddc49e74bf4a4394e927"
    end
  end

  def install
    bin.install "xagent"
  end

  test do
    assert_match "xagent", shell_output("#{bin}/xagent version")
  end
end
