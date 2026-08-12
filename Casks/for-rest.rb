cask "for-rest" do
  version :latest
  sha256 :no_check

  url "https://github.com/Forrest-Technologies/for-rest/releases/latest/download/For-Rest-macos.zip"
  name "For-Rest"
  desc "Local-first, code-first API workbench for people who live in an IDE"
  homepage "https://github.com/Forrest-Technologies/for-rest"

  depends_on macos: :monterey

  app "For-Rest.app"

  # For-Rest is unsigned (no Apple Developer certificate), so the downloaded
  # .app carries the com.apple.quarantine attribute and Gatekeeper blocks the
  # first launch. Homebrew's own unquarantine step only covers the .app
  # bundle's top-level xattr; strip it recursively here so nested resources
  # (e.g. the Mac Catalyst runtime bits) aren't quarantined either.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/For-Rest.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Application Support/ForRest",
    "~/Library/Containers/com.forrest.maui",
  ]

  caveats <<~EOS
    For-Rest is currently distributed unsigned (no Apple Developer certificate).
    This cask removes the quarantine flag automatically, so the first launch
    should just work. If Gatekeeper still blocks it (e.g. after a manual
    reinstall of the .app), approve it once:
      xattr -dr com.apple.quarantine /Applications/For-Rest.app
    Or right-click For-Rest.app in /Applications and choose "Open".
  EOS
end
