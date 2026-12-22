class Jyro < Formula
  desc "Command line interpreter for the Jyro language"
  homepage "https://github.com/realtree-systems/jyro-cli"
  version "1.0.0-rc.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtree-systems/jyro-cli/releases/download/v1.0.0-rc.5/jyro-macos-arm64.tar.gz"
      sha256 "d5346e1099922ac741a1e0c7649ebd2443d9f216a5828684a469f0d41092a8a4"
    else
      url "https://github.com/realtree-systems/jyro-cli/releases/download/v1.0.0-rc.5/jyro-macos-x64.tar.gz"
      sha256 "5e45a018f8c3c71a6ed6c1c24e046e048db51f471eee3228d9dab379be209700"
    end
  end

  def install
    bin.install "Jyro" => "jyro"
    prefix.install "LICENSE.txt", "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match "jyro", shell_output("#{bin}/jyro --version")
  end
end
