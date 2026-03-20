class Localias < Formula
  desc "Stable .localhost URLs for every dev service"
  homepage "https://localias.fyniti.co.uk"
  version "0.0.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.3/localias-darwin-arm64"
      sha256 "e4de3e3a104317513836a19918848c09775c3ff56a77214d31e3e6789932febb"
    else
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.3/localias-darwin-x64"
      sha256 "9b38c318657b7428a2567048f9907ca554faf8c25d4cbf86cffc46d14a3b3717"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.3/localias-linux-arm64"
      sha256 "517c774f4468c4cb666e12768b6990bd3190bde98d30b1ca1910adcd99b81ff0"
    else
      url "https://github.com/hammadxcm/localias/releases/download/v0.0.3/localias-linux-x64"
      sha256 "23724f51e3c20f3ed181afb0996dd88826329a731a5862b4443708c7d882f2e6"
    end
  end

  def install
    bin.install Dir["localias*"].first => "localias"
  end

  test do
    assert_match "localias", shell_output("#{bin}/localias --help")
  end
end
