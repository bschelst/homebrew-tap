# kopermail project - Schelstraete Bart
# https://github.com/bschelst/kopermail
# SPDX-License-Identifier: GPL-3.0-only

cask "kopermail" do
  version "0.5.58"
  sha256 "5aca8418462de79049d07e203871b5e4af4ee71804558cbec70e0ad8d2925324"

  url "https://github.com/bschelst/kopermail/releases/download/v#{version}/kopermail-#{version}-macos-arm64.zip"
  name "Kopermail"
  desc "Native mail client for Microsoft 365, Outlook.com, Gmail, IMAP and POP3"
  homepage "https://github.com/bschelst/kopermail"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kopermail.app"

  # data dir is shared with kopermail-tui, zap removes the mail cache of both
  zap trash: [
    "~/Library/Application Support/kopermail",
    "~/Library/Caches/kopermail",
    "~/Library/LaunchAgents/io.github.bschelst.kopermail.plist",
    "~/Library/Preferences/io.github.bschelst.Kopermail.plist",
    "~/Library/Saved Application State/io.github.bschelst.Kopermail.savedState",
  ]

  caveats <<~EOS
    Kopermail is not notarized yet, so macOS blocks the first start.
    Open System Settings > Privacy & Security and click "Open Anyway"
    for Kopermail. This is needed only once.

    Updates: run `brew upgrade --cask kopermail`. The update notice in
    the app only links to the release page.
  EOS
end
