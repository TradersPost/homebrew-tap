class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.5.0/tp_darwin_arm64.tar.gz"
      sha256 "48b37de7acd433b6ad9354de6b9150dfd6de66615e35d2f98073acd945a791da"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.5.0/tp_darwin_amd64.tar.gz"
      sha256 "8ee7bd80e92a6ddc1f1a25776e6fb77a48300b6cdf91c0846f3741bac7c33d62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.5.0/tp_linux_arm64.tar.gz"
      sha256 "fbbf2d29dcc8d24ed6ce280a194384e0568db01614177f36ad78731cf742e8d7"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.5.0/tp_linux_amd64.tar.gz"
      sha256 "aeb67421b93e81ab43493d7becdb8ce9309fb041aa7bc6ac24ec2b82e9482261"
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
