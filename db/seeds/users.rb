ADMIN = User.create!(email: "mariana.trancoso@carrybits.com", full_name: "Mariana Negrão Trancoso", password: "12345678")
ADMIN.confirm

USER = User.create!(email: "bianca.ramos777@gmail.com", full_name: "Bianca Ramos", password: "12345678")
USER.confirm

p "Created #{User.count} users"
