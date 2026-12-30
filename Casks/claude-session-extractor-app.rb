cask "claude-session-extractor-app" do
  version "1.0.0"
  sha256 "d10e1af0e4cffdf218b90029a0eaef9335a1b55f2ef14ebc378b33952865ff9b"

  url "https://github.com/jPress05/claude-session-extractor-app/releases/download/v#{version}/Claude-Session-Extractor-#{version}.zip"
  name "Claude Session Extractor"
  desc "Native macOS GUI for browsing, searching, and exporting Claude Code sessions"
  homepage "https://github.com/jPress05/claude-session-extractor-app"

  depends_on macos: :sonoma

  app "Claude Session Extractor.app"

  zap trash: [
    "~/Library/Caches/io.github.jpress05.ClaudeSessionExtractor",
    "~/Library/Preferences/io.github.jpress05.ClaudeSessionExtractor.plist",
  ]

  caveats <<~EOS
    This app is ad-hoc signed rather than Apple-notarized.
    If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/Claude Session Extractor.app"
  EOS
end
