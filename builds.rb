require 'nokogiri'
require 'open-uri'
require 'JSON'

doc = Nokogiri::HTML5(URI.open('https://runtime.fivem.net/artifacts/fivem/build_server_windows/master/'))

def get_build(link)
  label = link.content.strip.split(' ')
  url = link.css('@href').first.value.split('/')
  build = {
    'name' => label[0],
    'full' => url[1],
    'date' => label[1],
    'download' => "https://runtime.fivem.net/artifacts/fivem/build_server_windows/master/#{url[1..].join('/')}",
    'target' => 0,
  }
  build
end

recommended = doc.css('a.button.is-link.is-primary / @href').first.content.split('/')[1]
optional = doc.css('a.button.is-link.is-danger.is-outlined / @href').first.content.split('/')[1]

meta = []
builds = []

doc.css('a.panel-block').each do |link|
  build = get_build(link)

  # Make the recommended build the first item
  if build['full'] == recommended
    build['name'] = build['name'] + ' (recommended)'
    meta.unshift build
  end

  meta << build unless !build['full']
end

meta.each do |m|
  builds.push "#{m['full']}"
end

File.write('./meta.json', JSON.generate(meta))
File.write('./builds.json', JSON.generate(builds))
