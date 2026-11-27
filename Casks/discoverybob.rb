cask "discoverybob" do
  version "0.1.0"
  sha256 "d0630d407dd8c7bda031ed6317cc6bb17f625e37a7bc17ccbc7d524147d49f32"

  url "https://discoverybob.com/download/v#{version}/DiscoveryBob-macos-arm64.zip"
  name "DiscoveryBob"
  desc "Live coach for customer-discovery calls"
  homepage "https://discoverybob.com/"

  livecheck do
    url "https://discoverybob.com/download/latest/VERSION"
    regex(/^v?(\d+(?:\.\d+)+)$/)
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "DiscoveryBob.app"

  zap trash: "~/Library/Application Support/discoverybob"
end
