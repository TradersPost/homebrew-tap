class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.3.0/tp_darwin_arm64.tar.gz"
      sha256 "6aeed76039c54dc5330b2fe92ed4434f6c1498dd33ac9d449b66422de9867bb5"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.3.0/tp_darwin_amd64.tar.gz"
      sha256 "b10c6673d1d9c01da3a1dda561ba5ce953c7e0086d1e7d6586f89430df4646cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.3.0/tp_linux_arm64.tar.gz"
      sha256 "35c9b3b63edf779f1635deaacc4208345de88b6a8614f1d728881bd7e3f8e80c"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.3.0/tp_linux_amd64.tar.gz"
      sha256 "e9c4eed62bf8999a650f14e29f538432c9a4f608d872db3f288c3773ea2420f0"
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
