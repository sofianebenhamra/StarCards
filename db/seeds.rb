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
planets_data = fetch_all('https://swapi.py4e.com/api/planets/')

puts "Creating Planets..."
planets_data.each do |planet_data|
  planet = Planet.find_or_initialize_by(url: planet_data['url'])
  planet.name = planet_data['name']
  planet.climate = planet_data['climate']
  planet.gravity = planet_data['gravity']
  planet.terrain = planet_data['terrain']
  planet.population = planet_data['population']
  planet.save!
end

puts "Fetching Species..."
species_data = fetch_all('https://swapi.py4e.com/api/species/')
species_map = species_data.each_with_object({}) do |specie, hash|
  hash[specie['url']] = specie['name']
end

puts "Fetching Films..."
films_data = fetch_all('https://swapi.py4e.com/api/films/')
films_map = films_data.each_with_object({}) do |film_data, hash|
  film = Film.find_or_initialize_by(url: film_data['url'])
  film.title = film_data['title']
  film.episode_id = film_data['episode_id']
  film.opening_crawl = film_data['opening_crawl']
  film.director = film_data['director']
  film.producer = film_data['producer']
  film.release_date = film_data['release_date']
  film.save!
  hash[film.url] = film
end

puts "Fetching People..."
people_data = fetch_all('https://swapi.py4e.com/api/people/')

puts "Creating People..."
people_data.each do |person_data|
  # Find the planet by URL
  planet = Planet.find_by(url: person_data['homeworld'])
  
  if planet
    person = Person.find_or_initialize_by(url: person_data['url'])
    person.name = person_data['name']
    person.birth_year = person_data['birth_year']
    person.eye_color = person_data['eye_color']
    person.gender = person_data['gender']
    person.hair_color = person_data['hair_color']
    person.height = person_data['height']
    person.mass = person_data['mass']
    person.skin_color = person_data['skin_color']
    
    # Resolve species names from URLs
    species_names = person_data['species'].map { |url| species_map[url] }.compact
    person.species = species_names.empty? ? 'Unknown' : species_names.join(", ")
    
    person.planet = planet
    
    # Associate films
    person.films = person_data['films'].map { |url| films_map[url] }.compact
    
    person.save!
  else
    puts "Warning: Planet not found for #{person_data['name']} (homeworld: #{person_data['homeworld']})"
  end
end

puts "Done!"