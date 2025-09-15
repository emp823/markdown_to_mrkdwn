# frozen_string_literal: true

require_relative "markdown_to_mrkdwn/version"
require_relative "markdown_to_mrkdwn/converter"

module MarkdownToMrkdwn
  def self.convert(markdown, **options)
    Converter.new(**options).convert(markdown)
  end
end
