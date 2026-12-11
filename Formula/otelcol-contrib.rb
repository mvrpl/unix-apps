class OtelcolContrib < Formula
  desc "OpenTelemetry Collector Contrib"
  homepage "https://github.com/open-telemetry/opentelemetry-collector-releases"
  version "0.167.0"
  license "Apache-2.0"

  livecheck do
    url :homepage
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.167.0/otelcol-contrib_0.167.0_linux_amd64.tar.gz"
    sha256 "d18d46290e760f6bdd3bed1a5d867e3431609532f429976d70082f37418872b8"
  end

  if OS.mac?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.167.0/otelcol-contrib_0.167.0_darwin_arm64.tar.gz"
      sha256 "0b4da1f3a069c99d4c065ddead9247c8a10a85c10879b439231ff4057db1b798"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.167.0/otelcol-contrib_0.167.0_darwin_amd64.tar.gz"
      sha256 "9178fbdcd8ea5a1cad80bb5bfa9d5c979304967e5a76444bb540e439a562e788"
    end
  end

  def install
    bin.install "otelcol-contrib"
  end
end
