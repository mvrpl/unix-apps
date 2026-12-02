class Iota < Formula
  desc "Bringing the real world to Web3 with a scalable, decentralized and programmable DLT infrastructure"
  homepage "https://github.com/iotaledger/iota"
  version "1.37.0"
  license "Apache-2.0"

  livecheck do
    url 'https://api.github.com/repos/iotaledger/iota/releases'
    regex(/^v([\d\.]+)$/i)
    strategy :json do |json, regex|
      json.map do |release|
        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on "postgresql"
  depends_on "libpq"

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/iotaledger/iota/releases/download/v1.37.0/iota-v1.37.0-linux-arm64.tgz"
      sha256 "d1b92f6378934d42b4eb3a036a2f2880178347a2424c5a6e38b552b09c887db5"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/iotaledger/iota/releases/download/v1.37.0/iota-v1.37.0-linux-x86_64.tgz"
      sha256 "8369ffc37d2079fcd2b6d41edab0d15a60aed809d4459f7bb47661a96528d103"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/iotaledger/iota/releases/download/v1.37.0/iota-v1.37.0-macos-arm64.tgz"
      sha256 "a4e3e6b189c57f3f46418123d6d4cdb030795f1bd1da53eff4e1e806013a6ac9"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
