# kopermail project - Schelstraete Bart
# https://github.com/bschelst/kopermail
# SPDX-License-Identifier: GPL-3.0-only

class KopermailTui < Formula
  desc "Terminal version of the Kopermail mail client"
  homepage "https://github.com/bschelst/kopermail"
  url "https://github.com/bschelst/kopermail/releases/download/v0.5.31/kopermail-tui-0.5.31-macos-arm64.tar.gz"
  sha256 "b36f33c65d9e68456f4fa0fd660ba9fbb7e5ee872b3ed17caab45cfa45c90a15"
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
