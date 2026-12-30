cask "tape" do
  version "0.1.4"
  sha256 "71e4cdf412f81082fad284900dbe0fe3cf8fbaba9e02bf23db93c2e1f8f2af35"

  url "https://github.com/region23/tape/releases/download/v#{version}/Tape-#{version}.zip"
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
