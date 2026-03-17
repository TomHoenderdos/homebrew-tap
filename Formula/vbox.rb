class Vbox < Formula
  desc "Isolated dev environments with Claude Code built in"
  homepage "https://github.com/TomHoenderdos/vbox"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-darwin-arm64"
      sha256 "28b67d69180b8a84566c587dcd41d8a5a436fe4c957f119759bc84646ec1ceaf"
    end

    on_intel do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-darwin-amd64"
      sha256 "c4cc8d6d191261a59de9ea62622e89882a1f70859b5dce04a99fd3ab8dfc5759"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-linux-arm64"
      sha256 "f5930469d76131224c8a01057231272a76427605899b8f7c3328aae431a052ed"
    end

    on_intel do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-linux-amd64"
      sha256 "dad12ee7e88853c6dc89aeda5e151d2e1041138c559a2bdd92653e8104c18a23"
    end
  end

  depends_on "vagrant"

  def install
    binary = Dir["vbox-*"].first
    bin.install binary => "vbox"
  end

  test do
    assert_match "vbox", shell_output("#{bin}/vbox --help")
  end
end
