cask 'rustyrar' do
  version "0.3.24"
  sha256 "3be2abc3876974b75a2aac8ec1ea6054b89ea097714c7a19ee51730ea7f2eba9"

  url "https://github.com/Sujalx77/Rustyrar/releases/download/v0.3.24/RustyRAR-v0.3.24-macos-universal.dmg"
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
