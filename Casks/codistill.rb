cask "codistill" do
  version "1.0.0"
  sha256 "fc4a35a55064511a856670af768ea5aab56a0980a28fcbb04c7b99b3b7488de9"

  url "https://github.com/jPress05/codistill/releases/download/v#{version}/Codistill-#{version}.zip"
  name "Codistill"
  desc "Native macOS app to extract, browse, search, and export OpenAI Codex sessions"
  homepage "https://github.com/jPress05/codistill"

  depends_on macos: :sonoma

  app "Codistill.app"

  zap trash: [
    "~/Library/Caches/io.github.jpress05.Codistill",
    "~/Library/Preferences/io.github.jpress05.Codistill.plist",
  ]

  caveats <<~EOS
    This app is ad-hoc signed rather than Apple-notarized.
    If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/Codistill.app"
  EOS
end
