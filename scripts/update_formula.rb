# frozen_string_literal: true

require "digest"
require "erb"
require "open-uri"

formula = ENV.fetch("FORMULA")
version = ENV.fetch("VERSION")
project_id = ENV.fetch("PROJECT_ID")
package = ENV.fetch("PACKAGE")
assets = ENV.fetch("ASSETS").split(",").map(&:strip).reject(&:empty?)

base = "https://gitlab.com/api/v4/projects/#{project_id}/packages/generic/#{package}/#{version}"
sha = {}

assets.each do |asset|
  url = "#{base}/#{asset}"
  path = "/tmp/#{asset}"
  URI.open(url) { |io| File.binwrite(path, io.read) }
  sha[asset] = Digest::SHA256.file(path).hexdigest
  puts "#{asset} #{sha[asset]}"
end

template = File.read("templates/#{formula}.rb.erb")
File.write("Formula/#{formula}.rb", ERB.new(template).result(binding))
puts "wrote Formula/#{formula}.rb (version #{version})"
