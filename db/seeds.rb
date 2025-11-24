categories = [
  "İş",
  "Kişisel",
  "Alışveriş",
  "Sağlık"
]

categories.each do |name|
  Category.find_or_create_by(name: name)
end

puts "Kategoriler başarıyla oluşturuldu."
