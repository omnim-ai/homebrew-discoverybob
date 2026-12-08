cask "discoverybob" do
  version "0.1.48"
  sha256 "13594be287c177ffb6a3090e19705d701b8846b0598d6d4b67a75600d540c2f0"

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
