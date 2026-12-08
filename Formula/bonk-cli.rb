class BonkCli < Formula
  desc "Bonk without a window: bootable media writer, command line only"
  homepage "https://bonk-os.app"
  version "0.1.13"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.13/bonk-cli-0.1.13-macos-aarch64.tar.gz"
      sha256 "4654eb37b4451262084bba77c2e518b18e7c1948e91ed39961628ad455133823"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.13/bonk-cli-0.1.13-macos-x86_64.tar.gz"
      sha256 "a69404ff4976ee2e9deb83efea4cf602687e01ec0c305e230a29d0d6381d0bdd"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.13/bonk-cli-0.1.13-linux-aarch64.tar.gz"
      sha256 "153fce03e503f93eb81621de2bb22a45611f747185ea3c9006ad4246ff2fa18d"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.13/bonk-cli-0.1.13-linux-x86_64.tar.gz"
      sha256 "0766901407f6c43bfc9d63fdd6dd40fb97c7d71decab29b294743d93ca910abe"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
