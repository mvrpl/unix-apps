cask 'rscode' do
  version "1.151.0.4"
  sha256 "7f093ca55309f7a580dd183bdca15a8efb918dfe1631d8b0366bcb8299950ea3"

  url "https://github.com/rokartur/rscode/releases/download/v1.151.0.4/RSCode-1.151.0.4-darwin-arm64.zip"
  name "RSCode"
  homepage "https://rscode.app"
  desc "Visual Studio Code, rebuilt in Rust"

  auto_updates true

  app "RSCode.app"

  livecheck do
      url 'https://github.com/rokartur/rscode'
      regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
      strategy :github_latest
  end
end
