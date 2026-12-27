cask "doslib" do
  version "1.5.29"
  sha256 "dfa3958551fcda4bd7b73c1787faee8b2f812579105dd7e219ec661acf142c14"

  url "https://github.com/mormitech/dos-library/releases/download/v#{version}/DOSlib_#{version}_universal.dmg"
  name "DOSlib"
  desc "Library and launcher for DOS games, with open-source remakes or DOSBox"
  homepage "https://github.com/mormitech/dos-library"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "DOSlib.app"

  # The app is not notarized yet, so Gatekeeper would block its first launch; clear the quarantine flag it got
  # when it was downloaded. (A third-party tap may do this; the main homebrew-cask repository does not allow it.)
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/DOSlib.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/doslib"
end
