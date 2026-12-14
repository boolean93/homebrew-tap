class Diskwatch < Formula
  desc "Ultra-lightweight 24/7 macOS disk-write monitor, alert daemon, and file attribution tool"
  homepage "https://github.com/boolean93/diskwatch"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/boolean93/diskwatch/releases/download/v0.1.0/diskwatch-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "0a540b3ad9d20fe2448cd0bd90a4a182b4063f0c3cb72066a99c573d94b045f6"
    else
      url "https://github.com/boolean93/diskwatch/releases/download/v0.1.0/diskwatch-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "34e30fb9c966abfb16e9dd2679df611849319583a16afb8897711582b0e72148"
    end
  end

  def install
    bin.install "diskwatch"
  end

  def caveats
    <<~EOS
      Start 24/7 background monitoring (LaunchAgent):
        diskwatch start
      View JSON threshold config:
        diskwatch config
    EOS
  end

  test do
    assert_match "diskwatch", shell_output("#{bin}/diskwatch --version")
  end
end
