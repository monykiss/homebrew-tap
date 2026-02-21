class M365kit < Formula
  desc "AI-native CLI for Microsoft 365 documents (.docx .xlsx .pptx)"
  homepage "https://github.com/monykiss/m365kit"
  license "MIT"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/monykiss/m365kit/releases/download/v0.1.0/m365kit_Darwin_arm64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_DARWIN_ARM64"
    else
      url "https://github.com/monykiss/m365kit/releases/download/v0.1.0/m365kit_Darwin_amd64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_DARWIN_AMD64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/monykiss/m365kit/releases/download/v0.1.0/m365kit_Linux_arm64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_ARM64"
    else
      url "https://github.com/monykiss/m365kit/releases/download/v0.1.0/m365kit_Linux_amd64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_AMD64"
    end
  end

  def install
    bin.install "kit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kit version")
  end
end
