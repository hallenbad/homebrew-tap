class Staan < Formula
  desc "Search the web and fetch page content with Staan from the CLI or MCP"
  homepage "https://github.com/hallenbad/staan-cli"
  url "https://github.com/hallenbad/staan-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c76685e2eeb31382e3017dc8ba912eb14733428a004b1d32ada3a2328408d757"
  head "https://github.com/hallenbad/staan-cli.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/staan help")
    assert_match "staan fetch", shell_output("#{bin}/staan skill")
  end
end
