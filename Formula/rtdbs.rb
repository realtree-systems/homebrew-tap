# typed: strict
# frozen_string_literal: true

# Command-line tool for RealTreeDB Server.
class Rtdbs < Formula
  desc "Command-line tool for RealTreeDB Server"
  homepage "https://www.realtreedb.com"
  version "0.1.7"
  license :cannot_represent

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.7/rtdbs-macos-arm64.tar.gz"
      sha256 "53e4fb9f67d43c91edb3dc58312841d21a0de20ca5d7509149ffb3bd539f25c9"
    else
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.7/rtdbs-macos-x64.tar.gz"
      sha256 "c03b303f7e9275eec5a3e48c369c1780a8a0b4dca5e1e61adb823f29086d7e30"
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
