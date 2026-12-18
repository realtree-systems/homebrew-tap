class Jyro < Formula
  desc "Command line interpreter for the Jyro language"
  homepage "https://github.com/realtree-systems/jyro-cli"
  version "1.0.0-rc.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtree-systems/jyro-cli/releases/download/v1.0.0-rc.4/jyro-macos-arm64.tar.gz"
      sha256 "14b69c45c242448c98caf011c8e4dede954e11048c9870fb1e685f994be0996b"
    else
      url "https://github.com/realtree-systems/jyro-cli/releases/download/v1.0.0-rc.4/jyro-macos-x64.tar.gz"
      sha256 "c27b10a7433e146b6cbd1d429cee4447935d4188f77d1345719a47bcc0c4992b"
    end
  end

  def install
    bin.install "Jyro" => "jyro"
  end

  test do
    assert_match "jyro", shell_output("#{bin}/jyro --version")
  end
end
