cask 'rscode' do
  version "1.151.0.5"
  sha256 "5ca6c4f791cfd3e8e1f9e1ed0463c2b95e01f5b8c295b16280d05745202a75eb"

  url "https://github.com/rokartur/rscode/releases/download/v1.151.0.5/RSCode-1.151.0.5-darwin-arm64.zip"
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
