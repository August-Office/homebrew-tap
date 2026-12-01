cask "skills-atlas" do
  version "0.1.1"
  sha256 "458d4c686c0ce2cd4992b0c098deff9b2a81b472bd2e5012f88dcb52ac945735"

  url "https://github.com/August-Office/skills-atlas/releases/download/v#{version}/SkillsAtlas-#{version}.dmg"
  name "Skills Atlas"
  desc "Browse, compare and install the skills your coding agents read"
  homepage "https://github.com/August-Office/skills-atlas"

  livecheck do
    url "https://github.com/August-Office/skills-atlas/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Skills Atlas.app"

  # Skills themselves live in each agent's folders and in iCloud Drive, and are never removed.
  zap trash: [
    "~/Library/Application Support/Skills Atlas",
    "~/Library/Caches/com.augustoffice.SkillsAtlas",
    "~/Library/HTTPStorages/com.augustoffice.SkillsAtlas",
    "~/Library/Preferences/com.augustoffice.SkillsAtlas.plist",
    "~/Library/Saved Application State/com.augustoffice.SkillsAtlas.savedState",
  ]
end
