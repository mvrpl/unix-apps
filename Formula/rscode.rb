class Rscode < Formula
  desc "Visual Studio Code, rebuilt in Rust"
  homepage "https://rscode.app"
  version "1.151.0.1"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/rokartur/rscode'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/rokartur/rscode/releases/download/v1.151.0.1/RSCode-1.151.0.1-linux-arm64.tar.gz"
      sha256 "ba27d5630b2bbb69198140cd3a10ad35d323264749dbe450a713e8fd6a4c1a2e"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/rokartur/rscode/releases/download/v1.151.0.1/RSCode-1.151.0.1-linux-x64.tar.gz"
      sha256 "51816fb5f8cc8b15423c462642da5917b57267953b07cfcfbcfeb9b4adaf6af1"
    end
  end

  def install
    desktop = "com.rokartur.rscode.desktop"
    (share/"applications").install desktop

    libexec.install Dir["*"]
    bin.install_symlink libexec/"rscode"

    inreplace share/"applications"/desktop do |s|
      s.gsub!(/^Exec=(?:"[^"]*"|\S+)/, "Exec=#{opt_bin}/rscode")
      s.gsub!(/^TryExec=.*$/, "TryExec=#{opt_bin}/rscode", false)
      s.gsub!(/^Icon=.*$/, "Icon=#{opt_libexec}/rscode.png", false)
    end
  end

  def caveats
    <<~EOS
      Para o RSCode aparecer no menu de aplicativos (GNOME/KDE no Ubuntu e no Fedora), rode uma vez:
 
        mkdir -p ~/.local/share/applications
        ln -sf #{opt_share}/applications/com.rokartur.rscode.desktop ~/.local/share/applications/
        update-desktop-database ~/.local/share/applications 2>/dev/null || true
    EOS
  end
end
