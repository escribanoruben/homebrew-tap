# typed: false
# frozen_string_literal: true

class OdooMcp < Formula
  desc "MCP server for Odoo projects and tasks (JSON-RPC over stdio)"
  homepage "https://github.com/escribanoruben/odoo_mcp"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/escribanoruben/odoo_mcp/releases/download/v0.5.0/odoo-mcp_0.5.0_darwin_amd64.tar.gz"
      sha256 "fe96b3fb8d81d0193ce1c023f2bade14edf23c40540d2d397b8a2252244c84e0"
    end
    on_arm do
      url "https://github.com/escribanoruben/odoo_mcp/releases/download/v0.5.0/odoo-mcp_0.5.0_darwin_arm64.tar.gz"
      sha256 "c9b76d94503fabc4d6fab175653cbbc371561e05709f1071cfbb3a86bac270b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/escribanoruben/odoo_mcp/releases/download/v0.5.0/odoo-mcp_0.5.0_linux_amd64.tar.gz"
      sha256 "7e4272bd9b0171884b8d571912dd57afe5d671ebc52b23b9bfe4d0f93ae5e6f1"
    end
    on_arm do
      url "https://github.com/escribanoruben/odoo_mcp/releases/download/v0.5.0/odoo-mcp_0.5.0_linux_arm64.tar.gz"
      sha256 "ba6516433767fe54dd206850bcc13e64e3957018bec80e118530dbd8cef6c63b"
    end
  end

  def install
    bin.install "odoo-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/odoo-mcp -version")
  end
end