class RedpandaConnect < Formula
  desc "Fancy stream processing made operationally mundane"
  homepage "https://docs.redpanda.com/redpanda-connect"
  version "4.122.0"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/redpanda-data/connect'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.122.0/redpanda-connect_4.122.0_linux_arm64.tar.gz"
        sha256 "0c85e262e91e3f3e5b1b8042d17aede41e90b1b2b6e7bfa97ef49a0d5755c2a5"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.122.0/redpanda-connect_4.122.0_linux_amd64.tar.gz"
        sha256 "6ccfa47ea06bca0b365cb47be6eaceaf1376ee60a8bc901365fdfb10101d0574"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.122.0/redpanda-connect_4.122.0_darwin_arm64.tar.gz"
        sha256 "7e568604cadd44654b02e3d79d37976e5b3e722c5c3961769793a899c7a31fd1"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
        url "https://github.com/redpanda-data/connect/releases/download/v4.122.0/redpanda-connect_4.122.0_darwin_amd64.tar.gz"
        sha256 "7a2c8378d3f0dcfd63b84705296bb7423f11717b31f2bec5759add1c980465e1"
    end
  end

  def install
    bin.install "redpanda-connect"
  end
end
