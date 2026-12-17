cask 'rscode' do
  version "1.151.0.3"
  sha256 "330f4b5f87783bfe45c67f1d2613dea91facc72f18aa24d4611ddfffb3323184"

  url "https://github.com/rokartur/rscode/releases/download/v1.151.0.3/RSCode-1.151.0.3-darwin-arm64.zip"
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
