class Tp < Formula
  desc "Command-line interface for TradersPost"
  homepage "https://github.com/TradersPost/traderspost-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.6.0/tp_darwin_arm64.tar.gz"
      sha256 "096d3656f29353ca270adf13923e9d644a46cda29c1bf38db13745117875049d"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.6.0/tp_darwin_amd64.tar.gz"
      sha256 "6a7039e2d13acc5e2ee41ea8107e8478ecacd84c57af863a0ffbbd7141285c4d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.6.0/tp_linux_arm64.tar.gz"
      sha256 "ca9816f235e2d179871742e428fa7a62cc85532df65ad86c6e9d2dc29998651e"
    else
      url "https://github.com/TradersPost/traderspost-cli/releases/download/v0.6.0/tp_linux_amd64.tar.gz"
      sha256 "02bb072f996b51db9c7fd0348871fbfa03cd58fff90986420f4197002e68890e"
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
