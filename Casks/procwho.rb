cask "procwho" do
  version "0.1.0"
  sha256 "fa41621a1f957acd1b03e374f02dafc3ae7f7f4982b967f5914041a6b3ef4858"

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
