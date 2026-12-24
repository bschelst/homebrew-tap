# kopermail project - Schelstraete Bart
# https://github.com/bschelst/kopermail
# SPDX-License-Identifier: GPL-3.0-only

class KopermailGateway < Formula
  desc "Gateway that lets Kopermail use the mail session of this Mac"
  homepage "https://github.com/bschelst/kopermail"
  url "https://github.com/bschelst/kopermail/releases/download/v0.5.53/kopermail-gateway-0.5.53-macos-arm64.tar.gz"
  sha256 "92a2bbc15b8b56a317475fd691b9d717696967c68d601c768e1d60a171c53bf1"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "kopermail-gateway"
  end

  def caveats
    <<~EOS
      Run `kopermail-gateway setup` once, it asks the questions and
      shows the values for Kopermail. Guide:
      https://www.kopermail.com/guide/gateway
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kopermail-gateway --version")
  end
end
