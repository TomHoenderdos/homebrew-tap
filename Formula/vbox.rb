class Vbox < Formula
  desc "Isolated dev environments with Claude Code built in"
  homepage "https://github.com/TomHoenderdos/vbox"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-darwin-arm64"
      sha256 "9fab4db8750000177293bed5ecc6b7f342d5065bf46f269fb8dd4e63777b33bc"
    end

    on_intel do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-darwin-amd64"
      sha256 "b161ffa06d0a70006139a985188f6e1516a0730b0283e2bee6bb12ccee21b0cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-linux-arm64"
      sha256 "cca448ed3c6de4ef7678a663cc7ad73a15fec52906b7e6204a562ebda072c7c2"
    end

    on_intel do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-linux-amd64"
      sha256 "b15e1302a0df65d327bb0062d3441a499df6a68415322fd7e55c03aa91810b96"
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
