# kopermail project - Schelstraete Bart
# https://github.com/bschelst/kopermail
# SPDX-License-Identifier: GPL-3.0-only

class KopermailGateway < Formula
  desc "Gateway that lets Kopermail use the mail session of this Mac"
  homepage "https://github.com/bschelst/kopermail"
  url "https://github.com/bschelst/kopermail/releases/download/v0.5.31/kopermail-gateway-0.5.31-macos-arm64.tar.gz"
  sha256 "d78e02e7c1e6582d4bce2a1c37a76384a6e60c5078a51bdd79a06c7444427fa7"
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
      Set it up with `kopermail-gateway init`, see `kopermail-gateway help`.
      Then add the gateway in Kopermail with its fingerprint
      (`kopermail-gateway fingerprint`).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kopermail-gateway --version")
  end
end
