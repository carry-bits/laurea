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

  test "should get privacy_policy with correct meta tags" do
    skip "waiting github CI configuration"
    get privacy_policy_url

    assert_response :success
    assert_select "title", "Laurea.io | Política de Privacidade"
    assert_select 'meta[name=description][content="Leia nossa política de privacidade para saber mais sobre como tratamos seus dados."]'
    keywords_meta_tag = css_select("meta[name=keywords]").first["content"]
    expected_keywords = "política de privacidade, laurea, privacidade, dados, aplicativo"

    assert_equal expected_keywords, keywords_meta_tag
  end

  test "should get terms_of_use with correct meta tags" do
    skip "waiting github CI configuration"
    get terms_of_use_url

    assert_response :success
    assert_select "title", "Laurea.io | Termos de Uso"
    assert_select 'meta[name=description][content="Leia os termos de uso do nosso aplicativo e site."]'
    keywords_meta_tag = css_select("meta[name=keywords]").first["content"]
    expected_keywords = "termos de uso, laurea, aplicativo, regras, regulamento"

    assert_equal expected_keywords, keywords_meta_tag
  end
end
