cask "mormiplayer" do
  version "0.16.1"

  name "mormiPlayer"
  desc "MPC-HC style video player for macOS, Windows and Linux, on libmpv"
  homepage "https://github.com/mormitech/mormiPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_macos do
    sha256 "8ce31d00227c5f0c4f32f8d7fb63d414c86a6fe7a17d58dc01acbfcd368ddf53"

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
    sha256 "224b2c32dd5471516dc5ffc6f24b743f6bea4382658a475ffc340c84785c07d3"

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
