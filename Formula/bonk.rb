class Bonk < Formula
  desc "Bootable media writer for USB drives and external disks"
  homepage "https://bonk-os.app"
  version "0.1.12"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.12/bonk-0.1.12-macos-aarch64.tar.gz"
      sha256 "574a299cbd1ffc2fd71a9601b8f48c82d5d6409c98f4748bd8cb7df6c6f31269"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.12/bonk-0.1.12-macos-x86_64.tar.gz"
      sha256 "799984c9fdfad7c27c1cf838a741f2ba8c9b3c4fd11d4a858476f38d23abc97a"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.12/bonk-0.1.12-linux-aarch64.tar.gz"
      sha256 "ce81338f7ba5c621524ac3d2c531439df665163b948f92cd34a40c6100a33d23"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.12/bonk-0.1.12-linux-x86_64.tar.gz"
      sha256 "e04bd6e97f47ab71080c927e1c2c9491388f66dadb66196a4482437dcbae5816"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
