cask "xmd-cli" do
  version "0.3.0"
  sha256 "243000a3303e4ec793d468f69f949e060b80c66ca04c58d2f6b06363024c3b62"

  url "https://github.com/feweir/xmd/releases/download/v#{version}/xmd-cli_#{version}_macos_arm64.tar.gz"
  name "xmd-cli"
  desc "Headless XMD engine for batch runs, CI and the xmd Python package"
  homepage "https://github.com/feweir/xmd"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  conflicts_with cask: "xmd"

  binary "xmd-cli"
end
