# Homebrew cask for the stlabs command line. render-cask.sh fills in the version, the download address and
# the checksums from the published release, and update-tap.sh commits the result to the tap. A cask keeps the
# release folder exactly as the release built it, and links its launcher into bin; a formula would rewrite the
# install name of libpython and sign it again, which changes a file the release may have signed.
cask "stlabs" do
  version "0.7.0"

  on_macos do
    on_arm do
      sha256 "9a29f48254e46358fd84c4ef1d855f7e2d08f3c6c46604ec71c5b995a3f8037c"

      url "https://github.com/Standard-Template-Labs/cli/releases/download/v#{version}/stlabs-#{version}-darwin-arm64.tar.gz"
    end

    depends_on arch: :arm64
  end
  on_linux do
    on_intel do
      sha256 "f0e7f0b63d84e730a58a36aeffd6daf91b144ce55ca6d3e375711e0ca8022394"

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
