cask "tape" do
  version "0.1.3"
  sha256 "eb6f1eaa13f1e9beb57742f59aec77321ef6fd042c95b278ee19c81c1b5c4f8e"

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
