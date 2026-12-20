class Sumi < Formula
  desc "Personal publishing engine for indie websites"
  homepage "https://oss.nekolab.studio/sumi"
  version "3.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NekoLabStudio/sumi/releases/download/v3.0.1/sumi-darwin-arm64",
          using: :nounzip
      sha256 "b0f5b9feecce5798f5e8bbe9bfd1675bc20d104c6d8b3eac1e093b6d5bb63478"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NekoLabStudio/sumi/releases/download/v3.0.1/sumi-linux-arm64",
          using: :nounzip
      sha256 "a4169eb5c634d504f0bc028dfc22b8cb5e34ac60fe2c850887c8be0085a70746"
    end

    on_intel do
      url "https://github.com/NekoLabStudio/sumi/releases/download/v3.0.1/sumi-linux-x64",
          using: :nounzip
      sha256 "7297fc0baca2bcc237c73c3aede4e9266ce5975d560c2396ac8fe2ed203191a3"
    end
  end

  def install
    bin.install cached_download => "sumi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sumi version")
  end
end
