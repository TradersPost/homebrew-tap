class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"
  version "0.0.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.0.2/tp_darwin_arm64.tar.gz"
      sha256 "bd498406ec5ed1eb56f7ed224321959d2c51a984a1e8d164e85db921830dcac3"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.0.2/tp_darwin_amd64.tar.gz"
      sha256 "717d2ad01df49508eca74e3468fa5b57829ab69b48b94b360e5ce2de3c114ece"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.0.2/tp_linux_arm64.tar.gz"
      sha256 "c39c296c1d2ca42b0240f77bfcb7d4b1c6fa1d8c0fbef245de2ed5e178d7ea56"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.0.2/tp_linux_amd64.tar.gz"
      sha256 "95691cdf33dc3cad543fd3dcadbf51a2cc4578f758bd094dd77e26ab39778580"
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
