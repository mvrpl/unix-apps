class RedpandaConnect < Formula
  desc "Fancy stream processing made operationally mundane"
  homepage "https://docs.redpanda.com/redpanda-connect"
  version "4.125.0"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/redpanda-data/connect'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.125.0/redpanda-connect_4.125.0_linux_arm64.tar.gz"
        sha256 "b94c205e6b2a308248e4eab6aaf64061cbfed559983d157aa5f6f08274a9c454"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.125.0/redpanda-connect_4.125.0_linux_amd64.tar.gz"
        sha256 "3ef41b045814c6aefd4c1c0b3f2609b035545c67b304a73749068db1e8e7abfc"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.125.0/redpanda-connect_4.125.0_darwin_arm64.tar.gz"
        sha256 "9bd5fd6f4a295194e0404c180c25355979fa9d3301e49c8ec70ad2d918f7b9de"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.125.0/redpanda-connect_4.125.0_darwin_amd64.tar.gz"
        sha256 "ed1bfa644f0f19513a2de1ab6551b077a4b34efca09e44ef5c3e823fb6b00d20"
    end
  end

  def install
    bin.install "redpanda-connect"
  end
end
