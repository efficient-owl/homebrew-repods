cask "repods" do
  version "1.1.0"
  sha256 "938b8c35e09c8921c07feefedd36f689012ded9c044a4765681450c3ee5a5fca"

  url "https://github.com/efficient-owl/repods/releases/download/v#{version}/RePods-#{version}-arm64.dmg"
  name "RePods"
  desc "Native macOS controller for OnePlus, OPPO, realme, DIZO, Nothing, CMF, Xiaomi, Redmi and POCO earbuds"
  homepage "https://github.com/efficient-owl/repods"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "RePods.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/RePods.app"]
  end

  caveats do
    <<~EOS
      RePods is ad-hoc signed and not notarized by Apple. This cask removes the
      download quarantine flag so it can open normally from /Applications.
    EOS
  end
end
