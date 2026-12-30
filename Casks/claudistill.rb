cask "claudistill" do
  version "1.0.1"
  sha256 "864bc5c66c5c0f8b7d160e06d1134be5c1c3a98089d8cc430b7d0d1fad269aca"

  url "https://github.com/jPress05/claudistill/releases/download/v#{version}/Claudistill-#{version}.zip"
  name "Claudistill"
  desc "Native macOS app to extract, browse, search, and export Claude Code sessions"
  homepage "https://github.com/jPress05/claudistill"

  depends_on macos: :sonoma

  app "Claudistill.app"

  zap trash: [
    "~/Library/Caches/io.github.jpress05.Claudistill",
    "~/Library/Preferences/io.github.jpress05.Claudistill.plist",
  ]

  caveats <<~EOS
    This app is ad-hoc signed rather than Apple-notarized.
    If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/Claudistill.app"
  EOS
end
