@admin = User.create!(email: "mariana.trancoso@carrybits.com", full_name: "Mariana Negrão Trancoso", password: "ValidPassword1!")
@admin.confirm

@user = User.create!(email: "bianca.ramos777@gmail.com", full_name: "Bianca Ramos", password: "ValidPassword1!")
@user.confirm

p "Created #{User.count} users"
