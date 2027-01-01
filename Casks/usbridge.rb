cask 'usbridge' do
  version "3.2.109"
  sha256 "c1bb351f9140f62cb0dc34192f785467f5b4d788bf42e5ea36aa62bf58351cf4"

  url "https://github.com/USBridge-Technologies/USBridge-Remote/releases/download/release-v3.2.109/USBridge-macOS-arm64.dmg"
  name "USBridge"
  homepage "https://www.usbridge.io"
  desc "Low-latency remote desktop and KVM-over-IP"

  auto_updates true

  app "USBridgeAgent.app"
  app "USBridgeClient.app"

  livecheck do
      url 'https://github.com/USBridge-Technologies/USBridge-Remote'
      regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
      strategy :github_latest
  end
end