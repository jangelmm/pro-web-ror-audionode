# db/seeds.rb

puts "Limpiando base de datos..."
Artist.destroy_all
Genre.destroy_all

# Helper para cargar archivos locales
def file_from(path, filename)
  {
    io: File.open(Rails.root.join("db", "seeds", "files", path)),
    filename: filename
  }
end

puts "Creando géneros..."

genres_data = [
  {
    name: "Rock",
    description: "Género caracterizado por guitarras eléctricas y energía intensa",
    image: "rock.jpg"
  },
  {
    name: "Electrónica",
    description: "Música producida con sintetizadores y software",
    image: "electronica.jpg"
  },
  {
    name: "Pop",
    description: "Música popular, pegajosa y comercial",
    image: "pop.jpg"
  }
]

genres = genres_data.map do |g|
  genre = Genre.create!(
    name: g[:name],
    description: g[:description]
  )

  image_path = Rails.root.join("db", "seeds", "files", g[:image])
  if File.exist?(image_path)
    genre.image.attach(
      io: File.open(image_path),
      filename: g[:image]
    )
  end

  genre
end

puts "Creando artistas..."

artists_data = [
  {
    name: "Linkin Park",
    genre: "Rock",
    link: "https://www.youtube.com/watch?v=eVTXPUF4Oz4",
    description: "<div>Una banda icónica del nu-metal y rock alternativo</div>",
    image: "linkinpark.jpg",
    audio: "sample.mp3"
  },
  {
    name: "Daft Punk",
    genre: "Electrónica",
    link: "https://www.youtube.com/watch?v=5NV6Rdv1a3I",
    description: "<div>Dúo francés pionero de la música electrónica</div>",
    image: "daftpunk.jpg",
    audio: "sample.mp3"
  },
  {
    name: "Taylor Swift",
    genre: "Pop",
    link: "https://www.youtube.com/watch?v=nfWlot6h_JM",
    description: "<div>Una de las artistas más influyentes del pop moderno</div>",
    image: "taylorswift.jpg",
    audio: "sample.mp3"
  }
]

artists_data.each do |a|
  genre = Genre.find_by(name: a[:genre])

  artist = genre.artists.create!(
    name: a[:name],
    link: a[:link]
  )

  # ActionText (texto enriquecido)
  artist.description = a[:description]

  # Imagen
  image_path = Rails.root.join("db", "seeds", "files", a[:image])
  if File.exist?(image_path)
    artist.image.attach(
      io: File.open(image_path),
      filename: a[:image]
    )
  end

  # Audio
  audio_path = Rails.root.join("db", "seeds", "files", a[:audio])
  if File.exist?(audio_path)
    artist.audio.attach(
      io: File.open(audio_path),
      filename: a[:audio]
    )
  end

  artist.save!
end

puts "Seeds completados correctamente"
