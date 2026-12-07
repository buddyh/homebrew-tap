cask "procwho" do
  version "0.2.0"
  sha256 "b5cc5a95645223f8f9745765c59b3d07b4b8aeefbae57c6fdfa95000697bfdcd"

  url "https://github.com/buddyh/procwho/releases/download/v#{version}/Procwho-#{version}.zip"
  name "Procwho"
  desc "Menu bar app showing which work owns each process"
  homepage "https://github.com/buddyh/procwho"

  depends_on macos: :sonoma

  app "Procwho.app"

  zap trash: [
    "~/.config/procwho",
    "~/.local/state/procwho",
    "~/Library/Preferences/dev.procwho.app.plist",
  ]
end
