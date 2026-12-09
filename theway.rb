class Theway < Formula
  desc "Claude Code plugin for workflows of prompts"
  homepage "https://github.com/pixelfactoryio/theway"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.32.0/theway-aarch64-apple-darwin.tar.gz"
    sha256 "557cf68039c8b43550e247cfa919fe3fe56d69d4dfbd610268a23d33ecdad6d9"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.32.0/theway-x86_64-apple-darwin.tar.gz"
    sha256 "4ebdaf1707e0e1db865daded55de52689df36513c5a688b8dca6995666c9d640"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.32.0/theway-aarch64-unknown-linux-musl.tar.gz"
    sha256 "34bf863277b282fd3ad6b279bfdf74c7c4e029246b824563d13d7f9908599a21"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/pixelfactoryio/theway/releases/download/v0.32.0/theway-x86_64-unknown-linux-musl.tar.gz"
    sha256 "7363b76ffa3a8819bd459d83185a906ad679cb8a8fd4909bc78bc3870b86f28a"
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
