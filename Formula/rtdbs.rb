# typed: strict
# frozen_string_literal: true

# Command-line tool for RealTreeDB Server.
class Rtdbs < Formula
  desc "Command-line tool for RealTreeDB Server"
  homepage "https://www.realtreedb.com"
  version "0.1.4"
  license :cannot_represent

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.4/rtdbs-macos-arm64.tar.gz"
      sha256 "4638e931af0694d62f694de3293df938e9bca459e749209d38b9e8ccf5c11a20"
    else
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.4/rtdbs-macos-x64.tar.gz"
      sha256 "b4a380962da370a383049c9af7484e1d8130dc391785ddbb85a1db0e5028f2f1"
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
