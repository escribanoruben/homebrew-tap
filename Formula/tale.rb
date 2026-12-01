# typed: false
# frozen_string_literal: true

class Tale < Formula
  desc "CLI for Tales Vault System: CSPRNG passwords and memorable mnemonic phrases"
  homepage "https://github.com/escribanoruben/tale"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/escribanoruben/tale/releases/download/v0.2.0/tale_0.2.0_darwin_amd64.tar.gz"
      sha256 "382f4b3c3b4787477de13f672ff7d77698e044f6630ecff3bcf15199852db61d"
    end
    on_arm do
      url "https://github.com/escribanoruben/tale/releases/download/v0.2.0/tale_0.2.0_darwin_arm64.tar.gz"
      sha256 "a94ddf892c4a77d71051c4f296f7d8d2469080160ccc4c6fee7383d6410862d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/escribanoruben/tale/releases/download/v0.2.0/tale_0.2.0_linux_amd64.tar.gz"
      sha256 "44ff9618297de7b3100cccfd9c75edc3d381ed1cacbc0fea16dd57b3edf58ba1"
    end
    on_arm do
      url "https://github.com/escribanoruben/tale/releases/download/v0.2.0/tale_0.2.0_linux_arm64.tar.gz"
      sha256 "37c450a3e1d8ffa12afa21f7ab4a08c65dd92873274909ab8b4a4d466486290c"
    end
  end

  def install
    bin.install "tale"
  end

  test do
    system "#{bin}/tale", "version"
  end
end