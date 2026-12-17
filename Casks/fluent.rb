cask "fluent" do
  version "2.4.0"
  sha256 "44f5bf6e7b900e35ab715d856d73cd739785cfc24da3c81eb0229c37a3562255"

  url "https://fluentmac.app/download/Fluent-#{version}.dmg"
  name "Fluent"
  desc "AI assistant that works in every app"
  homepage "https://fluentmac.app/"

  livecheck do
    url "https://fluentmac.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Fluent.app"
end
