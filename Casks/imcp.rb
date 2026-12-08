cask "imcp" do
  version "1.9.1"
  sha256 "7e3c227dd42647ec653d05267641d4198fd5b90c539a2e4f0099c85a5542d5a6"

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
