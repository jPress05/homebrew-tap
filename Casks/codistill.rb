cask "codistill" do
  version "1.0.0"
  sha256 "031cb839ba313795a170b6c9a74f835c9f5206debbbdbdd3358dc7ec529f20f3"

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
