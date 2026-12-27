# typed: strict
# frozen_string_literal: true

# Command-line tool for RealTreeDB Server.
class Rtdbs < Formula
  desc "Command-line tool for RealTreeDB Server"
  homepage "https://www.realtreedb.com"
  version "0.1.6"
  license :cannot_represent

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.6/rtdbs-macos-arm64.tar.gz"
      sha256 "e10cce5e3903dc0be7666166da39a6bfe878c30f44f54c925bb164ac74b8c5d1"
    else
      url "https://github.com/realtree-systems/realtreedb-server-releases/releases/download/rtdbs-v0.1.6/rtdbs-macos-x64.tar.gz"
      sha256 "119bcace16224439bb551ce095cd0ea29db9e5047ef5df3c8064aa9633835c07"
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
