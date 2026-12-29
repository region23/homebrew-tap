cask "tape" do
  version "0.1.1"
  sha256 "33f8315f2e05c0ca0c6a209e5f78e681ececd733f163da42fecfa7f453c25c6a"

  url "https://github.com/region23/tape/releases/download/v#{version}/Tape-#{version}.zip",
      verified: "github.com/region23/tape/"
  name "Tape"
  desc "Local-first meeting recorder and AI notetaker"
  homepage "https://tape.makeitbeta.ru/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "ffmpeg"
  depends_on macos: :tahoe

  app "Tape.app"

  uninstall quit: "ru.makeitbeta.tape"

  # Recordings in ~/Documents/Tape are never removed.
  zap trash: "~/Library/Application Support/Tape"
end
