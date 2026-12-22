class BonkCli < Formula
  desc "Writes bootable images to USB drives and burns discs on Linux, command line only"
  homepage "https://bonk-os.app"
  version "0.1.16"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.16/bonk-cli-0.1.16-macos-aarch64.tar.gz"
      sha256 "711c780ad037defb67bc241f908b5d78ad96b921c57abc6ff9bf4ef49605b05c"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.16/bonk-cli-0.1.16-macos-x86_64.tar.gz"
      sha256 "1a74075bc2ae83d8a15c146185e366ac62d5addcb3648e2bde005434aad2b638"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.16/bonk-cli-0.1.16-linux-aarch64.tar.gz"
      sha256 "4382b88f86b3300711e65295e5597048038fa55b455050a4f4ea3dc7523ae854"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.16/bonk-cli-0.1.16-linux-x86_64.tar.gz"
      sha256 "6c2391fc0687d542cd636adfacf556cced4d50e5e806b74d6f51b6466886e35a"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
