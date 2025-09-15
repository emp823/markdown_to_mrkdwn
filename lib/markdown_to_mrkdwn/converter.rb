# frozen_string_literal: true

module MarkdownToMrkdwn
  class Converter
    SENTINEL = "§"
    # Options:
    # - heading: :bold (default) or :plain
    # - keep_hr: true to keep --- as is (default false -> replace with an em dash line)
    def initialize(heading: :bold, keep_hr: false)
      @heading_style = heading
      @keep_hr = keep_hr
    end

    def convert(markdown)
      return "" if markdown.nil? || markdown.empty?

      text = markdown.dup

      # 1) Extract fenced code blocks and inline code to protect from further processing
      blocks = {}
      text = extract_fenced_code_blocks(text, blocks)
      text = extract_inline_code(text, blocks)

      # 2) Images: ![alt](url) -> <url|alt>
      text.gsub!(/!\[(.*?)\]\((\S+?)(?:\s+".*?")?\)/) do
        alt = Regexp.last_match(1)
        url = Regexp.last_match(2)
        "<#{url}|#{alt}>"
      end

      # 3) Links: [text](url) -> <url|text>
      text.gsub!(/\[(.*?)\]\((\S+?)(?:\s+".*?")?\)/) do
        label = Regexp.last_match(1)
        url = Regexp.last_match(2)
        "<#{url}|#{label}>"
      end

      # 4) Strikethrough: ~~text~~ -> ~text~
      text.gsub!(/~~(.*?)~~/, '~\1~')

      # 5) Italic: *text* or _text_ -> _text_
      # Run italics BEFORE bold so that bold remains asterisks in Slack.
      # Only match single markers, not double.
      text.gsub!(/(?<!\*)\*(?!\*)(.+?)(?<!\*)\*(?!\*)/, '_\1_')
      text.gsub!(/(?<!_)_(?!_)(.+?)(?<!_)_(?!_)/, '_\1_')

      # 6) Bold: **text** or __text__ -> *text*
      text.gsub!(/\*\*(.+?)\*\*/, '*\1*')
      text.gsub!(/__(.+?)__/, '*\1*')

      # 7) Headings: # H -> *H*
      text = convert_headings(text)

      # 8) Horizontal rules
      text.gsub!(/^\s*([-*_])\s*\1\s*\1\s*$/, @keep_hr ? '\0' : "—\n")

      # 9) Restore protected code segments
      restore_placeholders(text, blocks)
    end

    private

    def extract_fenced_code_blocks(text, store)
      idx = 0
      text.gsub(/```([a-zA-Z0-9_+-]*)\n([\s\S]*?)\n```/) do
        Regexp.last_match(1)
        body = Regexp.last_match(2)
        key = "#{SENTINEL}MRKDWNBLOCK_#{idx += 1}#{SENTINEL}"
        # Slack ignores the language hint; keep pure triple backticks
        store[key] = "```\n#{body}\n```"
        key
      end
    end

    def extract_inline_code(text, store)
      idx = store.size
      text.gsub(/`([^`\n]+)`/) do
        body = Regexp.last_match(1)
        key = "#{SENTINEL}MRKDWNBLOCK_#{idx += 1}#{SENTINEL}"
        store[key] = "`#{body}`"
        key
      end
    end

    def restore_placeholders(text, store)
      return text if store.empty?

      loop do
        before = text.dup
        store.each { |k, v| text = text.gsub(k, v) }
        break if text == before
      end
      text
    end

    def convert_headings(text)
      text.lines.map do |line|
        if (m = line.match(/^(\s{0,3})(#{Regexp.escape("#")}{1,6})\s+(.*)$/))
          indent = m[1]
          content = m[3].strip
          case @heading_style
          when :bold
            "#{indent}*#{content}*\n"
          else
            "#{indent}#{content}\n"
          end
        else
          line
        end
      end.join
    end
  end
end
