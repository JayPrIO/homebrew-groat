cask "groat@beta" do
  version "1.0.0-beta.2"
  sha256 "3e526e143a115fe03ad3f0fcc74de18ce3661e751a3cba472dc4c748505da44b"

  url "https://github.com/JayPrIO/groat-app/releases/download/#{version}/Groat-#{version}.dmg"
  name "Groat Terminal"
  desc "Market terminal with charts, screening, paper trading and AI reports"
  homepage "https://github.com/JayPrIO/groat-app"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-beta\.\d+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map { |release| release["tag_name"]&.[](regex, 1) unless release["draft"] }
    end
  end

  conflicts_with cask: "groat"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Groat.app"

  uninstall quit: "io.jaypr.groat"

  zap trash: [
    "~/Library/Application Support/Groat",
    "~/Library/Caches/io.jaypr.groat",
    "~/Library/HTTPStorages/io.jaypr.groat",
    "~/Library/Preferences/io.jaypr.groat.plist",
    "~/Library/Saved Application State/io.jaypr.groat.savedState",
  ]

  caveats <<~EOS
    Groat is not registered with Apple, so macOS will probably block the first launch.
    Open it once, then go to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
