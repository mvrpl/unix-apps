class Rscode < Formula
  desc "Visual Studio Code, rebuilt in Rust"
  homepage "https://rscode.app"
  version "1.150.0.1"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/rokartur/rscode'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/rokartur/rscode/releases/download/v1.150.0.1/RSCode-1.150.0.1-linux-arm64.tar.gz"
      sha256 "4d51f114897e4ae87b33b8fc4232a1c7f33136c931640c8d0925e11cd0b06317"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/rokartur/rscode/releases/download/v1.150.0.1/RSCode-1.150.0.1-linux-x64.tar.gz"
      sha256 "cbd81ce9625a7db346a1c7f3bb67d4654fba4af0d8c5bdfdd1c0aaddd2c76286"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"rscode"
    
  end
end
