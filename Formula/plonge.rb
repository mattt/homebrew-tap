class Plonge < Formula
  desc "Find and delete the caches that developer tools leave on disk"
  homepage "https://github.com/mattt/plonge"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mattt/plonge/releases/download/v0.6.2/plonge_0.6.2_darwin_arm64.tar.gz"
      sha256 "7aec7464feff00f369bcc7f953148982d500064e957b81bcfebec3c11b35abb3"
    end
    on_intel do
      url "https://github.com/mattt/plonge/releases/download/v0.6.2/plonge_0.6.2_darwin_amd64.tar.gz"
      sha256 "cc8a186e80c196b32942736a76bdc7db16704280a8d389a113bf6e6043b620c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mattt/plonge/releases/download/v0.6.2/plonge_0.6.2_linux_arm64.tar.gz"
      sha256 "437a191193aead8f97cf186ff4bab79dbf959a1faa17cf0028d5f52fc17ada67"
    end
    on_intel do
      url "https://github.com/mattt/plonge/releases/download/v0.6.2/plonge_0.6.2_linux_amd64.tar.gz"
      sha256 "b75565d6f290b6ffa1fdc3668e243f575b8aec02ebac4ad128d36e3f00abbf35"
    end
  end

  def install
    bin.install "plonge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plonge --version")
  end
end
