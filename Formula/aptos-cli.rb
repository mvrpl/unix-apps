class AptosCli < Formula
  desc "Aptos is a layer 1 blockchain built to support the widespread use of blockchain through better technology and user experience"
  homepage "https://aptosfoundation.org"
  version "9.7.0"
  license "Apache-2.0"

  livecheck do
    url 'https://api.github.com/repos/aptos-labs/aptos-core/releases'
    regex(/^aptos-cli-v([\d\.]+)$/i)
    strategy :json do |json, regex|
      json.map do |release|
        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/aptos-labs/aptos-core/releases/download/aptos-cli-v9.7.0/aptos-cli-9.7.0-Linux-aarch64.zip"
      sha256 "83fe896fa22642432d82424bd14c1ae198a975bdbe36277e64dd4cc367850c5c"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/aptos-labs/aptos-core/releases/download/aptos-cli-v9.7.0/aptos-cli-9.7.0-Linux-x86_64.zip"
      sha256 "dc75cbd6f60c98201e1f17d1ea0e431c8fb9d89e43b1b595debe0f20f6a5a787"
    end
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/aptos-labs/aptos-core/releases/download/aptos-cli-v9.7.0/aptos-cli-9.7.0-macOS-arm64.zip"
      sha256 "153426c0d2887ba366c0dc92d16c9ae7cf8c3adfec92137ff19d3633b1f82cdd"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/aptos-labs/aptos-core/releases/download/aptos-cli-v9.7.0/aptos-cli-9.7.0-macOS-x86_64.zip"
      sha256 "1a64cb20b8fbae1887e2231d4b6c51a789b2c46b4cad355204721b9227d75358"
    end
  end

  def install
    bin.install "aptos"
  end
end
