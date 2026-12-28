cask "pyrus" do
  version "0.13.0"
  sha256 "b2ca0662c8742383a421caf822aef2f92296f8317926862e3d2b276b7394d8c3"

  url "https://github.com/Insight4Core/markdown_reader/releases/download/v#{version}/Pyrus_#{version}_aarch64.dmg",
      verified: "github.com/Insight4Core/markdown_reader/"
  name "Pyrus"
  desc "Local-first Markdown reader and AI plan.md review workbench"
  homepage "https://insight4core.github.io/markdown_reader/en/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :catalina"

  app "Pyrus.app"

  zap trash: [
    "~/Library/Application Support/com.gtechoogle.mdreader",
    "~/Library/Caches/com.gtechoogle.mdreader",
    "~/Library/Preferences/com.gtechoogle.mdreader.plist",
    "~/Library/Saved Application State/com.gtechoogle.mdreader.savedState",
    "~/Library/WebKit/com.gtechoogle.mdreader",
  ]

  caveats <<~EOS
    Pyrus macOS builds are currently unsigned (not notarized with Apple).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/Pyrus.app
  EOS
end
