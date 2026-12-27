# typed: strict
# frozen_string_literal: true

# Command-line tool for RealTreeDB Server.
class Rtdbs < Formula
  desc "Command-line tool for RealTreeDB Server"
  homepage "https://www.realtreedb.com"
  version "0.1.5"
  license :cannot_represent

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.5/rtdbs-macos-arm64.tar.gz"
      sha256 "1c09fc30fda108f6944b3e12562bbf77ca6e29057a04f3d4864d24ea6f3dbcf2"
    else
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.5/rtdbs-macos-x64.tar.gz"
      sha256 "4f8260b228ca401c098558ca844375b484327884b0ec6ec33091242bcea31f8c"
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
