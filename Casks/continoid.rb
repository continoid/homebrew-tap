cask "continoid" do
  on_arm do
    version "1.0.6"
    sha256 "878c16ac9e2e1e148a986db50300122eefb18369c50703f11034ca43d5305cde"

    url "https://github.com/continoid/continoid/releases/download/v#{version}/Continoid-#{version}-macOS.dmg"
    auto_updates true
  end
  on_intel do
    version "1.0.6"
    sha256 "8e8fc4eea9ec799e5996bc07f5fed084f97124d51c2232689911cab8bcef5271"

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

