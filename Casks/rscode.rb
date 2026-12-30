cask 'rscode' do
  version "1.151.0.6"
  sha256 "c4923648e276e00bcb4942754e9f2ee3308082ee6b73511ddc4e9058403d2c67"

  url "https://github.com/rokartur/rscode/releases/download/v1.151.0.6/RSCode-1.151.0.6-darwin-arm64.zip"
  name "RSCode"
  homepage "https://rscode.app"
  desc "Visual Studio Code, rebuilt in Rust"

  auto_updates false
  depends_on arch: :arm64

  app "RSCode.app"

  livecheck do
      url 'https://github.com/rokartur/rscode'
      regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
      strategy :github_latest
  end
end
