cask "xmd" do
  version "0.3.0"
  sha256 "060dda5f2ac76ba842b76ac9c1813489993c679a4ba214686a864a2c8ed65678"

  url "https://github.com/feweir/xmd/releases/download/v#{version}/XMD_#{version}_macos_arm64.dmg"
  name "XMD"
  desc "Computational engineering: implicit modelling, CFD, structures (free for personal use)"
  homepage "https://github.com/feweir/xmd"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "XMD.app"
  binary "#{appdir}/XMD.app/Contents/MacOS/xmd-cli"

  zap trash: [
    "~/Library/Application Support/dev.getfactor.xmd",
    "~/Library/Caches/dev.getfactor.xmd",
    "~/Library/WebKit/dev.getfactor.xmd",
  ]
end
