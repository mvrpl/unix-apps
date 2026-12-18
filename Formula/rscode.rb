class Rscode < Formula
  desc "Visual Studio Code, rebuilt in Rust"
  homepage "https://rscode.app"
  version "1.151.0.4"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/rokartur/rscode'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/rokartur/rscode/releases/download/v1.151.0.4/RSCode-1.151.0.4-linux-arm64.tar.gz"
      sha256 "c2f8d305421788293f301305b2dea0ff8436479e1556edc044026302a591e0f9"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/rokartur/rscode/releases/download/v1.151.0.4/RSCode-1.151.0.4-linux-x64.tar.gz"
      sha256 "05c21ba73232dcd56264878a7eda32e0020eb8fa246ff6955e3a83e2b95165b2"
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
