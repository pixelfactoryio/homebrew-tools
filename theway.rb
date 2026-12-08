class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.31.0/theway-aarch64-apple-darwin.tar.gz"
    sha256 "b1534320cc43b4b1b1a1024aeb2b6ec41ba362bb808024df3aa30d15cc41d9c1"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.31.0/theway-x86_64-apple-darwin.tar.gz"
    sha256 "f7790276a31fd454805b74ba5fff41693a82ca86a67768aaab7a425330dfefec"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.31.0/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "dedd1bb18b9b79e15d7e761cf9597bc92c06ad25f40d2e814e1f52316afba1e0"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.31.0/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "63f91c3eba7c5510adff12c4a9bf95ccd71ca7c0ee4e814c8a8dd68d745075a1"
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
