class BonkCli < Formula
  desc "Bonk without a window: bootable media writer, command line only"
  homepage "https://bonk-os.app"
  version "0.1.10"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.10/bonk-cli-0.1.10-macos-aarch64.tar.gz"
      sha256 "300e85dfbc8722e32727f2a41d6e1659d9373e5aae93235db0c2ebf34f572be3"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.10/bonk-cli-0.1.10-macos-x86_64.tar.gz"
      sha256 "2a7db2ba6b4775789bf3c188ab30d9b074152b22a1ad446826ad8bda654983ca"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.10/bonk-cli-0.1.10-linux-aarch64.tar.gz"
      sha256 "2bea2185ea3d14ff3a38022752fd42f9170f55ac1f0c416b121abd285407ac29"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.10/bonk-cli-0.1.10-linux-x86_64.tar.gz"
      sha256 "910ec09742485f3f162982615694e5d46f904e5d9b743531d5e90a2fd8435492"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
