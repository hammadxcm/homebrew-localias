class Localias < Formula
  desc "Stable .localhost URLs for every dev service"
  homepage "https://localias.fyniti.co.uk"
  version "0.0.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.4/localias-darwin-arm64"
      sha256 "c441524540873fcfb79763030ec40a7a16fc16c4ed27f03a9c952e04702ae736"
    else
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.4/localias-darwin-x64"
      sha256 "7ca3708959d057fd3e7b698292b191f872af9844198203ac211fc511f93ccba7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.4/localias-linux-arm64"
      sha256 "756613e707a5f7d4655a0faede9b482248e61a42ef2a563e498399677253d9a9"
    else
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.4/localias-linux-x64"
      sha256 "81a979c8aa7c0160a45b1032536e5571e6ae5722f56a42d5f6a9fdeb30ef7028"
    end
  end

  def install
    bin.install Dir["localias*"].first => "localias"
  end

  test do
    assert_match "localias", shell_output("#{bin}/localias --help")
  end
end
