cask "saberkeys" do
  version "1.0.0"
  sha256 "c50d3b8e5340d3d25f85dbb61c7071b190d37a20e13a5bf2469b0915d0846f59"

  url "https://github.com/TaylorFinklea/saberglow/releases/download/v#{version}/SaberKeys.zip"
  name "SaberKeys"
  desc "Highlight Safari tabs and optionally remap Shift-Command-P to Command-K"
  homepage "https://github.com/TaylorFinklea/saberglow"

  conflicts_with cask: "saberglow"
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

  app "SaberKeys.app"

  uninstall quit: "io.taylorfinklea.SaberKeys"

  zap trash: "~/Library/Preferences/io.taylorfinklea.SaberKeys.plist"

  caveats <<~EOS
    Requires Apple Silicon and macOS 27.3 or newer.
    Enable Accessibility for SaberKeys in System Settings.
    Before uninstalling, turn off Launch at login and remove the Accessibility grant.
  EOS
end
