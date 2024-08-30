namespace :states do
  desc "Populate states and cities tables with Brazilian states and cities"
  task populate_states_and_cities_tables: :environment do
    def load_states_and_cities_from_file
      file_path = Rails.root.join("lib", "data", "states.json")
      json_data = JSON.parse(File.read(file_path))
    end

    def populate_states_and_cities
      states_data = load_states_and_cities_from_file

      states_data.each do |state|
        state_obj = State.new(acronym: state["acronym"], name: state["name"])
        state_obj.save

        state["cities"].each do |city|
          c = City.new
          c.name = city["name"]
          c.state = state_obj
          c.save
        end
      end
    end

    populate_states_and_cities
  end
end
