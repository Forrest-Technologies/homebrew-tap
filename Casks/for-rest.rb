cask "for-rest" do
  version :latest
  sha256 :no_check

  url "https://github.com/Forrest-Technologies/for-rest/releases/latest/download/For-Rest-macos.zip"
  name "For-Rest"
  desc "Local-first, code-first API workbench for people who live in an IDE"
  homepage "https://github.com/Forrest-Technologies/for-rest"

  depends_on macos: ">= :monterey"

  app "For-Rest.app"

  caveats <<~EOS
    For-Rest is currently distributed unsigned (no Apple Developer certificate),
    so macOS Gatekeeper will quarantine it on first launch.

    Either install without quarantine:
      brew install --cask --no-quarantine for-rest

    Or, after installing, approve it once:
      Right-click For-Rest.app in /Applications and choose "Open",
      or allow it under System Settings > Privacy & Security.
  EOS

  zap trash: [
    "~/Library/Containers/com.forrest.maui",
    "~/Library/Application Support/ForRest",
  ]
end
