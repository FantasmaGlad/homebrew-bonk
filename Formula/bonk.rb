class Bonk < Formula
  desc "Bootable media writer for USB drives and external disks"
  homepage "https://bonk-os.app"
  version "0.1.14"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.14/bonk-0.1.14-macos-aarch64.tar.gz"
      sha256 "152254daaa4938c3807fd3c7efc8e4a018ed5f18fa590d0983479a7b0e806201"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.14/bonk-0.1.14-macos-x86_64.tar.gz"
      sha256 "e3fc01d0566b7af22314294e63efedbabba3e3f6faf25574c5410af231610bb8"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.14/bonk-0.1.14-linux-aarch64.tar.gz"
      sha256 "502ea54097f095e0287b0023029f57d78cf2b4cee7593e98871a8b63c82defdb"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.14/bonk-0.1.14-linux-x86_64.tar.gz"
      sha256 "3e700090953bf7fd089d969e3170945e6d5cfb3a468f35f4fad97e46c09b72a0"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
