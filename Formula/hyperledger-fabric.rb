class HyperledgerFabric < Formula
  desc "Hyperledger Fabric is an enterprise-grade permissioned distributed ledger framework for developing solutions and applications"
  homepage "https://github.com/hyperledger/fabric"
  version "3.1.6"
  license "Apache-2.0"

  livecheck do
    url :homepage
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/hyperledger/fabric/releases/download/v3.1.6/hyperledger-fabric-linux-arm64-3.1.6.tar.gz"
      sha256 "585d8d9b29bbbd7285b82254666f8bb20424b2300cf5f2d725e31b6b82d38948"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/hyperledger/fabric/releases/download/v3.1.6/hyperledger-fabric-linux-amd64-3.1.6.tar.gz"
      sha256 "dc584e8fad0d0ca0697a27f693b54dde75e7cef5c493e16572f83b3979495837"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/hyperledger/fabric/releases/download/v3.1.6/hyperledger-fabric-darwin-arm64-3.1.6.tar.gz"
      sha256 "77eff06cd275abf9c65c14c301858b7b11c24c4fe2f7767871860b1613e99050"
    end

    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/hyperledger/fabric/releases/download/v3.1.6/hyperledger-fabric-darwin-amd64-3.1.6.tar.gz"
      sha256 "cc2e93c99a80658424532c91fe652495dc4213d87887aa8fd9f3a015efb91735"
    end
  end

  def install
    bin.install Dir["./bin/*"]
  end
end
