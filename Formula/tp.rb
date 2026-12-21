class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.2.0/tp_darwin_arm64.tar.gz"
      sha256 "a0a86cc69cf03508e8968581cf7ac7fe41c508d0855ee918b8c80a4bc7f8af8e"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.2.0/tp_darwin_amd64.tar.gz"
      sha256 "cdb5751b8306567f606376c6b05b6dcee0c7164ac6a03cdb133dd00507a8ddb3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.2.0/tp_linux_arm64.tar.gz"
      sha256 "5634d54a737ffcfb94d12272e74fd4f2409e2d870f2f82302fc3b85ab711cf9f"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.2.0/tp_linux_amd64.tar.gz"
      sha256 "afb22d3a910e6a96c457202287c3a1da5e3aa5ae33318ac6024aa3267d96c9dc"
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
