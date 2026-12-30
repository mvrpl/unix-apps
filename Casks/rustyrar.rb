cask 'rustyrar' do
  version "0.3.16"
  sha256 "91d9f85cc5a6b82dcae9d49fa1cededa6021cdd40dea47d209dfc5df2b3a9ef8"

  url "https://github.com/Sujalx77/Rustyrar/releases/download/v0.3.16/RustyRAR-v0.3.16-macos-universal.dmg"
  name "RustyRAR"
  homepage "https://sujalx77.github.io/Rustyrar"
  desc "Fast, memory-safe, multi-threaded desktop archive manager built in Rust and Tauri v2"

  auto_updates false

  app "RustyRAR.app"

  livecheck do
      url 'https://github.com/Sujalx77/Rustyrar'
      regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
      strategy :github_latest
  end
end
