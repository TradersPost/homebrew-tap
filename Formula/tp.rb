class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.8.0/tp_darwin_arm64.tar.gz"
      sha256 "ef31741641d80dda2da1a64547436f7c427529a777686fa15c15d5f7d159e62a"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.8.0/tp_darwin_amd64.tar.gz"
      sha256 "96ea5a2ba9c54fb69b70324d3ac5a1a793ef5b6c952c805a0239dbfc5bab35bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.8.0/tp_linux_arm64.tar.gz"
      sha256 "5ee9a0fed1ff6b70c523a7423204d0ff6b533b49c83e5a0bdf160850aa23a4dd"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.8.0/tp_linux_amd64.tar.gz"
      sha256 "1125cd404e3cf994f19390708dd5322b807e7dd7b2e918a62a9e5852e6553cb3"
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
