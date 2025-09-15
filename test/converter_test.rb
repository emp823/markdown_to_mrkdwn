# frozen_string_literal: true

require "test_helper"

class ConverterTest < Minitest::Test
  def convert(str, **options)
    MarkdownToMrkdwn.convert(str, **options)
  end

  def test_headings_bold_default
    md = "# Heading 1\n## Heading 2\n"
    out = convert(md)

    assert_includes out, "*Heading 1*\n"
    assert_includes out, "*Heading 2*\n"
  end

  def test_headings_plain_option
    md = "# Heading\n"
    out = convert(md, heading: :plain)

    assert_equal "Heading\n", out
  end

  def test_bold_and_italic
    md = "Some **bold** and *italic* and __also bold__ and _also italic_."
    out = convert(md)

    assert_equal "Some *bold* and _italic_ and *also bold* and _also italic_.", out
  end

  def test_strikethrough
    md = "This is ~~gone~~."
    out = convert(md)

    assert_equal "This is ~gone~.", out
  end

  def test_links_and_images
    md = "[OpenAI](https://openai.com) and ![Alt](https://ex.com/x.png)"
    out = convert(md)

    assert_equal "<https://openai.com|OpenAI> and <https://ex.com/x.png|Alt>", out
  end

  def test_inline_and_fenced_code_preserved
    md = <<~MD
      `inline *not italic*`

      ```ruby
      # **not bold** and *not italic*
      puts "hello"
      ```
    MD
    out = convert(md)

    assert_includes out, "`inline *not italic*`"
    assert_includes out, "```\n# **not bold** and *not italic*\nputs \"hello\"\n```"
  end

  def test_horizontal_rule_converts_to_em_dash
    md = "One\n\n---\n\nTwo\n"
    out = convert(md)

    assert_includes out, "\n—\n"
  end

  def test_horizontal_rule_removes_markdown_syntax
    md = "One\n\n---\n\nTwo\n"
    out = convert(md)

    refute_includes out, "---"
    refute_includes out, "***"
    refute_includes out, "___"
  end

  def test_horizontal_rule_kept_when_option_set
    md = "Before\n\n***\n\nAfter\n"
    out = convert(md, keep_hr: true)

    assert_equal md, out
  end
end
