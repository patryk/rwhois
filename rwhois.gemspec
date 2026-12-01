Gem::Specification.new do |s|
	s.name = "rwhois"
	s.version = "1.4.1"

	s.required_rubygems_version = Gem::Requirement.new(">= 0") if s.respond_to? :required_rubygems_version=
	s.authors = ['Terin Stock', 'Patryk Szczygłowski']
	s.date = '2026-12-01'
	s.description = 'rwhois is a wrapper around `whois` to output responses in a JSON format'
	s.email = ['terin@cloudflare.com']
	s.executables = ['rwhois']
	s.files = ['rwhois.gemspec', 'bin/rwhois']
	s.homepage = 'https://www.cloudflare.com/'
	s.required_ruby_version = Gem::Requirement.new(">= 3.2")
	s.summary = 'A JSON wrapper for `whois`'
	s.add_runtime_dependency('multi_json', '~> 1')
	s.add_runtime_dependency('whois', '>= 5', '< 7')
	s.add_runtime_dependency('whois-parser', '~> 2')
	# whois-parser requires ostruct but does not declare it, and ostruct
	# is no longer a default gem as of Ruby 4.0.
	s.add_runtime_dependency('ostruct', '>= 0')
	s.add_runtime_dependency('activesupport', '>= 8.1.4.1')
end
