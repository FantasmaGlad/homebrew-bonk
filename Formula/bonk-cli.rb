class BonkCli < Formula
  desc "Bonk without a window: bootable media writer, command line only"
  homepage "https://bonk-os.app"
  version "0.1.7"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.7/bonk-cli-0.1.7-macos-aarch64.tar.gz"
      sha256 "7e1b4c966930310fcb4ea1c3597a36bef857210c86a7dec831beac1c859df7f5"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.7/bonk-cli-0.1.7-macos-x86_64.tar.gz"
      sha256 "6211566a0c1c474d5ef5bd1faf8f77ea4444611dec357e33f15aa107c11afef4"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.7/bonk-cli-0.1.7-linux-aarch64.tar.gz"
      sha256 "62e50f77876aa6358891ef276baa364317a627f42119ff6ecf11bad5964e32d4"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.7/bonk-cli-0.1.7-linux-x86_64.tar.gz"
      sha256 "c7859772d7ac864dc786baff9e5534ab8e9b57f773f709f2d31d25f2ee14fdfd"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
