Gem::Specification.new do |s|
  s.name        = "gemfyi"
  s.version     = "0.1.0"
  s.summary     = "Ruby client for GemFYI API"
  s.description = "Ruby client for the GemFYI REST API at gemfyi.com. Zero external dependencies."
  s.authors     = ["FYIPedia"]
  s.email       = "dev@fyipedia.com"
  s.homepage    = "https://gemfyi.com"
  s.license     = "MIT"
  s.metadata    = {
    "source_code_uri" => "https://github.com/fyipedia/gemfyi-rb",
    "documentation_uri" => "https://gemfyi.com/api/v1/schema/",
    "homepage_uri" => "https://gemfyi.com",
  }
  s.files       = Dir["lib/**/*.rb"]
  s.require_paths = ["lib"]
  s.required_ruby_version = ">= 3.0"
end
