cask 'rustyrar' do
  version "0.3.21"
  sha256 "567009100adb616e365ec59fa44824f27cb6ab5ae107d21770bc38646e664a50"

  url "https://github.com/Sujalx77/Rustyrar/releases/download/v0.3.21/RustyRAR-v0.3.21-macos-universal.dmg"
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
