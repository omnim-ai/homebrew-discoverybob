cask "discoverybob" do
  version "0.1.43"
  sha256 "9343f34d1dcdbb671b7039783ced21c1d069f7f9a7c3c0d8540924dbd5d8308f"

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
