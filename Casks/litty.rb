cask "litty" do
  version "0.8.17"
  sha256 "3455133c28ef2651876ce03c6b8b299ae76563d7bad2b7d13f9ce3ece94ec8cd"

  url "https://gitlab.com/api/v4/projects/sutipojr%2Flitty/packages/generic/litty/#{version}/litty-#{version}-macos-universal.dmg"
  name "litty"
  desc "Tiny, fast, zero-config terminal emulator"
  homepage "https://gitlab.com/sutipojr/litty"

  app "litty.app"
  binary "#{appdir}/litty.app/Contents/MacOS/litty"

  # The app is ad-hoc signed, not notarized: clear the download quarantine so it opens normally.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/litty.app"]
  end

  zap trash: "~/.cache/litty"
end
