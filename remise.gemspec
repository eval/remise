require_relative "lib/remise/version"

Gem::Specification.new do |spec|
  spec.name        = "remise"
  spec.version     = Remise::VERSION
  spec.authors     = [ "Gert Goet" ]
  spec.email       = [ "gert@thinkcreate.dk" ]
  spec.homepage    = "https://github.com/eval/remise"
  spec.summary     = "A startpage for your Rails project"
  spec.description = "A remise (from French) is a railway roundhouse - the building where locomotives 
are stored, maintained, and prepared for their daily runs. Just like a remise 
is where train journeys begin, this gem is your starting point for navigating 
your Rails development environment."

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  # spec.metadata["allowed_push_host"] = "TODO: Set to 'http://mygemserver.com'"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "https://github.com/eval/remise/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 7.2.2.1"
end
