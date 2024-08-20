class PagesController < ApplicationController
  before_action :set_meta_tags_for_home, only: :home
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
end
