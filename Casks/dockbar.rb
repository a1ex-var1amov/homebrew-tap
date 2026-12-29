cask "dockbar" do
  version "1.0.0"
  sha256 "91a0afbd25d708d9f9b03d1b8093f70ff0fab5a1c8839e75eabd84fcc2629c62"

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
    DockBar isn't notarized by Apple, so macOS blocks it the first time you open it.
    In that message, click Done, not Move to Trash. Then go to
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
