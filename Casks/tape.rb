cask "tape" do
  version "0.1.5"
  sha256 "dc22cda8e26fe1167180c725656c36d2b03e6bd450012c9487073e1b23be7e5c"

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
