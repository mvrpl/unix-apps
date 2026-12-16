cask 'rscode' do
  version "1.151.0.1"
  sha256 "0798c3893e60a6874e09adb0feed65b506fa84f4466dbf55c7fba49f950821ce"

  url "https://github.com/rokartur/rscode/releases/download/v1.151.0.1/RSCode-1.151.0.1-darwin-arm64.zip"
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
