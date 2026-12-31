class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.7.1/tp_darwin_arm64.tar.gz"
      sha256 "681825e4c3d874b2424b5e76ee0094c1d5369a72491e6f0bc698f1dd5213c06a"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.7.1/tp_darwin_amd64.tar.gz"
      sha256 "499bcac365fc527ccf4f187464c9f88a1dc2e796aff1578f0a317044ab7d1936"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.7.1/tp_linux_arm64.tar.gz"
      sha256 "9d3b3e23f7f79015c9e90a59d481e5bd75a50c74d78d0d82bda7148fe4875dba"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.7.1/tp_linux_amd64.tar.gz"
      sha256 "a203a6abeb1d0cbcd8718392d4cd89543607c5e3cf12b11dfac4ef618ce225b5"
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
