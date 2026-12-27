cask 'rustyrar' do
  version "0.3.13"
  sha256 "0fbdc997b7acebca6231983ec142c440caa93bab3c839ec21cedcd751eabf299"

  url "https://github.com/Sujalx77/Rustyrar/releases/download/v0.3.13/RustyRAR-v0.3.13-macos-arm64.dmg"
  name "RustyRAR"
  homepage "https://sujalx77.github.io/Rustyrar"
  desc "Fast, memory-safe, multi-threaded desktop archive manager built in Rust and Tauri v2"

  auto_updates true
  depends_on arch: :arm64

  app "RustyRAR.app"

  livecheck do
      url 'https://github.com/Sujalx77/Rustyrar'
      regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
      strategy :github_latest
  end
end
