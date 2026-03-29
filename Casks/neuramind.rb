cask "neuramind" do
  version "0.2.0"
  sha256 "9e089dc671434fce6cc6c74ab5dc0e7504de4a3bb8d9a87d57de7a71504a5683"

  url "https://github.com/dsatyam09/NeuraMind/releases/download/v#{version}/NeuraMind-#{version}-arm64.dmg"
  name "NeuraMind"
  desc "Ambient memory and context engine for screen activity"
  homepage "https://github.com/dsatyam09/NeuraMind"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "NeuraMind.app"

  zap trash: [
    "~/Library/Application Support/NeuraMind",
    "~/Library/Preferences/com.neuramind.app.plist",
  ]
end
