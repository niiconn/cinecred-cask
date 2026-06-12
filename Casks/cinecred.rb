cask "cinecred" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.1"
  sha256 arm:   "6ef0a366bc7877034e92514cfa885eaa2bc8e2a2a09180e95c1bc0bf05a4ca6a",
         intel: "43a5c92299a79c9613209fe772800709b128e2fc0706017ce8061513345fd6d3"

  url "https://cinecred.com/dl/#{version}/cinecred-#{version}-mac-#{arch}.tar.gz"
  name "Cinecred"
  desc "Create beautiful film credits"
  homepage "https://cinecred.com/"

  livecheck do
    url "https://cinecred.com/dl/"
    regex(%r{href=.*?/dl/(\d+(?:\.\d+)+)/cinecred[._-]\1[._-]mac[._-](?:x86_64|arm64)\.tar\.gz}i)
  end

  depends_on macos: :big_sur

  app "Cinecred.app"

  zap trash: [
    "~/Library/Application Support/Cinecred",
    "~/Library/Preferences/Cinecred.plist",
    "~/Library/Saved Application State/Cinecred.savedState",
  ]

  caveats <<~EOS
    Cinecred is not Developer ID signed or notarized. If macOS blocks the app
    on first launch, right-click Cinecred.app and choose Open. If the Open
    button still does not appear, remove the quarantine attribute:

      sudo xattr -d com.apple.quarantine /Applications/Cinecred.app
  EOS
end
