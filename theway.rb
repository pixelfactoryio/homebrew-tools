class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.32.1/theway-aarch64-apple-darwin.tar.gz"
    sha256 "2b1e9f2d08312e3c04c484799e98e264d96273b744eb233d672f02772a459bb6"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.32.1/theway-x86_64-apple-darwin.tar.gz"
    sha256 "cbe7e0fa2a0265dc8e7d26e3bb82f94a43bcaf60533224389275b484db775fec"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.32.1/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "74ebe6f9aaa4ae261972ab0f637b78623dc944a81c5b5aaaf74553a81c711bc8"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.32.1/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "cc42a12759ade87b0b99a3db1f66fc357e7fb84f3c7450223e43d083d8a23628"
  end

  def install
    bin.install "theway"
  end

  def caveats
    <<~EOS
      Run `theway install` to install the Claude Code plugin, and again after each upgrade.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/theway --version").strip
  end
end
