# Generated from the Sleepy release checksums (checksums.txt).
cask "sleepy" do
  version "0.8.9"

  on_macos do
    on_intel do
      sha256 "965334cb1d736fb259435706161a325a50b40b29b296373819feac3860d54dd0"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_x86_64.tar.gz"
    end
    on_arm do
      sha256 "23705580ebb2ee376984c89c6a8d6ea5ca3e22639688b7faa6234de86ed4026d"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "dbe00f2853ad9e710ac5feaae6d998f7089af79673b57cfdc0181442a8a5ee52"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Linux_x86_64.tar.gz"
    end
    on_arm do
      sha256 "70131c0f290ebdf71e320b728bd7029c9e6ee4b0b9e0afec5de956ffffe610c9"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Linux_arm64.tar.gz"
    end
  end

  name "sleepy"
  desc "Client tooling for the sleepy.run evolutionary code optimization service"
  homepage "https://github.com/fugue-labs/sleepy-releases"
  livecheck do
    skip "Updated only after a verified protected release."
  end
  binary "sleepy"
  postflight do
    if system_command("/usr/bin/xattr", args: ["-h"]).exit_status == 0
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/sleepy"]
    end
  end
end
