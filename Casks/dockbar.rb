cask "dockbar" do
  version "1.0.1"
  sha256 "7f68926959181b1fba88dee879291d284a7eccb2064304ee58d050b69ce5409c"

  url "https://github.com/a1ex-var1amov/DockBar/releases/download/v#{version}/DockBar-#{version}.zip"
  name "DockBar"
  desc "Flat, full-width bar that replaces the Dock"
  homepage "https://github.com/a1ex-var1amov/DockBar"

  depends_on macos: :tahoe

  app "DockBar.app"

  # DockBar isn't notarized, so macOS would refuse to open it while it's quarantined.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/DockBar.app"], must_succeed: false
  end

  # An update can reuse the old app's folder, which may still carry the flag.
  postflight_steps do
    run "/usr/bin/xattr", args:         ["-d", "com.apple.quarantine", "{{appdir}}/DockBar.app"],
                          must_succeed: false,
                          print_stderr: false
  end

  # Quitting normally is what puts Apple's Dock back.
  uninstall quit: "local.dockbar"

  zap trash: "~/Library/Preferences/local.dockbar.plist"

  caveats <<~EOS
    DockBar is self-signed and not notarized, so Apple hasn't checked it. Installing it
    here clears the macOS quarantine flag, so it opens without Gatekeeper's warning.
  EOS
end
