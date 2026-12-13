class RedpandaConnect < Formula
  desc "Fancy stream processing made operationally mundane"
  homepage "https://docs.redpanda.com/redpanda-connect"
  version "4.123.0"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/redpanda-data/connect'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.123.0/redpanda-connect_4.123.0_linux_arm64.tar.gz"
        sha256 "452865842b5995ba650982c54765ee7bf7865bafdf8ae16fdbcf1a3e72f43efd"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.123.0/redpanda-connect_4.123.0_linux_amd64.tar.gz"
        sha256 "0b1e3b37ea6e7e733a75b92d71d4d3ed685ee29b0a83fd6647e511864dbf8869"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.123.0/redpanda-connect_4.123.0_darwin_arm64.tar.gz"
        sha256 "6e7949cf0b1b11b0d897f10213a6016dc26c3879382946986b8efbbec0bc04fc"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.123.0/redpanda-connect_4.123.0_darwin_amd64.tar.gz"
        sha256 "15c5df2de36f0f71f23589395dbd3fe43c51afca2d611206ea4ba3585e083f90"
    end
  end

  def install
    bin.install "redpanda-connect"
  end
end
