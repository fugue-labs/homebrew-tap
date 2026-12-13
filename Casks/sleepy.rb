# Generated from the Sleepy release checksums (checksums.txt).
cask "sleepy" do
  version "0.8.14"

  on_macos do
    on_intel do
      sha256 "4b481bba4e5fd67c564c4fa21b9a4fcd09462d1e72b97ecc690c3ec960dad7b2"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_x86_64.tar.gz"
    end
    on_arm do
      sha256 "c311d4eed0ad8bc552a995ea2a91917be81c6f275ed9f6014569e6898dd937af"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "f08ed41eafea0721790a99ea05f8ef92aacb31a8de5bc28ea53553259f43970f"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Linux_x86_64.tar.gz"
    end
    on_arm do
      sha256 "924f6f3890ac60789dae8e193725327bb2b3e556385a24a890d4aaa04fd55684"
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
