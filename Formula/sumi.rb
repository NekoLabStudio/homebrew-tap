class Sumi < Formula
  desc "Personal publishing engine for indie websites"
  homepage "https://oss.nekolab.studio/sumi"
  version "3.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NekoLabStudio/sumi/releases/download/v3.0.0/sumi-darwin-arm64",
          using: :nounzip
      sha256 "1753c540073c868589d3a4bfb69d2afd7d5638b58a6e3156226fbe6eb605073a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NekoLabStudio/sumi/releases/download/v3.0.0/sumi-linux-arm64",
          using: :nounzip
      sha256 "e16dddf65cf69ed45fb6e8c085868a04183f74cbbd6a38af5fef8b3c93a685b8"
    end

    on_intel do
      url "https://github.com/NekoLabStudio/sumi/releases/download/v3.0.0/sumi-linux-x64",
          using: :nounzip
      sha256 "7b9e329a0e2b01dfc7819955f833fe5512eb23f4f71970f6487e7ab0b1ecfbb4"
    end
  end

  def install
    bin.install cached_download => "sumi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sumi version")
  end
end
