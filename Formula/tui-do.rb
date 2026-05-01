class TuiDo < Formula
  desc "Terminal to-do app with SQLite-backed local storage"
  homepage "https://github.com/Audacious-Pixel/tui-do"
  url "https://github.com/Audacious-Pixel/tui-do/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "b347210be698e87b1f97a98467f2da10c23be348b88c6657c3f6751e65d9bb46"
  license "MIT"
  head "https://github.com/Audacious-Pixel/tui-do.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/tui-do"
  end

  test do
    # tui-do is a TUI; without a real terminal it exits non-zero with a
    # "could not open a new TTY" message. Confirm the binary launches and
    # writes our error prefix.
    output = shell_output("#{bin}/tui-do 2>&1", 1)
    assert_match "tui-do", output
  end
end
