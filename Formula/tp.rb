class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.7.0/tp_darwin_arm64.tar.gz"
      sha256 "ee9aa67716c68ed1552f46c25624058c436730ea575248300380a7fcfe42c63b"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.7.0/tp_darwin_amd64.tar.gz"
      sha256 "11639d7ac9724d4cf10d55076ce9dc743e3723941baccf134cf87bdfb248c5ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.7.0/tp_linux_arm64.tar.gz"
      sha256 "38aedd2ff8b2b3b5cb2a41a95c871e3c931d34ca4c4e92cf9a4135e494b4aed0"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.7.0/tp_linux_amd64.tar.gz"
      sha256 "46c5982960cba50ab83ffbbd81b4d2f207d0e8532b3adb2154fec5e4b856a2c1"
    end
  end

  def install
    bin.install "tp"
    generate_completions_from_executable(bin/"tp", "completion")
  end

  test do
    assert_match "tp #{version}", shell_output("#{bin}/tp --version")
  end
end
