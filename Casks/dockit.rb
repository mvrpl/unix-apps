cask 'dockit' do
    version "2.1.0"
    sha256 "a60b9ce877d784c56fc764df80f91ad1125bfd786216014e36b12f4c2ab1c1e9"

    url "https://github.com/geek-fun/dockit/releases/download/v2.1.0/DocKit_2.1.0_universal.dmg"
    name "DocKit"
    homepage "https://dockit.geekfun.club"
    desc "NoSQL/NewSQL GUI client"

    auto_updates false
    depends_on macos: :monterey

    app "DocKit.app"

    livecheck do
        url 'https://github.com/geek-fun/dockit'
        regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
        strategy :github_latest
    end
end
