cask "hearthru" do
  arch arm: "AppleSilicon-arm64", intel: "Intel-x86_64"

  version "1.0"
  sha256 arm:   "7804ab6fbbf92fa0c62033dcfd3bb126bb9ce3b0dd1147c1fe42b2127e0356e7",
         intel: "910aa8174525bd2eb0aef830ccf9d2963bb8cb97ea7a07ea0a8f19cd31f458e9"

  url "https://github.com/Yi0027/HearThru/releases/download/v#{version}/HearThru-#{version}-#{arch}.dmg"
  name "HearThru"
  desc "Real-time ambient microphone pass-through for macOS with ANE noise reduction"
  homepage "https://github.com/Yi0027/HearThru"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "HearThru.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/HearThru.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/HearThru",
    "~/Library/Preferences/com.hearthru.app.plist",
  ]
end
