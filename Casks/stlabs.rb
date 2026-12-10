# Homebrew cask for the stlabs command line. render-cask.sh fills in the version, the download address and
# the checksums from the published release, and update-tap.sh commits the result to the tap. A cask keeps the
# release folder exactly as the release built it, and links its launcher into bin; a formula would rewrite the
# install name of libpython and sign it again, which changes a file the release may have signed.
cask "stlabs" do
  version "0.6.0"

  on_macos do
    on_arm do
      sha256 "d1e231ed65c68fed922f473e4d11d1b64d3f4a1132d54a405c260354472a17ce"

      url "https://github.com/Standard-Template-Labs/cli/releases/download/v#{version}/stlabs-#{version}-darwin-arm64.tar.gz"
    end

    depends_on arch: :arm64
  end
  on_linux do
    on_intel do
      sha256 "71ce37d612b93ba1aaf602ae4df8788b28ee9b97ab63fc26fb2100cd87ac5271"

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
