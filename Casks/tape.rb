cask "tape" do
  version "0.1.0"
  sha256 "5ed6c7b7e9409fa0c9f741f052c27148360e6b8a5a3e1f4101b2e6f7053f25df"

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
  depends_on macos: ">= :tahoe"

  app "Tape.app"

  uninstall quit: "ru.makeitbeta.tape"

  # Recordings in ~/Documents/Tape are never removed.
  zap trash: "~/Library/Application Support/Tape"
end
