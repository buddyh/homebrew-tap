# typed: false
# frozen_string_literal: true

class Procwho < Formula
  desc "See which work owns each macOS process"
  homepage "https://github.com/buddyh/procwho"
  url "https://github.com/buddyh/procwho/releases/download/v0.1.0/procwho-0.1.0-macos-universal.tar.gz"
  sha256 "6406a6f3b583e2f673141fa5111e3d10fbf88ec92f2def6419c66ea6e8d1128f"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "procwho"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/procwho --version")
  end
end
