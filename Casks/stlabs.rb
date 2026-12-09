# Homebrew cask for the stlabs command line. render-cask.sh fills in the version, the download address and
# the checksums from the published release, and update-tap.sh commits the result to the tap. A cask keeps the
# release folder exactly as the release built it, and links its launcher into bin; a formula would rewrite the
# install name of libpython and sign it again, which changes a file the release may have signed.
cask "stlabs" do
  version "0.5.0"

  on_macos do
    on_arm do
      sha256 "8228ea22a8b3b0d6961fc080c75329f80516e957e1babf39d916f6efe947c302"

      url "https://github.com/Standard-Template-Labs/cli/releases/download/v#{version}/stlabs-#{version}-darwin-arm64.tar.gz"
    end

    depends_on arch: :arm64
  end
  on_linux do
    on_intel do
      sha256 "e141f006fdb939e30b6e226b6d8f21e6330e56775866b051a08cf3e79461ba31"

      url "https://github.com/Standard-Template-Labs/cli/releases/download/v#{version}/stlabs-#{version}-linux-x86_64.tar.gz"
    end

    depends_on arch: :x86_64
  end

  name "stlabs"
  desc "Command-line tool for the STLabs API"
  homepage "https://github.com/Standard-Template-Labs/cli"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  binary "stlabs/stlabs"
end
