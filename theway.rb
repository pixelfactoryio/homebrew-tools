class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.2/theway-aarch64-apple-darwin.tar.gz"
    sha256 "1df49d95d637fedd0d392020fffdf7b7b47eeb25c79e8eb0ed810ec87b233886"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.2/theway-x86_64-apple-darwin.tar.gz"
    sha256 "5546b6f101b67c7e1aaed7af006a101e2492d59ea463a20678f170deb0c21c2b"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.2/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "615523bfd775a428cd901f7c75833793cb846fedbffd0036993e2bd91d7cb2ec"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.2/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "76d5ff623f07a7ad9c904b73bf960f214032a14c598a3f61778a66905df516a7"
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
