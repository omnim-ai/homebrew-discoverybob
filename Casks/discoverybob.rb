cask "discoverybob" do
  version "0.1.3"
  sha256 "2bdc8839ed8f6354eeaf24d4f1d2d6ea07fae49a362f2781e62050d777ae58a8"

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
