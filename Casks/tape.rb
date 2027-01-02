cask "tape" do
  version "0.2.0"
  sha256 "5e7e4f3d95d7c4d5b7851f7ed7949cdc6bcdbd29d4d4e470cf2f6da70ee33e80"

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
