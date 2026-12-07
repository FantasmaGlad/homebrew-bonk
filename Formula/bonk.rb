class Bonk < Formula
  desc "Bootable media writer for USB drives and external disks"
  homepage "https://bonk-os.app"
  version "0.1.11"
  license "MIT"

  conflicts_with "bonk-cli", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.11/bonk-0.1.11-macos-aarch64.tar.gz"
      sha256 "72673212315307f8535399ea86c538e1dbda6145a28599a32e8fb2035f91ffc8"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.11/bonk-0.1.11-macos-x86_64.tar.gz"
      sha256 "2133f7e7957810b423b4a47f014e5b1914a4e71e5356be8c9b3f62f289c02582"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.11/bonk-0.1.11-linux-aarch64.tar.gz"
      sha256 "2243af2f902a7ed08008aef561dda17934feb8409dbd7a27398b6e9ea94bbb29"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.11/bonk-0.1.11-linux-x86_64.tar.gz"
      sha256 "6c6dc6302e35deaa5d8cd1f334713e79f264c9f724ab9c8c71921c4d3d44e31d"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
