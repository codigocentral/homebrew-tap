cask "code-terminal" do
  arch arm: "arm64"

  version "0.1.2"
  sha256 "1eb096e022c728a632f32587c055c4e76fe82d938764998e01d22259be54b042"

  url "https://github.com/codigocentral/code-terminal/releases/download/v#{version}/CodeTerminal-#{version}-macos-arm64-notarized.dmg"
  name "Code Terminal"
  desc "Lightweight multi-tab terminal focused on developer and AI agent workflows"
  homepage "https://codeterminal.codigocentral.com.br/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Code Terminal.app"

  zap trash: [
    "~/Library/Application Support/Code Terminal",
    "~/Library/Preferences/br.com.codigocentral.codeterminal.plist",
  ]
end
