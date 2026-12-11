class BonkCli < Formula
  desc "Bonk without a window: bootable media writer, command line only"
  homepage "https://bonk-os.app"
  version "0.1.14"
  license "MIT"

  conflicts_with "bonk", because: "both install the bonk command"

  on_macos do
    depends_on macos: :monterey
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.14/bonk-cli-0.1.14-macos-aarch64.tar.gz"
      sha256 "30922cc5abc8635c29b00dcc83c34027b3b3392e480b1ae6dd678bd7e25a268e"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.14/bonk-cli-0.1.14-macos-x86_64.tar.gz"
      sha256 "c144f575e9346da8f2b756589a31925542f7b1926242602ea944c6f72ebe9842"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.14/bonk-cli-0.1.14-linux-aarch64.tar.gz"
      sha256 "b524b06b7fa2f77449dc91c789f462328c3af4c65729f1fcb6c319f7841a5fba"
    end
    on_intel do
      url "https://packages.bonk-os.app/dl/homebrew/v0.1.14/bonk-cli-0.1.14-linux-x86_64.tar.gz"
      sha256 "f3b39863baa46f838f2caa9aefcc377f97f1ff7d9b34a0fc8652fc192b8fda7b"
    end
  end

  def install
    bin.install "bonk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonk --version")
  end
end
