# Generated from the Sleepy release checksums (checksums.txt).
cask "sleepy" do
  version "0.8.15"

  on_macos do
    on_intel do
      sha256 "0d58f5678aef1dd16d6e820b67be54ea4b5340b93ed33cf9ffb8d0bf897712cf"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_x86_64.tar.gz"
    end
    on_arm do
      sha256 "c6e3591917180272a00884b3b269e079834f0d518207ef4752efd7fe7a98cb27"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Darwin_arm64.tar.gz"
    end
  end

  on_linux do
    on_intel do
      sha256 "392e6bf235fbb295936ca13e79c15f4becf657cdf863e8ce616a85199ea670c5"
      url "https://github.com/fugue-labs/sleepy-releases/releases/download/v#{version}/sleepy_#{version}_Linux_x86_64.tar.gz"
    end
    on_arm do
      sha256 "576d14bebf523c24e04114113d09d5e856114573b0b74e6bb62aeee74fabfd1d"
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
