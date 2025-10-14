module Remise
  module ApplicationHelper
    def leading_emoji(label)
      label[/^\p{Emoji}/u]
    end

    def strip_leading_emoji(label)
      label.sub(/^\p{Emoji}/u, "")
    end

    # Given a config like
    # `url: { value: "https://...", formatted: "short.form/path" }`
    # This method gets the formatted-value:
    # prefer_formatted(config[:url]) #=> "short.form/path"
    # Also works for `url: "one value"`.
    def prefer_formatted(h)
      return h[:formatted] if h.is_a?(Hash) && h.has_key?(:formatted)
      return h[:value] if h.is_a?(Hash)
      h
    end

    # Given a config like
    # `url: { value: "https://...", formatted: "short.form/path" }`
    # This method gets the value:
    # prefer_value(config[:url]) #=> "https://..."
    # Also works for `url: "one value"`.
    def prefer_value(h)
      return h[:value] if h.is_a?(Hash) && h.has_key?(:value)
      h
    end
  end
end
