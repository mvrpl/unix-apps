class RedpandaConnect < Formula
  desc "Fancy stream processing made operationally mundane"
  homepage "https://docs.redpanda.com/redpanda-connect"
  version "4.124.0"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/redpanda-data/connect'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.124.0/redpanda-connect_4.124.0_linux_arm64.tar.gz"
        sha256 "67c7353029f1ec2106f46bc44b9add27c07485b02c02a6a9e8d9792c2dc4dcee"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.124.0/redpanda-connect_4.124.0_linux_amd64.tar.gz"
        sha256 "08e2db1bc3bfc6a23759294f3a3c7a994fc34fc96f603fc5b36499f8c182cf4b"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.124.0/redpanda-connect_4.124.0_darwin_arm64.tar.gz"
        sha256 "8dcf7201ca9338c8f9be6983b66ff69303bebdb8dd7f7617bad0df4ad4f3ab82"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.124.0/redpanda-connect_4.124.0_darwin_amd64.tar.gz"
        sha256 "61bd173a7b5dc82db1a4744e4d0b4e8a1018ffaaea6daada33a6d1437e19b26d"
    end
  end

  def install
    bin.install "redpanda-connect"
  end
end
