class Bonk < Formula
  desc "Writes bootable images to USB drives and burns them to CD, DVD and BD on Linux"
  homepage "https://bonk-os.app"
  version "0.1.16"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.16/bonk-0.1.16-macos-aarch64.tar.gz"
      sha256 "1728494debdb4736a046b756010ecf99740ca149906ecb06b61ddc343d964eab"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.16/bonk-0.1.16-macos-x86_64.tar.gz"
      sha256 "41e7846a0da42c996f68157336e3fdc0db205b878322663f63f487854ee56583"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.16/bonk-0.1.16-linux-aarch64.tar.gz"
      sha256 "b0328d829b85fbd48020e51443e575e49b2ad4a2bb1866f7a44da1b2ec20bc8f"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.16/bonk-0.1.16-linux-x86_64.tar.gz"
      sha256 "79a5755f8d9d8e80ff82771143f77f477485c07abf18d7c73b2e5b1db63a9c18"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
