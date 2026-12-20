cask "continoid" do
  on_arm do
    version "1.0.4"
    sha256 "62f0d00220853dc777d9abd1b96248d03adcc152c4b539f82b83231c67bcf83a"

    url "https://github.com/continoid/continoid/releases/download/v#{version}/Continoid-#{version}-macOS.dmg"
    auto_updates true
  end
  on_intel do
    version "1.0.4"
    sha256 "56fff1d31239e0712627c6d1b83c0da7e0936d4e86e63509f7b9731d54d2e0f9"

    url "https://github.com/continoid/continoid/releases/download/v#{version}/Continoid-#{version}-macOS-x86_64.dmg"
  end

  name "Continoid"
  desc "Local-first clipboard, notifications, calls, texts, and file bridge between Android and macOS"
  homepage "https://github.com/continoid/continoid"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-rev\.\d+)?(?:-beta\.\d+)?)$/i)
  end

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

