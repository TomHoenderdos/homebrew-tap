class Vbox < Formula
  desc "Isolated dev environments with Claude Code built in"
  homepage "https://github.com/TomHoenderdos/vbox"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-darwin-arm64"
      sha256 "dcb62e13154de7194a952d2b328f309e3837a04ea1e12565d2f947f2744c2305"
    end

    on_intel do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-darwin-amd64"
      sha256 "10ac3f713c45dfa6e24a73a1f50e229d6811d04e0f7981caf2f7cba384fc9992"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-linux-arm64"
      sha256 "93fbb9a6ebccf5b6b80f66551fb5b4d6b07ed1aabb1060725a56d74832c2c04c"
    end

    on_intel do
      url "https://github.com/TomHoenderdos/vbox/releases/download/v#{version}/vbox-linux-amd64"
      sha256 "8f5cd6765764a4f7c3cfb18cf05da7da1110f392c5e265c6f695206086cffbba"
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
