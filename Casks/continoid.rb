cask "continoid" do
  on_arm do
    version "1.0.7"
    sha256 "643a577dd59d77a1aebed559c2070fccec550447fd4707e457372ef2dd6508a3"

    url "https://github.com/continoid/continoid/releases/download/v#{version}/Continoid-#{version}-macOS.dmg"
    auto_updates true
  end
  on_intel do
    version "1.0.7"
    sha256 "6b2de5b89408852b08333b5ad9d5ac96f02ff72cbf34be11682a21345cab39d2"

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

