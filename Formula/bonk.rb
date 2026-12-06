class Bonk < Formula
  desc "Bootable media writer for USB drives and external disks"
  homepage "https://bonk-os.app"
  version "0.1.10"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.10/bonk-0.1.10-macos-aarch64.tar.gz"
      sha256 "69ec2b6ba00672d5caacb1f9c76f0bab635962b5c49a4506f1037612c143e080"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.10/bonk-0.1.10-macos-x86_64.tar.gz"
      sha256 "2d1a29e827fc34881a1b64e4af27fc8a378beb0af851dda6e5a650183079f80b"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.10/bonk-0.1.10-linux-aarch64.tar.gz"
      sha256 "ef2cf1029ad74ca4975042c65d7a4f6064d72cf65e109f7e6f3a2f2a52939191"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.10/bonk-0.1.10-linux-x86_64.tar.gz"
      sha256 "2935805573773aa1561ac640a2a7141ba5ca71a36365ceb966d33e085245d167"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
