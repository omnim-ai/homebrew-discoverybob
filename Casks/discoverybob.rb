cask "discoverybob" do
  version "0.1.49"
  sha256 "bd0df3802179d9ba7a203e35ae326d1ed8a0df1bddb4f95706fc52c264303314"

  url "https://discoverybob.com/download/v#{version}/DiscoveryBob-macos-arm64.zip"
  name "DiscoveryBob"
  desc "Live coach for customer-discovery calls"
  homepage "https://discoverybob.com/"

  livecheck do
    url "https://discoverybob.com/download/latest/VERSION"
    regex(/^v?(\d+(?:\.\d+)+)$/)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DiscoveryBob.app"

  zap trash: "~/Library/Application Support/discoverybob"
end
