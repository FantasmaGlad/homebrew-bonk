class Bonk < Formula
  desc "Writes bootable images to USB drives and burns them to CD, DVD and BD on Linux"
  homepage "https://bonk-os.app"
  version "0.1.17"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.17/bonk-0.1.17-macos-aarch64.tar.gz"
      sha256 "7ad1c9d5f1312dcff05b548826b033b1bf76cb6b4f3f780f535e0237ecac9f9f"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.17/bonk-0.1.17-macos-x86_64.tar.gz"
      sha256 "371285a09d4e0b2b6c1231f5b3c31b339e3fc4d10884602ccef19671275361b3"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.17/bonk-0.1.17-linux-aarch64.tar.gz"
      sha256 "5b8cef6ec72ddd402dea51dfa90863ce6baa7694735705de93a16690ac162f9f"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.17/bonk-0.1.17-linux-x86_64.tar.gz"
      sha256 "c80c9038f90a9fc7e57ce60588af20f3069be65568889e9e8123f479d97c4759"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
