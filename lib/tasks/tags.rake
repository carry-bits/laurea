namespace :tags do
  desc "Populate tag_key e tag_value columns in tags"
  task populate: :environment do
    Tag.find_each do |tag|
      tag.update(key: tag.tag_key.key, value: tag.tag_value.value)
    end
  end
end
