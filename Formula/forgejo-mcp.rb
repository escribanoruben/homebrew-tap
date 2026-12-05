# typed: false
# frozen_string_literal: true

class ForgejoMcp < Formula
  desc "MCP server for Forgejo/Gitea: issues, PRs, repo and labels with repo scoping"
  homepage "https://github.com/escribanoruben/forgejo-mcp"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/escribanoruben/forgejo-mcp/releases/download/v0.1.0/forgejo-mcp_0.1.0_darwin_amd64.tar.gz"
      sha256 "e6e14b8ce20f441f15b63f37c985950aa80e8aeec9f84e1cb1d2e93bf1074cef"
    end
    on_arm do
      url "https://github.com/escribanoruben/forgejo-mcp/releases/download/v0.1.0/forgejo-mcp_0.1.0_darwin_arm64.tar.gz"
      sha256 "987fcc01bc6ce7c7b5ba247b44982d17a0b3039798e078488887bb7606c88cad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/escribanoruben/forgejo-mcp/releases/download/v0.1.0/forgejo-mcp_0.1.0_linux_amd64.tar.gz"
      sha256 "e411f546a41aae12116a7a27143049b41e7922e5625b0b2771542342a818c3eb"
    end
    on_arm do
      url "https://github.com/escribanoruben/forgejo-mcp/releases/download/v0.1.0/forgejo-mcp_0.1.0_linux_arm64.tar.gz"
      sha256 "5e154296bbe4fe254d1363c30150a253263f5d34143563075d9f0e85d936c49a"
    end
  end

  def install
    bin.install "forgejo-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forgejo-mcp -version")
  end
end
