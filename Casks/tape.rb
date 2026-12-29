cask "tape" do
  version "0.1.2"
  sha256 "faed247d0b9ec596fc042f5659f6b3cf901205ab7ff56201565c481b75f7c479"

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
