class Iv < Formula
  desc "a command-line image viewer using terminal graphics (Sixel, iTerm, Kitty)"
  homepage "https://github.com/xo/iv"
  head "https://github.com/xo/iv.git", branch: "main"
  url "https://github.com/xo/iv/archive/v0.24.8.tar.gz"
  sha256 "34f16392a3617c314cff1a89362fa637b3a9ecd13d3b9038a8916acdb6b0b988"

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
