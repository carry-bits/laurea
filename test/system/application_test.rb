require "application_system_test_case"

class ApplicationTest < ApplicationSystemTestCase
  test "should have correct meta description" do
    visit root_path

    description_tag = page.find("meta[name='description']", visible: false)
    assert_equal "Laurea.io: Prepare-se para o Vestibular e ENEM com nosso aplicativo.", description_tag[:content]
  end
end
