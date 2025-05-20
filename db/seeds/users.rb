@admin = User.create!(email: "bianca.ramos@carrybits.com", username: "bianca_carrybits", full_name: "Mariana Negrão Trancoso", password: "ValidPassword1!")
@admin.confirm

admin_customer = Stripe::Customer.create(email: @admin.email)
@admin.update!(stripe_customer_id: admin_customer.id)

@user = User.create!(email: "bianca.ramos777@gmail.com", username: "bianca.ramos", full_name: "Bianca Ramos", password: "ValidPassword1!")
@user.confirm

user_customer = Stripe::Customer.create(email: @user.email)
@user.update!(stripe_customer_id: user_customer.id)

p "Created #{User.count} users"
