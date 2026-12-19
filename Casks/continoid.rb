cask "continoid" do
  version "1.0.1"
  sha256 "263ddeadbe4123b364cb92393ce2c7851975e4c0438213a38c944737497cab42"

  url "https://github.com/continoid/continoid/releases/download/v#{version}/Continoid-#{version}-macOS.dmg"
  name "Continoid"
  desc "Local-first clipboard, notifications, calls, texts, and file bridge between Android and macOS"
  homepage "https://github.com/continoid/continoid"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-rev\.\d+)?(?:-beta\.\d+)?)$/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "Continoid.app"

  postflight_steps do
    # Builds are ad-hoc signed without an Apple Developer ID certificate.
    # Remove the download quarantine attribute so Gatekeeper allows first launch.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Continoid.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.continoid.app",
    "~/Library/Caches/com.continoid.app",
    "~/Library/Preferences/com.continoid.app.plist",
  ]

  caveats <<~EOS
    Continoid is ad-hoc signed without an Apple Developer ID certificate.
    If macOS still blocks launch, allow it in System Settings -> Privacy & Security.
  EOS
end
