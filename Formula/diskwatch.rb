class Diskwatch < Formula
  desc "Ultra-lightweight 24/7 macOS disk-write monitor, alert daemon, and file attribution tool"
  homepage "https://github.com/boolean93/diskwatch"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/boolean93/diskwatch/releases/download/v0.1.1/diskwatch-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "49a85e2a79b466c120dd41b891dc57a831e74a06eddd1c109bea177fd2890278"
    else
      url "https://github.com/boolean93/diskwatch/releases/download/v0.1.1/diskwatch-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "22f9841f57c439de312dfd17ff5b4bf5bd99e79c301537b4344ecc0fe2577046"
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
