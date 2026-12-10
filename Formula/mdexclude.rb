class Mdexclude < Formula
  desc "Exclude folders from Spotlight indexing on macOS"
  homepage "https://github.com/mattt/mdexclude"
  url "https://github.com/mattt/mdexclude/releases/download/v0.1.0/mdexclude_0.1.0_darwin_arm64.tar.gz"
  sha256 "6318bdac1dd4dc9ce00ba47d8316555d7ec16bb079dc6fe82984564a194a4a57"
  license "MIT"

  depends_on :macos

  on_macos do
    depends_on macos: :ventura

    on_intel do
      url "https://github.com/mattt/mdexclude/releases/download/v0.1.0/mdexclude_0.1.0_darwin_amd64.tar.gz"
      sha256 "73668a3b06391cc60e159c2efb5316b9d597098365f193f98b4231e088e10d90"
    end
  end

  def install
    bin.install "mdexclude"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdexclude --version")
  end
end
