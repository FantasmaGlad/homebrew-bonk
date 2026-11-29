class Bonk < Formula
  desc "Bootable media writer for USB drives and external disks"
  homepage "https://bonk-os.app"
  version "0.1.7"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.7/bonk-0.1.7-macos-aarch64.tar.gz"
      sha256 "10264c2e94eb748fbf474af199d139fb48b5f01799dd7596c80acd1e13eb4412"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.7/bonk-0.1.7-macos-x86_64.tar.gz"
      sha256 "c3e30de381803905736f6161fe3f8a35a8a50f3d5fa32c915b0017e06bc1f9ad"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.7/bonk-0.1.7-linux-aarch64.tar.gz"
      sha256 "f89e6f8aa96372de1e8a619ee671069040c16e3605a60ef004e4d79b85113a76"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.7/bonk-0.1.7-linux-x86_64.tar.gz"
      sha256 "961bfc9068d4416a5c9304a93a8b8a62f067cd64370bfee84affe98cd0c3a8aa"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
