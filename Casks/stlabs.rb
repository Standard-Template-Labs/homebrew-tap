# Homebrew cask for the stlabs command line. render-cask.sh fills in the version, the download address and
# the checksums from the published release, and update-tap.sh commits the result to the tap. A cask keeps the
# release folder exactly as the release built it, and links its launcher into bin; a formula would rewrite the
# install name of libpython and sign it again, which changes a file the release may have signed.
cask "stlabs" do
  version "0.4.0"

  on_macos do
    on_arm do
      sha256 "9f850599072ee1b7b0727732f3282d135d1e14c6ab98c9f0df12dbec7ee4137c"

      url "https://github.com/Standard-Template-Labs/cli/releases/download/v#{version}/stlabs-#{version}-darwin-arm64.tar.gz"
    end

    depends_on arch: :arm64
  end
  on_linux do
    on_intel do
      sha256 "0006d2a490fe91a45282116e858919ede7827e097d0d83aa53cdd9c38061dcd8"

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
