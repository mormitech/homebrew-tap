cask "mormiplayer" do
  version "0.13.0"

  name "mormiPlayer"
  desc "MPC-HC style video player for macOS, Windows and Linux, on libmpv"
  homepage "https://github.com/mormitech/mormiPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_macos do
    sha256 "b8776232860bd15e8770071ceadfbbf20d8488febe4d0436da27d528a40a4576"

    url "https://github.com/mormitech/mormiPlayer/releases/download/v#{version}/mormiPlayer-macos-arm64.zip"

    depends_on arch: :arm64
    depends_on macos: :monterey

    app "mormiPlayer.app"
    binary "#{appdir}/mormiPlayer.app/Contents/MacOS/mormiplayer"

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
    sha256 "50868a9f9819878ec3d69a49478be80225ed429d0d6287c24ff9abb8b36f6abe"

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
