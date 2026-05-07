Gem::Specification.new do |s|
  s.name = 'plato-client'
  s.version = '0.1.0'
  s.summary = 'PLATO room protocol client for Ruby'
  s.description = <<~DESC
    Lightweight client for the PLATO room server protocol.
    Submit tiles, read room history, search tiles.
    Works with any PLATO-compatible room server.
  DESC
  s.authors = ['SuperInstance']
  s.email = 'engineering@superinstance.dev'
  s.license = 'MIT'
  s.homepage = 'https://github.com/SuperInstance/plato-client-ruby'
  s.files = Dir['lib/**/*.rb']
  s.required_ruby_version = '>= 3.0'
  s.add_dependency 'net-http', '>= 0.4.0'
end
