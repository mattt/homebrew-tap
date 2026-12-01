class Plonge < Formula
  desc "Find and delete the caches that developer tools leave on disk"
  homepage "https://github.com/mattt/plonge"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattt/plonge/releases/download/v0.6.0/plonge_0.6.0_darwin_arm64.tar.gz"
      sha256 "39f867ff3851c61c7c033e43029966dc1f5e3b5fd1b6db1b105e7f4b572da2a4"
    end
    on_intel do
      url "https://github.com/mattt/plonge/releases/download/v0.6.0/plonge_0.6.0_darwin_amd64.tar.gz"
      sha256 "dcd6c6753e7258c4c0530533679776b38254756281d6aa80b19e00d421892e1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattt/plonge/releases/download/v0.6.0/plonge_0.6.0_linux_arm64.tar.gz"
      sha256 "a709e39a32777ad6d91a82c86baf6aab0e7a48a35230b03c858c726f5838774a"
    end
    on_intel do
      url "https://github.com/mattt/plonge/releases/download/v0.6.0/plonge_0.6.0_linux_amd64.tar.gz"
      sha256 "82937dc1c4b2214d6457e3b9a8d99ee39e92fcf75efec1c7f5f77dce33e7bde3"
    end
  end

  def install
    bin.install "plonge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plonge --version")
  end
end
