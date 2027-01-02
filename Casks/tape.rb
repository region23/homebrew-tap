cask "tape" do
  version "0.2.1"
  sha256 "53ff6167b2ecfab519872a312acdfc43f1835b96dc7e3e32d86091cf88f44e4c"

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
