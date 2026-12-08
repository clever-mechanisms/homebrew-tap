cask "framelo" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "6fb84f295385202f589e0c15b1ec261afae1d7c9cc18690d4b840b16b67ee592",
         intel: "131c9edd5ac76d912bf8540a896053de68e117452d7866399ee889515ff8ce15"

  url "https://github.com/clever-mechanisms/framelo/releases/download/v#{version}/Framelo-#{arch}.dmg"
  name "Framelo"
  desc "Screen recorder and editor with auto-zoom, cursor effects, and local captions"
  homepage "https://getframelo.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Framelo.app"

  zap trash: [
    "~/Library/Application Support/Framelo",
    "~/Library/Caches/dev.clevermechanisms.Framelo",
    "~/Library/Preferences/dev.clevermechanisms.Framelo.plist",
    "~/Library/Saved Application State/dev.clevermechanisms.Framelo.savedState",
  ]
end
