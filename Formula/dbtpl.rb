$pkg     = "github.com/xo/dbtpl"

class Dbtpl < Formula
  desc "the templated code generator for databases, the successor of xo"
  homepage "https://dbtpl.xoxo.sh"
  head "https://#{$pkg}.git", branch: "main"
  url "https://github.com/xo/dbtpl/archive/v1.4.1.tar.gz"
  sha256 "02fcf184043807bdf82584458282cbf63b255e3ae3350a4b72786c8b69ab57a2"

  depends_on "go" => :build

  def install
    # the DuckDB driver needs cgo. arrow_json_stdlib keeps
    # github.com/goccy/go-json out of the binary, as the release build of
    # dbtpl does
    ENV["CGO_ENABLED"] = "1"
    system "go", "build",
      "-trimpath",
      "-tags",    "arrow_json_stdlib",
      "-ldflags", "-s -w -X main.name=dbtpl -X main.version=#{version}",
      "-o",       bin/"dbtpl",
      "."
  end

  test do
    assert_match "dbtpl #{version}", shell_output("#{bin}/dbtpl --version")
    # dbtpl makes the SQLite file, and reads it with the pure Go driver
    mkdir "out"
    system bin/"dbtpl", "schema", "sqlite:#{testpath}/test.db", "-o", "out", "-t", "json"
    assert_match "\"type\": \"sqlite3\"", (testpath/"out/dbtpl.dbtpl.json").read
  end
end
