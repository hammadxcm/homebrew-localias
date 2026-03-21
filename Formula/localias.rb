class Localias < Formula
  desc "Stable .localhost URLs for every dev service"
  homepage "https://localias.fyniti.co.uk"
  version "0.0.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.5/localias-darwin-arm64"
      sha256 "e3f55ad882b6474515f6938916117b1dcd20877b81aad99e573531127187a82d"
    else
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.5/localias-darwin-x64"
      sha256 "36f2e05681056e043779e206cf07fa31e65bf8fdafd7dbf78eed95eca6898c0d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.5/localias-linux-arm64"
      sha256 "88628c07a899ccf49ccc7c27d33c18089d333d2094caea009ad334e8c228cde6"
    else
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.5/localias-linux-x64"
      sha256 "1418d09d881163a9d1f5ddc1132bce6e40e1617ff7be4253481b880dc7e744db"
    end
  end

  def install
    bin.install Dir["localias*"].first => "localias"
  end

  test do
    assert_match "localias", shell_output("#{bin}/localias --help")
  end
end
