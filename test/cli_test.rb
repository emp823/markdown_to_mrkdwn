# frozen_string_literal: true

require "test_helper"

class CLITest < Minitest::Test
  BIN = File.expand_path("../bin/markdown_to_mrkdwn", __dir__)

  def run_cli(args = [], stdin: nil)
    cmd = [RbConfig.ruby, "-I", File.expand_path("../lib", __dir__), BIN, *args].join(" ")
    stdout, stderr, status = Open3.capture3(cmd, stdin_data: stdin)
    [stdout, stderr, status]
  end

  def test_cli_reads_stdin
    out, err, status = run_cli([], stdin: "# Title\n")

    assert_predicate status, :success?, err
    assert_equal "*Title*\n", out
  end

  def test_cli_reads_file_and_plain_headings
    file = File.expand_path("examples.md", __dir__)
    out, err, status = run_cli(["--plain-headings", file])

    assert_predicate status, :success?, err
    assert_includes out, "Heading 1\n"
  end
end
