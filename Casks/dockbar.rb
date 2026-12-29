cask "dockbar" do
  version "1.0.1"
  sha256 "7f68926959181b1fba88dee879291d284a7eccb2064304ee58d050b69ce5409c"

  url "https://github.com/a1ex-var1amov/DockBar/releases/download/v#{version}/DockBar-#{version}.zip"
  name "DockBar"
  desc "Flat, full-width bar that replaces the Dock"
  homepage "https://github.com/a1ex-var1amov/DockBar"

  depends_on macos: :tahoe

  app "DockBar.app"

  # Quitting normally is what puts Apple's Dock back.
  uninstall quit: "local.dockbar"

  zap trash: "~/Library/Preferences/local.dockbar.plist"

  caveats <<~EOS
    macOS blocks DockBar at first, because Homebrew marks downloaded apps as quarantined and
    DockBar isn't notarized: it is self-signed, so Apple hasn't checked it.

    If you trust it, clear the quarantine flag and open it:
      xattr -dr com.apple.quarantine #{appdir}/DockBar.app
      open #{appdir}/DockBar.app

    Or open it, click Done (not Move to Trash) in the message, then click Open Anyway in
    System Settings > Privacy & Security.
  EOS
end
