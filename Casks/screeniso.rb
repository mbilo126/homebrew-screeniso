cask "screeniso" do
  version "0.2.0"
  sha256 "f6bd9e621d3026be006c17a7fdef334cfb30243aa490b9a3d69df8a3a995411e"

  url "https://github.com/mbilo126/screen-iso/releases/download/v#{version}/ScreenISO-#{version}.zip"
  name "ScreenISO"
  desc "Keeps the computer awake and locks the screen with the native lock"
  homepage "https://github.com/mbilo126/screen-iso"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ScreenISO.app"

  # ScreenISO is signed ad hoc and not notarized: without this step Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/ScreenISO.app"]
  end

  uninstall quit: "it.yellowtech.screeniso"

  zap trash: [
    "~/Library/Application Support/ScreenISO",
    "~/Library/Logs/ScreenISO",
    "~/Library/Preferences/it.yellowtech.screeniso.plist",
    "~/Library/Screen Savers/ScreenISOSaver.saver",
    "~/Library/Screen Savers/ScreenISOClawd.saver",
    "~/Library/Screen Savers/ScreenISO-*.saver",
    "~/Library/Caches/ScreenISO",
    "~/.claude/skills/screeniso-salvaschermo",
  ]

  caveats <<~EOS
    Coperchio (pmset disablesleep) needs a sudoers rule in /etc/sudoers.d/screeniso.
    Remove it from the panel (Sistema, "Rimuovi" next to "Regola sudoers") before uninstalling, or run:
      sudo rm /etc/sudoers.d/screeniso
  EOS
end
