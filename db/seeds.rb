u = User.create!(name: "Shivathmika", email: "shivathmika@example.com", password: "password", password_confirmation: "password")
w = u.wishlists.create!(title: "Birthday 2025")
w.items.create!(name: "Noise-cancelling headphones", price: 199.99, link: "https://example.com/1")
w.items.create!(name: "Fountain pen", price: 59.00)
