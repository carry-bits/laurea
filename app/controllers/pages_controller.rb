class PagesController < ApplicationController
  before_action :set_meta_tags_for_home, only: :home
  before_action :set_meta_tags_for_privacy_policy, only: :privacy_policy
  before_action :set_meta_tags_for_terms_of_use, only: :terms_of_use
  
  def home
    render "home"
  end

  def privacy_policy
  end

  def terms_of_use
  end

  private

  def set_meta_tags_for_home
    set_meta_tags title: "",
    description: "Transforme seus estudos em um jogo e esteja pronto para o vestibular.",
    keywords: "laurea, vestibular, enem, aplicativo educacional, preparação vestibular,
              simulados enem, dicas de estudo, cursos online, ensino superior, educação online"
  end

  def set_meta_tags_for_privacy_policy
    set_meta_tags title: "Política de Privacidade",
                  description: "Leia nossa política de privacidade para saber mais sobre como tratamos seus dados.",
                  keywords: "política de Privacidade, laurea, privacidade, dados, aplicativo"
  end

  def set_meta_tags_for_terms_of_use
    set_meta_tags title: "Termos de Uso",
                  description: "Leia os termos de uso do nosso aplicativo e site.",
                  keywords: "termos de uso, laurea, aplicativo, regras, regulamento"
  end
end
