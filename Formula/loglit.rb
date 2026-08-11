class Loglit < Formula
  desc "Syntax highlighting for log streams and files"
  homepage "https://github.com/madmaxieee/loglit"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/madmaxieee/loglit/releases/download/v#{version}/loglit_#{version}_darwin_arm64.tar.gz"
      sha256 "c3736ca6fc7937dcd69bacf9ccff5ccb545175e3f231c20666104e89f3c425ba"
    else
      url "https://github.com/madmaxieee/loglit/releases/download/v#{version}/loglit_#{version}_darwin_amd64.tar.gz"
      sha256 "33b95067f1438344295136e9be724ee037b0aea993d7f8e869915381b7b2eb63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/madmaxieee/loglit/releases/download/v#{version}/loglit_#{version}_linux_arm64.tar.gz"
      sha256 "b44ffa12e84d56b99499c898c91f5d079b62f35995592ec0ab8753ea5896edf6"
    else
      url "https://github.com/madmaxieee/loglit/releases/download/v#{version}/loglit_#{version}_linux_amd64.tar.gz"
      sha256 "1e71b8c4522bae3c27018b99879a7f79cb6544f836904640f2e24e822a3bfbc2"
    end
  end

  def install
    bin.install "loglit"
  end

  test do
    assert_match "loglit version #{version}", shell_output("#{bin}/loglit --version")
  end
end
