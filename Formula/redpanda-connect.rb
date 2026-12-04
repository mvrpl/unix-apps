class RedpandaConnect < Formula
  desc "Fancy stream processing made operationally mundane"
  homepage "https://docs.redpanda.com/redpanda-connect"
  version "4.121.0"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/redpanda-data/connect'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.121.0/redpanda-connect_4.121.0_linux_arm64.tar.gz"
        sha256 "1b3816fb54bc79ee3697e7d6651052e456b86df83a9ac7e6b67bd92be4a06b52"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.121.0/redpanda-connect_4.121.0_linux_amd64.tar.gz"
        sha256 "6f0002f5e1250454e31b3297225f8ffbf54dc8e24e2103474e2d6d2f78dff315"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.121.0/redpanda-connect_4.121.0_darwin_arm64.tar.gz"
        sha256 "e405b4bf08a2837a46a50e78efda8172257a2f1e6f1c180bc2f2edfb1ce1d4a6"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.121.0/redpanda-connect_4.121.0_darwin_amd64.tar.gz"
        sha256 "e811fcf42369a6204edc06a3d9e0a2b0799ac1d204d0f1766edda01b5be28360"
    end
  end

  def install
    bin.install "redpanda-connect"
  end
end
