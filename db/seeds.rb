require 'net/http'
require 'json'

def fetch_all(url)
  results = []
  next_url = url
  while next_url
    puts "Fetching #{next_url}..."
    uri = URI(next_url)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    http.verify_mode = OpenSSL::SSL::VERIFY_NONE
    request = Net::HTTP::Get.new(uri)
    response = http.request(request)
    data = JSON.parse(response.body)
    results.concat(data['results'])
    next_url = data['next']
  end
  results
end

puts "Fetching Planets..."
planets_data = fetch_all('https://swapi.dev/api/planets/')

puts "Creating Planets..."
planets_data.each do |planet_data|
  Planet.find_or_create_by(url: planet_data['url']) do |p|
    p.name = planet_data['name']
    p.climate = planet_data['climate']
    p.gravity = planet_data['gravity']
  end
end

puts "Fetching People..."
people_data = fetch_all('https://swapi.dev/api/people/')

puts "Creating People..."
people_data.each do |person_data|
  # Find the planet by URL
  planet = Planet.find_by(url: person_data['homeworld'])
  
  if planet
    Person.find_or_create_by(url: person_data['url']) do |p|
      p.name = person_data['name']
      p.birth_year = person_data['birth_year']
      p.eye_color = person_data['eye_color']
      p.gender = person_data['gender']
      p.hair_color = person_data['hair_color']
      p.height = person_data['height']
      p.mass = person_data['mass']
      p.skin_color = person_data['skin_color']
      # species is an array of URLs in SWAPI
      p.species = person_data['species'].join(", ") 
      p.planet = planet
    end
  else
    puts "Warning: Planet not found for #{person_data['name']} (homeworld: #{person_data['homeworld']})"
  end
end

puts "Done!"