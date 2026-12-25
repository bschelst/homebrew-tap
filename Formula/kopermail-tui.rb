# kopermail project - Schelstraete Bart
# https://github.com/bschelst/kopermail
# SPDX-License-Identifier: GPL-3.0-only

class KopermailTui < Formula
  desc "Terminal version of the Kopermail mail client"
  homepage "https://github.com/bschelst/kopermail"
  url "https://github.com/bschelst/kopermail/releases/download/v0.5.58/kopermail-tui-0.5.58-macos-arm64.tar.gz"
  sha256 "234fe4c090e031d259395687a4799f45f53511a4337faf7cfe86570817e0c001"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "kopermail-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kopermail-tui --version")
  end
end
