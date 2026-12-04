class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.29.0/theway-aarch64-apple-darwin.tar.gz"
    sha256 "71bc636b26f88b82f39bb7ab4ba10efe27cb3adafb819ff997375c88b185a0a5"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.29.0/theway-x86_64-apple-darwin.tar.gz"
    sha256 "0b2d1bacc9980565c9db7a7e76a945d1102e3c0e1b91e0660584497ff923a622"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.29.0/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "1bd8703d9a0ea4ded3aef235eb44ea6445b18bb93ce6cacd75fc6a2bc28cee31"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.29.0/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "ab4d664803e194dc6ec45a147227712688e15a4ce4d0ddad50d7713600e125f4"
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
