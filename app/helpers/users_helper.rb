module UsersHelper
  def formatted_name(user_name)
    first_name = user_name.split.first.capitalize
    last_initial = user_name.split[1]&.first&.upcase
    "#{first_name} #{last_initial}."
  end
end
