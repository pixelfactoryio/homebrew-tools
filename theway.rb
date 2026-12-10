class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.33.0/theway-aarch64-apple-darwin.tar.gz"
    sha256 "dbb01e63b87d00b79d6e7b10e3a464018fb055aafe6ae17042433713845021cc"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.33.0/theway-x86_64-apple-darwin.tar.gz"
    sha256 "e230d93ee1fc00bc2bdd90d1a2d633af661e9237a438a3974d128ed613b22681"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.33.0/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "742de2442dbb7ff2f0292959a20e69e74825420b89264f060ae05a8bbda5e9f0"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.33.0/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "0211270163be09410dac169703ec2c598996d8e5954a17e006443adb91b41eae"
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
