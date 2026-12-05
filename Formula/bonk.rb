class Bonk < Formula
  desc "Bootable media writer for USB drives and external disks"
  homepage "https://bonk-os.app"
  version "0.1.8"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.8/bonk-0.1.8-macos-aarch64.tar.gz"
      sha256 "55783e83037d85b8e47112b5fe63dc35264caaf636cbf1a26bb23958d4838745"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.8/bonk-0.1.8-macos-x86_64.tar.gz"
      sha256 "d0c3de59798c2cf44c416577acab717a03976a52384c71ba7f774fbff7caf0aa"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.8/bonk-0.1.8-linux-aarch64.tar.gz"
      sha256 "4d0db59dcd8ccca6be3b38bfa8925a40d05b64c53728d1ef375c613a50628485"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.8/bonk-0.1.8-linux-x86_64.tar.gz"
      sha256 "91c95ee166954aad530969a923e0833222a98e222372f2a403b70645dea7cf18"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
