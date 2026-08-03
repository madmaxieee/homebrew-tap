cask "taigi-telex" do
  version "0.1.1"
  sha256 "0fa6ac77eb3457f58611b0ba9c5e5dbd1d00446286a4fd5dfa2a583bf60fe249"

  url "https://github.com/madmaxieee/taigi-telex/releases/download/v#{version}/TaigiTelex-v#{version}.pkg"
  name "Tâi-gí Telex"
  desc "Taiwanese macOS input method with Telex-style tone keys"
  homepage "https://github.com/madmaxieee/taigi-telex"

  depends_on macos: ">= :big_sur"

  pkg "TaigiTelex-v#{version}.pkg"

  uninstall pkgutil: "com.kahiok.inputmethod.TaigiTelex"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "/Library/Input Methods/TaigiTelex.app"],
                   sudo: true
  end
end
