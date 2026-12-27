cask "vellum" do
  version "2.0.0"
  sha256 "f68e606a40edf8ad95d8332856785bc69c92718faf5afaec71064cc02fb4bdd2"

  url "https://github.com/emre-t808/vellum/releases/download/v#{version}/Vellum-#{version}.dmg",
      verified: "github.com/emre-t808/vellum/"
  name "Vellum"
  desc "Instant, offline-first macOS reader for Markdown, diagrams, notebooks, and data"
  homepage "https://github.com/emre-t808/vellum"

  livecheck do
    url "https://github.com/emre-t808/vellum/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Vellum.app"
  binary "#{appdir}/Vellum.app/Contents/MacOS/vellum-cli", target: "vellum"

  zap trash: [
    "~/Library/Caches/com.happiness.vellum",
    "~/Library/HTTPStorages/com.happiness.vellum",
    "~/Library/Preferences/com.happiness.vellum.plist",
    "~/Library/Saved Application State/com.happiness.vellum.savedState",
  ]
end
