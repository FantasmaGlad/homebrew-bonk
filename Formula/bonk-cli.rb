class BonkCli < Formula
  desc "Bonk without a window: bootable media writer, command line only"
  homepage "https://bonk-os.app"
  version "0.1.12"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.12/bonk-cli-0.1.12-macos-aarch64.tar.gz"
      sha256 "af41bf924d747bc757e92fb089b71e164a1da84443c56d930936c7e0d26fb649"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.12/bonk-cli-0.1.12-macos-x86_64.tar.gz"
      sha256 "0a5729f9d371908bc83d98d9e39b8cb3eb46aff9838b7bcfb8f5f52ce94f8f71"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.12/bonk-cli-0.1.12-linux-aarch64.tar.gz"
      sha256 "71074d93f9864ee64cdb5eda12a99ffc5b08efcf67c35957e54d69511316fd0f"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.12/bonk-cli-0.1.12-linux-x86_64.tar.gz"
      sha256 "c13622bedec9e22df505f7bf4eb37163ceae0475aa2e0d9be05352f74be46043"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
