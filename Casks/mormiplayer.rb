cask "mormiplayer" do
  version "0.5.0"

  name "mormiPlayer"
  desc "MPC-HC style video player for macOS, Windows and Linux, on libmpv"
  homepage "https://github.com/mormitech/mormiPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_macos do
    sha256 "6db1310ed53290f2c31987d543b7b2d95185b6d13eef18d2ad60d348364ead77"

    url "https://github.com/mormitech/mormiPlayer/releases/download/v#{version}/mormiPlayer-macos-arm64.zip"

    depends_on arch: :arm64
    depends_on macos: :monterey

    app "mormiPlayer.app"
    # A mormiplayer command for the terminal comes with the next release: 0.5.0 looks for its
    # bundled libmpv next to the link instead of inside the app.

    # The app is not notarized yet, so Gatekeeper would block its first launch; clear the quarantine flag it got
    # when it was downloaded. (A third-party tap may do this; the main homebrew-cask repository does not allow it.)
    postflight_steps do
      run "/usr/bin/xattr",
          args:         ["-dr", "com.apple.quarantine", "{{appdir}}/mormiPlayer.app"],
          must_succeed: false
    end

    zap trash: "~/Library/Application Support/mormiPlayer"
  end

  on_linux do
    sha256 "ce3886bde31c13107947e3d35b862effa4b2a095798dd663bfa916a369233f96"

    url "https://github.com/mormitech/mormiPlayer/releases/download/v#{version}/mormiPlayer-linux-x64.tar.gz"

    depends_on arch: :x86_64

    # libmpv, FFmpeg and libass are in the package
    binary "mormiPlayer/mormiplayer"

    zap trash: "~/.config/mormiPlayer"

    caveats <<~EOS
      mormiPlayer needs glibc 2.39 or newer (Ubuntu 24.04, Debian 13, Fedora 40 or later).
      To add it to the desktop menu and "Open With", run:
        #{staged_path}/mormiPlayer/install.sh
    EOS
  end
end
