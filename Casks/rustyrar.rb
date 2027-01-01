cask 'rustyrar' do
  version "0.3.23"
  sha256 "047073cc3fb613ffc8551688fd1d500d367dddac2096720058afd09679246edf"

  url "https://github.com/Sujalx77/Rustyrar/releases/download/v0.3.23/RustyRAR-v0.3.23-macos-universal.dmg"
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
