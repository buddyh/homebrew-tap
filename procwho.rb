# typed: false
# frozen_string_literal: true

class Procwho < Formula
  desc "See which work owns each macOS process"
  homepage "https://github.com/buddyh/procwho"
  url "https://github.com/buddyh/procwho/releases/download/v0.2.0/procwho-0.2.0-macos-universal.tar.gz"
  sha256 "370131c53ed54c0991e32221a243cf71c68ebd77df22d2f3552a22f37f0d5468"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "procwho"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/procwho --version")
  end
end
