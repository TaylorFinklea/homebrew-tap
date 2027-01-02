cask "history-access" do
  version "0.1"
  sha256 "5f8a8b07e7609414f720f520a5671df1e961ab4560697e828357ff5ff18e74d7"

  url "https://github.com/TaylorFinklea/history-access/releases/download/v#{version}/HistoryAccess.zip"
  name "History Access"
  desc "Archive ChatGPT Computer History summaries locally"
  homepage "https://github.com/TaylorFinklea/history-access"

  depends_on macos: :sonoma

  app "History Access.app"
end
