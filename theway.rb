class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  version "0.28.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.1/theway-aarch64-apple-darwin.tar.gz"
    sha256 "207c71774774ff1607662cadc90bc411995ce61eec97b7ae073dbde131b56095"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.1/theway-x86_64-apple-darwin.tar.gz"
    sha256 "736ab4b59912443256ba784c8a1c0ae8ca83ff0eccde357ad8fb7b71274e475d"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.1/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "c41289497530face4dc8ca1ecc6ae9edbca99fc0fd1e9a3cc269704e8976175d"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.28.1/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "14137ec0a2342c0e71a3baa22aeb2be6d350c6e7cde90609a86ac1ab88fd3b2a"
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
