class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.30.0/theway-aarch64-apple-darwin.tar.gz"
    sha256 "45ae4db9b9ada9ceabd13420d06f075540d3d8f86ecf4028af40e67f1080833f"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.30.0/theway-x86_64-apple-darwin.tar.gz"
    sha256 "4f2b60e80de091d87e2777f0afd3ce7357fd281cd6ee7b56b640adf880ec2f78"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.30.0/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "4e75b7fd4b9b375449d03b51833be885cc1d11a543b280db6fd70911128e9eaf"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.30.0/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "1b0f709bec7e11bb116a821436d30a73beee3099e6b7a77e24aa427e674fcccb"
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
