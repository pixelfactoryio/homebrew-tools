class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  version "0.28.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.0/theway-aarch64-apple-darwin.tar.gz"
    sha256 "7d2b21c9bc2bdaada2ca82a93e1a1f3d0e510bb8c34329d6305b68cc16eff97a"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.0/theway-x86_64-apple-darwin.tar.gz"
    sha256 "e014079f2f388e7700b82d42bc155c88a3001697fbdb065e9d40894d4b53224d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.0/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "afeed9930c26a278fee644d9a9311bcfa5392572303fd590e6130f1a3bb61b79"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.0/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "605d04875430a45cd1742978fadee5b8c803fc932bd9c1106f7a12bf28909c1a"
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
