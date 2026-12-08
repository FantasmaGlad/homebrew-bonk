class Bonk < Formula
  desc "Bootable media writer for USB drives and external disks"
  homepage "https://bonk-os.app"
  version "0.1.13"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.13/bonk-0.1.13-macos-aarch64.tar.gz"
      sha256 "9e2b08da5fa8f6443d19d7af4b1005ac24561d1191f53a1082ee9384e8746838"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.13/bonk-0.1.13-macos-x86_64.tar.gz"
      sha256 "266a903de3f222c9b527fdff65d07b5e4dfd6d4888e068e3917fdfc0eee008f7"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.13/bonk-0.1.13-linux-aarch64.tar.gz"
      sha256 "ea4d38f1ab2047e28b60538ef63fd48b2b88d37901fa89a66c61b234e077dc76"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.13/bonk-0.1.13-linux-x86_64.tar.gz"
      sha256 "3b34190b01f7e827322a1a4f7a173a458b198854552ef25576d1faebed61c845"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
