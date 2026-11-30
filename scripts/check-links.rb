require 'uri'
require 'json'
files = Dir.glob('**/*.md')
# Packaged guides link to the compiler revision used to build this archive.
if ARGV.first == '--archive'
	ref, compiler = ARGV[1, 2]
	files.each do |file|
		body = File.read(file).gsub(%r{(\]\()((?:\.\./)+)(meh(?:-tests|-bench)?)/([^\s)]*)}) do
			opening, parents, repo, member = Regexp.last_match.captures
			outside = File.expand_path(parents, File.dirname(file))
			next Regexp.last_match[0] unless outside == File.dirname(Dir.pwd)
			if repo == 'meh'
				local = File.join(compiler, member.split('#').first)
				abort "#{file}: expected compiler source #{member}" unless File.exist?(local)
			end
			"#{opening}https://github.com/meh-project/#{repo}/blob/#{repo == 'meh' ? ref : 'HEAD'}/#{member}"
		end
		File.write(file, body)
	end
end
def prose(text)
	text.gsub(/^```[^\n]*\n.*?^```[^\n]*$/m, '')
end
def anchors(path)
	seen = Hash.new(0)
	prose(File.read(path)).lines.map do |line|
		next unless line.match?(/^\#{1,6}\s/)
		s = line.sub(/^\#+\s*/, '').strip.downcase.gsub(/<[^>]*>/, '').gsub(/[^\p{L}\p{N}_\-\s]/, '').gsub(/\s/, '-')
		n = seen[s]; seen[s] += 1
		n == 0 ? s : "#{s}-#{n}"
	end
end
issues = []
files.each do |p|
	text = prose(File.read(p)).lines.reject { |line| line.start_with?("\t", "    ") }.join
	# Generic signatures look like Markdown links but name types and parameters.
	text = text.gsub(/`[^`]*`/, '').gsub(/\b\w+\[[^\]]+\]\([^)]*\)/, '')
	text.scan(/\[[^\]\n]*\]\(([^)\s]+)\)/).flatten.each do |link|
		next if link.match?(/\A(?:https?:|mailto:|app:|plugin:)/)
		file, fragment = URI::DEFAULT_PARSER.unescape(link).split('#', 2)
		target = file.empty? ? File.expand_path(p) : File.expand_path(file, File.dirname(p))
		if !File.exist?(target)
			issues << [p, link, 'missing file']
		elsif fragment && target.end_with?('.md') && !anchors(target).compact.include?(fragment)
			issues << [p, link, 'missing anchor']
		end
	end
end
puts JSON.pretty_generate({files: files.size, issues: issues})
exit(issues.empty? ? 0 : 1)
