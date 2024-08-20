require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get home with correct meta tags" do
    skip "waiting github CI configuration"
    get root_url
    
    assert_response :success
    assert_select "title", "Laurea.io"
    assert_select 'meta[name=description][content="Transforme seus estudos em um jogo e esteja pronto para o vestibular."]'
    keywords_meta_tag = css_select("meta[name=keywords]").first["content"]
    expected_keywords = "laurea, vestibular, enem, aplicativo educacional, preparação vestibular, simulados enem, dicas de estudo, cursos online, ensino superior, educação online"

    assert_equal expected_keywords, keywords_meta_tag
  end
end
