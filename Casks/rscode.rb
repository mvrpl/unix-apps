cask 'rscode' do
  version "1.150.0.1"
  sha256 "8239391aaea77ecfb0cc253ccd0550dd01cda748597ade7a27f38e7aa01b618b"

  url "https://github.com/rokartur/rscode/releases/download/v1.150.0.1/RSCode-1.150.0.1-darwin-arm64.zip"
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
