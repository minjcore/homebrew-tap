class CountLoc < Formula
  desc "Source statistics: lines of code, comments, tests and long functions"
  homepage "https://github.com/minjcore/count_loc"
  url "https://github.com/minjcore/count_loc/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3ec6ca66e5dd02b6412ca9a7545cc427f75d7428801a3c0888d7244ef20e2860"
  license "MIT"
  head "https://github.com/minjcore/count_loc.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/count_loc -version")

    (testpath/"hello.go").write <<~GO
      package main

      // a comment
      func main() {}
    GO
    output = shell_output("#{bin}/count_loc -coverage=false #{testpath}")
    assert_match "Go", output
  end
end
