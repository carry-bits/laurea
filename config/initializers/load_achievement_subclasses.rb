Rails.application.config.to_prepare do
  Dir[Rails.root.join("app/models/**/*.rb")].each do |file|
    require_dependency file
  end
end
