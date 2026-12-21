cask "saberglow" do
  version "1.0.0"
  sha256 "081dee53201d519d8ecb5cb63fa9ed25fc4e6368cc04e750638ea5b52fa9c0bc"

  url "https://github.com/TaylorFinklea/saberglow/releases/download/v#{version}/SaberGlow.zip"
  name "SaberGlow"
  desc "Highlight the active vertical tab in Safari"
  homepage "https://github.com/TaylorFinklea/saberglow"

  conflicts_with cask: "saberkeys"
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  # The named dependency covers macOS 27, including releases before 27.3.
  preflight_steps do
    run "/bin/sh", args: ["-c", <<~'SH']
      version=$(/usr/bin/sw_vers -productVersion) || exit 1
      major=${version%%.*}
      minor=0
      case "$version" in
        *.*) minor=${version#*.} ;;
      esac
      if [ "$major" -gt 27 ] || { [ "$major" -eq 27 ] && [ "${minor%%.*}" -ge 3 ]; }; then
        exit 0
      fi
      echo "Requires macOS 27.3 or newer." >&2
      exit 1
    SH
  end

  app "SaberGlow.app"

  uninstall quit: "io.taylorfinklea.SaberGlow"

  zap trash: "~/Library/Preferences/io.taylorfinklea.SaberGlow.plist"

  caveats <<~EOS
    Requires Apple Silicon and macOS 27.3 or newer.
    Enable Accessibility for SaberGlow in System Settings.
    Before uninstalling, turn off Launch at login and remove the Accessibility grant.
  EOS
end
