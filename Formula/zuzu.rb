class Zuzu < Formula
  desc "draw Mermaid, Graphviz DOT, Vega and Vega-Lite as SVG, PNG or PDF"
  homepage "https://github.com/xo/zuzu"
  head "https://github.com/xo/zuzu.git", branch: "main"
  # The workflow homebrew.yml of xo/zuzu rewrites the lines url and sha256
  # for each release. v0.14.0 is the first release that holds the command.
  url "https://github.com/xo/zuzu/archive/v0.14.2.tar.gz"
  sha256 "3339ac9a1827d8126c21968e569e5ff04c504fd53579efdcb1675be6d2bab05f"
  license all_of: ["MIT", "EPL-2.0"]

  depends_on "go" => :build

  def install
    # the command is the module cmd/zuzu. Its go.mod replaces zuzu and the
    # module of ELK with the folders of the archive, as a release build does.
    # A release build has no cgo, so that the binary is static
    ENV["CGO_ENABLED"] = "0"
    cd "cmd/zuzu" do
      system "go", "build",
        "-trimpath",
        "-ldflags", "-s -w -X main.name=zuzu -X main.version=#{version}",
        "-o",       bin/"zuzu",
        "."
    end
  end

  test do
    assert_equal "zuzu #{version}\n", shell_output("#{bin}/zuzu --version")
    (testpath/"bar.vl.json").write <<~EOS
      {"$schema": "https://vega.github.io/schema/vega-lite/v6.json",
       "data": {"values": [{"a": "A", "b": 3}, {"a": "B", "b": 5}]},
       "mark": "bar",
       "encoding": {"x": {"field": "a", "type": "nominal"},
                    "y": {"field": "b", "type": "quantitative"}}}
    EOS
    assert_match "<svg ", shell_output("#{bin}/zuzu #{testpath}/bar.vl.json")
    system bin/"zuzu", "-o", testpath/"bar.png", testpath/"bar.vl.json"
    assert_path_exists testpath/"bar.png"
  end
end
