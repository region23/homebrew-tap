cask "tape" do
  version "0.1.6"
  sha256 "ff471681b35d50b090b126da6542890f5406bd7d2ace58e815d3f3d7df7b05bd"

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
