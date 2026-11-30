cask "imcp" do
  version "1.9.0"
  sha256 "cbdd01ab99482d32b6ef148e93d2022a36810c981af7443eda709d4569183ed0"

  url "https://github.com/mattt/iMCP/releases/download/#{version}/iMCP.zip"
  name "iMCP"
  desc "MCP server app for your application"
  homepage "https://github.com/mattt/iMCP"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "iMCP.app"

  zap trash: [
    "~/Library/Application Support/iMCP",
    "~/Library/Caches/iMCP",
    "~/Library/Containers/co.dododo.iMCP",
    "~/Library/Preferences/co.dododo.iMCP.plist",
  ]
end
