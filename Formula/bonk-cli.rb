class BonkCli < Formula
  desc "Bonk without a window: bootable media writer, command line only"
  homepage "https://bonk-os.app"
  version "0.1.11"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.11/bonk-cli-0.1.11-macos-aarch64.tar.gz"
      sha256 "6e77480e54458c2b459bde2109b04e68f7244aa3d0b64ef307b9cbcc949d5edb"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.11/bonk-cli-0.1.11-macos-x86_64.tar.gz"
      sha256 "31ea3db8c12d07626aa67d2d902c3b31a01402a6ef9434644d51ce83ef288203"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.11/bonk-cli-0.1.11-linux-aarch64.tar.gz"
      sha256 "4a54614845eff35bb1f50885dd3c022c4c6a1ed1a62fa6e65a83570530b8a4c2"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.11/bonk-cli-0.1.11-linux-x86_64.tar.gz"
      sha256 "9fb84446c2abfa33e276ed11d4a147d6878e35c2b50e206bfec92b05e7607055"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
