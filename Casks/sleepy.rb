# Generated from the Sleepy release checksums (checksums.txt).
cask "sleepy" do
  version "0.8.10"

  on_macos do
    on_intel do
      sha256 "1351e5a7cffe8fb201cb230549d790c7e1df26c5ac2bca4ff507cb3a9490bbfd"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_x86_64.tar.gz"
    end
    on_arm do
      sha256 "dd4d1183bec911fda78bb35681a0b6b0554dbc6d92f0669a9859009c06d3a1b0"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "af4e766696e9abac96bcbd187b26c697ae8d9af3cb28f5f11b6716aa9a5d72b4"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Linux_x86_64.tar.gz"
    end
    on_arm do
      sha256 "62a7c742eb5e7a7380c22310084d4ce338acfcde7d33c69d5e08cc9200b9a6e3"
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
