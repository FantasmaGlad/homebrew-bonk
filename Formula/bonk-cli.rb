class BonkCli < Formula
  desc "Writes bootable images to USB drives and burns discs on Linux, command line only"
  homepage "https://bonk-os.app"
  version "0.1.17"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.17/bonk-cli-0.1.17-macos-aarch64.tar.gz"
      sha256 "ec04d3963eff5c0ee016e6783ed4470f037590a62cfa672d402b720b565ab3ab"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.17/bonk-cli-0.1.17-macos-x86_64.tar.gz"
      sha256 "7801b2b99dd2f478221fd10334361b9ccc78278d9fff4c5b442184e916755548"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.17/bonk-cli-0.1.17-linux-aarch64.tar.gz"
      sha256 "d6f8e05b4219772ce960a44f26cc03be7b343c3cb75b963c5da6f8c080c49cc1"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.17/bonk-cli-0.1.17-linux-x86_64.tar.gz"
      sha256 "e485e516d633416b1338742d882b49e1e8cf40f980b25369e5785766f360111f"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
