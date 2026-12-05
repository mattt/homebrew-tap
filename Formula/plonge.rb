class Plonge < Formula
  desc "Find and delete the caches that developer tools leave on disk"
  homepage "https://github.com/mattt/plonge"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattt/plonge/releases/download/v0.6.1/plonge_0.6.1_darwin_arm64.tar.gz"
      sha256 "d0c7e99c9d3d456c42c13950de72bbd58948564bb696a0194c4b15af3c064f1d"
    end
    on_intel do
      url "https://github.com/mattt/plonge/releases/download/v0.6.1/plonge_0.6.1_darwin_amd64.tar.gz"
      sha256 "b3c4b910127c57e2aafbe57a630bc3101c44a41e858d8ff86f87d3a5794610e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattt/plonge/releases/download/v0.6.1/plonge_0.6.1_linux_arm64.tar.gz"
      sha256 "31ab754d72ddef3e83c4e8b9d05fa72033ed4871badef72d13d0546876f5b575"
    end
    on_intel do
      url "https://github.com/mattt/plonge/releases/download/v0.6.1/plonge_0.6.1_linux_amd64.tar.gz"
      sha256 "eedf0b3973bc4af95abdaced99c9472994621d13a41cf5d01a9630064907b9ed"
    end
  end

  def install
    bin.install "plonge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plonge --version")
  end
end
