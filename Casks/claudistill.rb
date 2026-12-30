cask "claudistill" do
  version "1.0.0"
  sha256 "31957be1f7f93f7e85fc5178aebce870bebb3c7b2728439ece9700233e4ac25e"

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
