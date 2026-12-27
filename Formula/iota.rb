class Iota < Formula
  desc "Bringing the real world to Web3 with a scalable, decentralized and programmable DLT infrastructure"
  homepage "https://github.com/iotaledger/iota"
  version "1.38.2"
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
      url "https://github.com/iotaledger/iota/releases/download/v1.38.2/iota-v1.38.2-linux-arm64.tgz"
      sha256 "a4568510564586cc534676f0243ef4c03e689ad86325aaa7ca0e1e731ee2b107"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/iotaledger/iota/releases/download/v1.38.2/iota-v1.38.2-linux-x86_64.tgz"
      sha256 "159881d826a75cddfb1d9d728f1c7fd80547a50fb88ed2bafa3cf54d68d5a16f"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/iotaledger/iota/releases/download/v1.38.2/iota-v1.38.2-macos-arm64.tgz"
      sha256 "225163fda4550fab9cdf33e212c74c92d176c7326dd2e9a5122b5a2ce3fc53d7"
    end
  end

  def install
    bin.install Dir["*"]
  end
end
