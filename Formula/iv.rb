class Iv < Formula
  desc "a command-line image viewer using terminal graphics (Sixel, iTerm, Kitty)"
  homepage "https://github.com/xo/iv"
  head "https://github.com/xo/iv.git", branch: "main"
  url "https://github.com/xo/iv/archive/v0.24.5.tar.gz"
  sha256 "98a43dea9468e180c09088bc7b73bf4784352c782277d4a1f9981360f3c29677"

  depends_on "go" => :build

  def install
    # the same build as build.sh makes for a release archive. The blitz
    # decoder, which draws Markdown, HTML and web pages, needs cgo
    ENV["CGO_ENABLED"] = "1"
    system "go", "build",
      "-trimpath",
      "-ldflags", "-s -w -X main.name=iv -X main.version=#{version}",
      "-o",       bin/"iv",
      "."
  end

  test do
    assert_match "iv #{version}", shell_output("#{bin}/iv --version")
  end
end
