module Remise
  class Engine < ::Rails::Engine
    isolate_namespace Remise

    config.before_initialize do
      Nero.configure do |nero|
        nero.add_tag("uri.fmt/strip-protocol") do |tag|
          {
            value: tag.args.join,
            formatted: tag.args.join[/https?:\/\/(.+)/, 1]
          }
        end

        nero.add_tag("uri.fmt/path-only") do |tag|
          {
            value: tag.args.join,
            formatted: URI(tag.args.join).path
          }
        end
      end
    end
  end
end
