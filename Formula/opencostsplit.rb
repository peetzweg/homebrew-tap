# Written by the release workflow of https://github.com/peetzweg/opencostsplit
# (packaging/formula.mjs). Don't edit here.
class Opencostsplit < Formula
  desc "Split costs with friends from the terminal, on the Open Cost Split protocol"
  homepage "https://opencostsplit.app"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peetzweg/opencostsplit/releases/download/v1.0.0/costsplit-1.0.0-darwin-arm64.tar.gz"
      sha256 "84e7e99ac8eba8c32e5a4d53fc3d59003e5a0d73db99dd228b8f01c9b1f9ad0e"
    end
    on_intel do
      url "https://github.com/peetzweg/opencostsplit/releases/download/v1.0.0/costsplit-1.0.0-darwin-x64.tar.gz"
      sha256 "c38a649bccc058311c113333e88138a82e28277245333203377e184b49a61056"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peetzweg/opencostsplit/releases/download/v1.0.0/costsplit-1.0.0-linux-arm64.tar.gz"
      sha256 "1655220d27f0746f26aa38457bee266a838443f98973f1021b7572839c04ca0d"
    end
    on_intel do
      url "https://github.com/peetzweg/opencostsplit/releases/download/v1.0.0/costsplit-1.0.0-linux-x64.tar.gz"
      sha256 "772c38e6ebe88e44e35df6a80f4c27513f59e84cb13689a3f175294da0017337"
    end
  end

  def install
    bin.install "costsplit"
    bin.install_symlink "costsplit" => "ocs"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/costsplit --version").strip
    assert_match "Usage: ocs", shell_output("#{bin}/ocs --help")
  end
end
