class Rscode < Formula
  desc "Visual Studio Code, rebuilt in Rust"
  homepage "https://rscode.app"
  version "1.151.0.3"
  license "Apache-2.0"

  livecheck do
    url 'https://github.com/rokartur/rscode'
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  if OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/rokartur/rscode/releases/download/v1.151.0.3/RSCode-1.151.0.3-linux-arm64.tar.gz"
      sha256 "a438f64f727537ef2547181235dcb095b2225dea6afadeb281951cab232bcc9f"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/rokartur/rscode/releases/download/v1.151.0.3/RSCode-1.151.0.3-linux-x64.tar.gz"
      sha256 "f1c11e70d9857971323be5ad422f29fbeb831322c441c749c20f9b66b268187d"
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
