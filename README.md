# markdown_to_mrkdwn

[![CI](https://github.com/emp823/markdown_to_mrkdwn/actions/workflows/ci.yml/badge.svg)](https://github.com/emp823/markdown_to_mrkdwn/actions/workflows/ci.yml)
[![codecov](https://codecov.io/gh/emp823/markdown_to_mrkdwn/branch/main/graph/badge.svg)](https://codecov.io/gh/emp823/markdown_to_mrkdwn)
[![Ruby](https://img.shields.io/badge/ruby-%3E%3D%203.1-ruby.svg)](https://www.ruby-lang.org/)

Convert Markdown to Slack mrkdwn (lightweight, no dependencies).

## Installation

Install the gem:

```bash
gem install markdown_to_mrkdwn
```

Or add to your Gemfile:

```ruby
gem "markdown_to_mrkdwn"
```

For development, clone and setup:

```bash
git clone https://github.com/emp823/markdown_to_mrkdwn.git
cd markdown_to_mrkdwn
bin/setup
```

## Usage

### Ruby API

````ruby
require "markdown_to_mrkdwn"

mrkdwn = MarkdownToMrkdwn.convert(<<~MARKDOWN)
  # Heading

  **Bold** and *italic* and ~~strike~~ and `code`.

  ```ruby
  puts "hello"
````

![Alt](https://example.com/img.png)
MARKDOWN

puts mrkdwn

````

### Command Line

```bash
# Convert from stdin
echo "# Title\n**bold** and _italic_." | markdown_to_mrkdwn

# Convert a file
markdown_to_mrkdwn README.md

# Use options
markdown_to_mrkdwn --plain-headings README.md
````

## What’s converted

- Headings `#`..`######` → bold line (or plain with `--plain-headings`).
- Bold `**text**` or `__text__` → `*text*`.
- Italic `*text*` or `_text_` → `_text_`.
- Strikethrough `~~text~~` → `~text~`.
- Inline code `` `code` `` → `` `code` `` (unchanged).
- Fenced code blocks `lang ... ` → `...` (language hint removed).
- Links `[label](url)` → `<url|label>`.
- Images `![alt](url)` → `<url|alt>`.
- Horizontal rules → em dash line (or keep with `--keep-hr`).

Notes:

- Lists, blockquotes, and paragraphs are mostly compatible with Slack already and are left as-is.
- Code (inline and blocks) is protected from other conversions.
- This is a pragmatic converter; edge cases of Markdown are not fully supported.

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/my-new-feature`)
3. Make your changes and add tests
4. Run the test suite (`bundle exec rake test`)
5. Ensure code style passes (`bundle exec rubocop`)
6. Commit your changes (`git commit -am 'Add some feature'`)
7. Push to the branch (`git push origin feature/my-new-feature`)
8. Create a Pull Request

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

## License

MIT - See [LICENSE](LICENSE) file for details.
