# typed: strict
# frozen_string_literal: true

# Command-line tool for RealTreeDB Server.
class Rtdbs < Formula
  desc "Command-line tool for RealTreeDB Server"
  homepage "https://www.realtreedb.com"
  version "0.1.2"
  license :cannot_represent

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.2/rtdbs-macos-arm64.tar.gz"
      sha256 "34d88a18da38803db77baec7a04310c77c35b61c849853f4aba6ed9efc73652c"
    else
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.2/rtdbs-macos-x64.tar.gz"
      sha256 "c10a6c9444602d4204042dc3c1df6b5e872dddaaa781df6c39b1ecbb2a1ce56f"
    end
  end

  def install
    bin.install "rtdbs"
    prefix.install "LICENSE.txt", "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtdbs --version")
  end
end
