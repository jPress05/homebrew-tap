cask "claudistill" do
  version "1.0.1"
  sha256 "86c6b21360a56c2d488e11c7a7e72813ea21dd9bc8c16ec3bef29a108f2659eb"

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
