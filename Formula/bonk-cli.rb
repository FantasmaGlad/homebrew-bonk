class BonkCli < Formula
  desc "Bonk without a window: bootable media writer, command line only"
  homepage "https://bonk-os.app"
  version "0.1.8"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.8/bonk-cli-0.1.8-macos-aarch64.tar.gz"
      sha256 "93244e4c58d2cc1d75bb0e7d9026ed56df510d89afb698fb30111a7c8605602f"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.8/bonk-cli-0.1.8-macos-x86_64.tar.gz"
      sha256 "53650d94e2e432934487c7917214533645f53e63b13f9bf58a3499ade6b76901"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.8/bonk-cli-0.1.8-linux-aarch64.tar.gz"
      sha256 "bee86f7ca637734a11fb15249e70313b80de70dc339784ac738982ea8c18990f"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.8/bonk-cli-0.1.8-linux-x86_64.tar.gz"
      sha256 "e5a84ead86ac422162385221e93cab705e3af036193f0040ffa606e4cb306bfa"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
