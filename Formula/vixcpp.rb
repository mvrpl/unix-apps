class Vixcpp < Formula
  desc "A modern runtime for building and running C++ applications"
  homepage "https://vixcpp.com"
  version "3.0.2"
  license "MIT"

  livecheck do
    url 'https://github.com/vixcpp/vix'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/vixcpp/vix/releases/download/v3.0.2/vix-x86_64-linux-gnu-3.0.2.tar.gz"
      sha256 "baf3fcb97caba37ee2e983e34b7d9d64265109ad88ed06c67fa18d10e9277412"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vixcpp/vix/releases/download/v3.0.2/vix-aarch64-linux-gnu-3.0.2.tar.gz"
      sha256 "0c2b1dda2c3dad649d3c6ab6b4a19d99ef7eb19c280f1b70352762d08fc0391a"
    end
  end

  if OS.mac?
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/vixcpp/vix/releases/download/v3.0.2/vix-x86_64-macos-3.0.2.tar.gz"
      sha256 "97949025a973acf6b1ff297eee7631d148c360c228b4b1ad97299d0eb8435b30"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/vixcpp/vix/releases/download/v3.0.2/vix-aarch64-macos-3.0.2.tar.gz"
      sha256 "c0229ff15f852d2a639379c5123c1a1a1eb21e9f54d47a5bea6b21e358f39d85"
    end
  end

  def install
    bin.install Dir["./bin/*"]
  end
end
