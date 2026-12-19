cask "cuvant" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/aaravmaloo/cuvant/releases/download/v#{version}/Cuvant-#{version}.dmg"
  name "Cuvant"
  desc "Voice-controlled macOS desktop assistant with its own cursor and safety gate"
  homepage "https://github.com/aaravmaloo/cuvant"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Cuvant.app"

  zap trash: [
    "~/Library/Application Support/Cuvant",
    "~/Library/Caches/com.aaravmaloo.cuvant",
    "~/Library/HTTPStorages/com.aaravmaloo.cuvant",
    "~/Library/Logs/Cuvant",
    "~/Library/Preferences/com.aaravmaloo.cuvant.plist",
    "~/Library/Saved Application State/com.aaravmaloo.cuvant.savedState",
  ]

  caveats <<~EOS
    Cuvant is not notarized yet, so macOS blocks the first launch.
    Open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
