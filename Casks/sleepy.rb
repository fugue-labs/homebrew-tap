# Generated from the Sleepy release checksums (checksums.txt).
cask "sleepy" do
  version "0.8.8"

  on_macos do
    on_intel do
      sha256 "764780e1917502475459f99b9aa1f9d809cf79d4b530715663acdec62a27ca5d"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_x86_64.tar.gz"
    end
    on_arm do
      sha256 "d95608e7a09d05fd31821c6b7a39f6e0363b7856c1258542544c5b59a6b4e5ee"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "0fb1a7c72e55f7ecf249b58250261fa5fb387e936492597c58092c3b58027bd7"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Linux_x86_64.tar.gz"
    end
    on_arm do
      sha256 "6bbf85f1146937d37158cba5d155396a568e4803baea3a02ba268f087eb741b9"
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
