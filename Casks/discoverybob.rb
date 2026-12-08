cask "discoverybob" do
  version "0.1.47"
  sha256 "c4fc9561271c56cde76da09f1e83daa1d0ad46693d1641840023712c99852e0a"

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
