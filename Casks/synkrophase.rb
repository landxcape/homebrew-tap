cask "synkrophase" do
  version "0.1.5"
  sha256 "cdc79d9b98b41208b96df0c560645e5cfb406a0d50eed7a3f6c230fb3d91f54f"

  url "https://github.com/landxcape/synkrophase-gui/releases/download/v#{version}/Synkrophase-macos-arm64.zip"
  name "Synkrophase"
  desc "Native menu bar controller synchronizer for local networks"
  homepage "https://github.com/landxcape/synkrophase-gui"

  depends_on macos: :sonoma
  depends_on formula: "landxcape/tap/synkrophase"

  app "Synkrophase.app"

  zap trash: [
    "~/.synkro",
    "~/Library/Preferences/com.shakyapurna.synkrophase-gui.plist",
  ]
end
