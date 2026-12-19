class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.1.0/tp_darwin_arm64.tar.gz"
      sha256 "1907e82dd4fcda57de2f2bd485ce905bc23dc6bee1c677c4336cd631e539e0f6"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.1.0/tp_darwin_amd64.tar.gz"
      sha256 "04c4f70ab5c562a7a6fbb305a61fe5bd3d89817a61e76df2be39e33e932f1243"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.1.0/tp_linux_arm64.tar.gz"
      sha256 "2c896a6245abcb01522128f46f8ef2ad6d880ab9fba69900116555ba863072f5"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.1.0/tp_linux_amd64.tar.gz"
      sha256 "6c9fdb887029e7a66ba815ddbc821220e379e63100ee79aa42e6a0e405d94acf"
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
