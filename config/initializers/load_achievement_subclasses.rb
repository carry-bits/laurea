
# Esse bloco garante que todos os arquivos subclasses de Achievements sejam carregados em ambiente de desenvolvimento.
# Isso é necessário porque estamos usando STI e o Rails só registra as subclasses de Achievement se os arquivos forem carregados.
# Sem isso, chamadas como 'Achievements.subclasses' (em achievements_controller.rb) retornariam vazias, o que afeta, por exemplo,
# o select de tipos de conquistas no formulário do admin (http://localhost:3000/admin/achievements/new0).
if Rails.env.development?
  Rails.application.config.to_prepare do
    Dir[Rails.root.join("app/models/**/*_achievement.rb")].each do |file|
      require_dependency file
    end
  end
end
