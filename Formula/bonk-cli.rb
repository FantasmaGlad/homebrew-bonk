class BonkCli < Formula
  desc "Bonk without a window: bootable media writer, command line only"
  homepage "https://bonk-os.app"
  version "0.1.9"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.9/bonk-cli-0.1.9-macos-aarch64.tar.gz"
      sha256 "c4a369add71632f8c7504803f2ce60bac5c036531df2b44ba50ff7f0ce5b03f9"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.9/bonk-cli-0.1.9-macos-x86_64.tar.gz"
      sha256 "bae1c53058b0e690bb600218463f16deee7ce9cd82c646f6bdc396fe6eb1b91f"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.9/bonk-cli-0.1.9-linux-aarch64.tar.gz"
      sha256 "2909074b9ece83fd71aaf12b8e7e1a6c5c01659c7acb9f2abe2ec0f31d71aa83"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.9/bonk-cli-0.1.9-linux-x86_64.tar.gz"
      sha256 "13a286cbb74ee6c0694a99e4ec2df2b43dbf820a81e423be656232b6949276b5"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
