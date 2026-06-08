User.find_or_create_by(username: "admin") do |u|
  u.email = "admin@recipebook.local"
  u.password = "admin"
  u.password_confirmation = "admin"
  u.role = :admin
end

[
  "Сніданки", "Обіди", "Вечері", "Десерти", "Напої",
  "Салати", "Супи", "Закуски", "Випічка"
].each do |name|
  Category.find_or_create_by!(name: name)
end
