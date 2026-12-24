# kopermail project - Schelstraete Bart
# https://github.com/bschelst/kopermail
# SPDX-License-Identifier: GPL-3.0-only

class KopermailTui < Formula
  desc "Terminal version of the Kopermail mail client"
  homepage "https://github.com/bschelst/kopermail"
  url "https://github.com/bschelst/kopermail/releases/download/v0.5.53/kopermail-tui-0.5.53-macos-arm64.tar.gz"
  sha256 "9c1cdf37465f0ed2cd5591bca02374a231ace3476872f5167b209d9b4ad01458"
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
