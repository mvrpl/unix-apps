class ClioServer < Formula
  desc "An XRP Ledger API Server"
  homepage "https://github.com/XRPLF/clio"
  version "2.9.0"
  license "ISC"

  livecheck do
    url :homepage
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    url "https://github.com/XRPLF/clio/releases/download/2.9.0/clio_server_Linux_Release_gcc.zip"
    sha256 "1bde2ba6c2a3bb75b94d89e061390be28cad5dda4c5d648b85984e3d9ef0a787"
  end

  if OS.mac?
    url "https://github.com/XRPLF/clio/releases/download/2.9.0/clio_server_macOS_Release_apple-clang.zip"
    sha256 "ec44fac716f634964bffe355e3f29b7845ad217303b7ff5ead5a79d2ab1a9ecb"
  end

  def install
    bin.install "clio_server" => "clio-server"
  end
end
