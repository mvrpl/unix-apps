cask 'dockit' do
    version "2.0.5"
    sha256 "332ab9bbe1e1caa85179c2bf86c1815ee86154ad01e61bafbd6bece23f1083ff"

    url "https://github.com/geek-fun/dockit/releases/download/v2.0.5/DocKit_2.0.5_universal.dmg"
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
