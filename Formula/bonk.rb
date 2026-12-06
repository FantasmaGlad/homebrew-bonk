class Bonk < Formula
  desc "Bootable media writer for USB drives and external disks"
  homepage "https://bonk-os.app"
  version "0.1.9"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.9/bonk-0.1.9-macos-aarch64.tar.gz"
      sha256 "811b71ad084b462cbca29367b99b12be539f2a6cf4f0c8858efc54f486888cc3"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.9/bonk-0.1.9-macos-x86_64.tar.gz"
      sha256 "40631019eb72277764a8836d61c3848155272ae0c38fb99a70c399a49755e812"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.9/bonk-0.1.9-linux-aarch64.tar.gz"
      sha256 "bad14b3b7e831d89fe286a3d3aedb48f1a15f75f4707f1ba0611f6070311b5f1"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.9/bonk-0.1.9-linux-x86_64.tar.gz"
      sha256 "15427aae891fa6b1dfa4db7d29526a30a0e082f9bf23e42605128fad993fa2a6"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
