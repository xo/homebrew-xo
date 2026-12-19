class Transit < Formula
  desc "highlight the syntax of a text, with tree-sitter grammars in pure Go"
  homepage "https://github.com/xo/transit"
  head "https://github.com/xo/transit.git", branch: "main"
  # The workflow homebrew.yml of xo/transit rewrites the lines url and sha256
  # for each release.
  url "https://github.com/xo/transit/archive/v0.13.1.tar.gz"
  sha256 "131c7d7ca9032b269260585d86ef5dcb7c670ecf4806813b25193f407d695448"
  license all_of: ["MIT", "BSD-2-Clause", "Unicode-DFS-2016"]

  depends_on "go" => :build

  def install
    # the command is the module cmd/transit. Its go.mod replaces transit and
    # each grammar module with the folders of the archive, as a release build
    # does. A release build has no cgo, so that the binary is static
    ENV["CGO_ENABLED"] = "0"
    cd "cmd/transit" do
      system "go", "build",
        "-trimpath",
        "-ldflags", "-s -w -X main.name=transit -X main.version=#{version}",
        "-o",       bin/"transit",
        "."
    end
  end

  test do
    assert_equal "transit #{version}\n", shell_output("#{bin}/transit --version")
    (testpath/"main.go").write "package main\n"
    assert_match "<span ", shell_output("#{bin}/transit -f html #{testpath}/main.go")
    assert_match "<svg ", pipe_output("#{bin}/transit -l postgres -f svg", "select 1;\n")
  end
end
