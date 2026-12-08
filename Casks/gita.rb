cask "gita" do
  version "0.3.1"
  sha256 "4496ccb1f8a6b149e3be182b1c5d668ee7debc43383f190a1c468ff3d5da6873"

  url "https://github.com/clever-mechanisms/gita/releases/download/v#{version}/Gita-#{version}-macos.zip",
      verified: "github.com/clever-mechanisms/gita/"
  name "Gita"
  name "Gitā"
  desc "Native macOS Git client with worktrees, GitHub PRs, Vercel deploys and agent tracking"
  homepage "https://getgita.app/"

  livecheck do
    url "https://getgita.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Gita.app"

  zap trash: [
    "~/Library/Application Support/dev.clevermechanisms.Gita",
    "~/Library/Caches/dev.clevermechanisms.Gita",
    "~/Library/HTTPStorages/dev.clevermechanisms.Gita",
    "~/Library/Preferences/dev.clevermechanisms.Gita.plist",
    "~/Library/Saved Application State/dev.clevermechanisms.Gita.savedState",
  ]
end
