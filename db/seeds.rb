admin = User.create!(email: "mariana.trancoso@carrybits.com", full_name: "Mariana Negrão Trancoso", password: "12345678")
admin.confirm

user = User.create!(email: "bianca.ramos777@gmail.com", full_name: "Bianca Ramos", password: "12345678")
user.confirm

def create_math_questions(user)
  math_question = Question.create!(title: "Matemática - UFPR",
                                   content: "Ana quer descobrir a senha do celular de seu irmão Carlos, a qual é formada por uma sequência de quatro dígitos
                                            numéricos dentre 0, 1, 2, 3, 4, 5, 6, 7, 8 e 9. Ela sabe que o irmão sempre usa, em suas senhas, os três dígitos de sua
                                            residência: 4, 6 e 8. Recentemente, ela descobriu que o número formado pela senha é ímpar. De acordo com essas
                                            informações, quantas possibilidades Ana deve considerar para descobrir a senha de Carlos?")

  Choice.create!(content: "8", question_id: math_question.id, score: 0, identifier: "A")
  Choice.create!(content: "11", question_id: math_question.id, score: 0, identifier: "B")
  Choice.create!(content: "15", question_id: math_question.id, score: 0, identifier: "C")
  Choice.create!(content: "24", question_id: math_question.id, score: 0, identifier: "D")
  math_choice_e = Choice.create!(content: "30", question_id: math_question.id, score: 1, identifier: "E")

  math_question.tags.create!(key: "year", value: "2024")
  math_question.tags.create!(key: "subject", value: "math")
  math_question.tags.create!(key: "exam", value: "UFPR")

  math_submission = Submission.new(question_id: math_question.id, user_id: user.id)
  math_submission.choices << math_choice_e
  math_submission.save!
end

def create_physics_questions(user)
  physics_question = Question.create!(title: "Física - UFPR",
                                     content: "Deseja-se produzir uma onda sonora num dado meio onde a velocidade do som vale 𝒗 = 𝟑𝟓𝟎 m/s. A frequência 𝒇 dessa
                                              onda sonora deve ser 𝒇 = 𝟓𝟎 kHz. Considerando as informações apresentadas, assinale a alternativa que apresenta
                                              corretamente o valor do comprimento de onda 𝝀 dessa onda.")

  Choice.create!(content: "𝜆 = 7 m", question_id: physics_question.id, score: 0, identifier: "A")
  Choice.create!(content: "𝜆 = 175 m", question_id: physics_question.id, score: 0, identifier: "B")
  Choice.create!(content: "𝜆 = 175 mm", question_id: physics_question.id, score: 0, identifier: "C")
  physics_choice_d = Choice.create!(content: "𝜆 = 7 mm", question_id: physics_question.id, score: 1, identifier: "D")
  Choice.create!(content: "𝜆 = 7 km", question_id: physics_question.id, score: 0, identifier: "E")

  physics_question.tags.create!(key: "year", value: "2024")
  physics_question.tags.create!(key: "subject", value: "physics")
  physics_question.tags.create!(key: "exam", value: "UFPR")

  physics_submission = Submission.new(question_id: physics_question.id, user_id: user.id)
  physics_submission.choices << physics_choice_d
  physics_submission.save!
end

def create_chemistry_questions(user)
  chemistry_question = Question.create!(title: "Química - UFPR",
                                        content: "Recentemente, pesquisadores identificaram dois minerais, nunca antes vistos na natureza, presentes num meteorito
                                                  que caiu na Somália em 2020. Os compostos puderam ser identificados pois já haviam sido sinteticamente produzidos
                                                  na década de 1980. Um dos minerais tem em sua composição unidades do tipo (i) Fe3(PO4)2 e (ii) FeO.
                                                  Assinale a alternativa que apresenta as funções inorgânicas às quais pertencem as espécies (i) e (ii) mencionadas no
                                                  texto, respectivamente.")

  Choice.create!(content: "Sal e sal.", question_id: chemistry_question.id, score: 0, identifier: "A")
  chemistry_choice_b = Choice.create!(content: "Base e sal.", question_id: chemistry_question.id, score: 0, identifier: "B")
  chemistry_choice_c = Choice.create!(content: "Sal e óxido.", question_id: chemistry_question.id, score: 1, identifier: "C")
  Choice.create!(content: "Óxido e base.", question_id: chemistry_question.id, score: 0, identifier: "D")
  Choice.create!(content: "Óxido e óxido.", question_id: chemistry_question.id, score: 0, identifier: "E")

  chemistry_question.tags.create!(key: "year", value: "2024")
  chemistry_question.tags.create!(key: "subject", value: "chemistry")
  chemistry_question.tags.create!(key: "exam", value: "UFPR")

  chemistry_submission = Submission.new(question_id: chemistry_question.id, user_id: user.id)
  chemistry_submission.choices << chemistry_choice_b
  chemistry_submission.choices << chemistry_choice_c
  chemistry_submission.save!
end

def create_biology_questions(user)
  biology_question = Question.create!(title: "Biologia - UFPR",
                                      content: "Doenças transmissíveis são causadas pela transmissão de agentes patogênicos para um hospedeiro. As inter-relações
                                                entre hospedeiros, vetores, agentes e ambiente definem a estrutura epidemiológica dessas doenças. Considerando as
                                                informações apresentadas, assinale a alternativa correta.")

  Choice.create!(content: "Apesar de o sarampo estar erradicado no território brasileiro,
                          medidas como o saneamento básico são importantes para prevenção da doença.",
                 question_id: biology_question.id, score: 0, identifier: "A")
  Choice.create!(content: "Os principais vetores da febre maculosa são vírus do gênero Rickettsia,
                          que podem ser transmitidos pela picada de carrapatos contaminados.",
                 question_id: biology_question.id, score: 0, identifier: "B")
  Choice.create!(content: "O ser humano é o vetor da malária, portanto as medidas de isolamento
                          individual são formas efetivas de evitar o contágio da doença.",
                 question_id: biology_question.id, score: 0, identifier: "C")
  Choice.create!(content: "A principal via de transmissão da Aids/HIV é a sexual,
                          portanto o uso de pílulas anticoncepcionais e dispositivos
                          intrauterinos contribuem para sua prevenção.",
                 question_id: biology_question.id, score: 0, identifier: "D")
  biology_choice_e = Choice.create!(content: "A melhoria de condições ambientais, como o saneamento básico,
                          contribui para a prevenção da poliomielite, causada pelo poliovírus.",
                 question_id: biology_question.id, score: 1, identifier: "E")

  biology_question.tags.create!(key: "year", value: "2024")
  biology_question.tags.create!(key: "subject", value: "biology")
  biology_question.tags.create!(key: "exam", value: "UFPR")

  biology_submission = Submission.new(question_id: biology_question.id, user_id: user.id)
  biology_submission.choices << biology_choice_e
  biology_submission.save!
end

def create_geography_questions(user)
  geography_question = Question.create!(title: "Geografia - UFPR",
                                        content: "Sobre as migrações internacionais, é correto afirmar:")

  Choice.create!(content: "Com a globalização, as migrações com motivação econômica foram reduzidas,
                          enquanto os conflitos étnicos ganharam predominância como causa.",
                 question_id: geography_question.id, score: 0, identifier: "A")
  Choice.create!(content: "Os EUA deixaram de ser o país que mais recebe imigrantes no mundo durante o governo Donald Trump,
                          quando foi construído o muro na fronteira mexicana.",
                 question_id: geography_question.id, score: 0, identifier: "B")
  Choice.create!(content: "A presença dos imigrantes latinos se reflete na cultura dos EUA,
                          manifesta na influência da língua espanhola e da culinária mexicana. ",
                 question_id: geography_question.id, score: 1, identifier: "C")
  Choice.create!(content: "A formação da União Europeia exigiu a instituição de uma política migratória comum para os países do bloco,
                          que se abriram para as imigrações.",
                 question_id: geography_question.id, score: 0, identifier: "D")
  Choice.create!(content: "O grau de diferenciação entre civilizações define os padrões migratórios,
                          como se vê pela pouca participação de asiáticos na população estrangeira residente nos EUA.",
                 question_id: geography_question.id, score: 0, identifier: "E")

  geography_question.tags.create!(key: "year", value: "2024")
  geography_question.tags.create!(key: "subject", value: "geography")
  geography_question.tags.create!(key: "exam", value: "UFPR")
end

def create_history_questions(user)
  history_question = Question.create!(title: "História - UFPR",
                                      content: "Um dos fatores da crise da monarquia no Brasil foi a série de atritos entre a Coroa e o exército brasileiro.
                                      Qual evento foi fundamental para o fortalecimento desse exército naquele período?")

  Choice.create!(content: "A Convenção de Itu.", question_id: history_question.id, score: 0, identifier: "A")
  Choice.create!(content: "A Revolta da Armada.", question_id: history_question.id, score: 0, identifier: "B")
  Choice.create!(content: "A Questão Christie.", question_id: history_question.id, score: 0, identifier: "C")
  Choice.create!(content: "A Revolução Praieira.", question_id: history_question.id, score: 0, identifier: "D")
  Choice.create!(content: "A Guerra do Paraguai.", question_id: history_question.id, score: 1, identifier: "E")

  history_question.tags.create!(key: "year", value: "2024")
  history_question.tags.create!(key: "subject", value: "history")
  history_question.tags.create!(key: "exam", value: "UFPR")
end

def create_literature_questions(user)
  literature_question = Question.create!(title: "Português - UFPR",
                                         content: "Assinale a alternativa correta a respeito de Morte e vida severina, de João Cabral de Melo Neto.")

  Choice.create!(content: "Severino constata a presença reiterada da morte em seu percurso e afirma:
                          “só a morte deparei / e às vezes até festiva”; a festa a que ele se refere comemorava o Dia de Finados,
                          também conhecido como Dia dos Mortos.",
                 question_id: literature_question.id, score: 0, identifier: "A")
  Choice.create!(content: "Chegando à Zona da Mata, Severino se anima ao perceber que os rios que correm naquela região não se interrompem,
                          o que torna a terra mais fértil, porém em seguida ele se depara com mais um enterro.",
                 question_id: literature_question.id, score: 1, identifier: "B")
  Choice.create!(content: "Após escutar uma conversa entre dois coveiros que trabalham em cemitérios de Recife,
                          Severino compreende que só a morte pode igualar as pessoas, pois,
                          a partir do momento em que os corpos são enterrados, as diferenças sociais deixam de existir.",
                 question_id: literature_question.id, score: 0, identifier: "C")
  Choice.create!(content: "O auto se encerra com uma fala em que, antevendo que seu filho recém-nascido teria uma vida
                          tão difícil quanto a do retirante que ele conhecera um pouco antes,
                          Seu José pergunta se não seria melhor para Severino desistir de viver. ",
                 question_id: literature_question.id, score: 0, identifier: "D")
  Choice.create!(content: "As referências ao tamanho pequeno das covas nos cemitérios do interior,
                          como por exemplo em “Esta cova em que estás / com palmos medida”,
                          relacionam-se ao tamanho dos próprios versos de Morte e vida severina, que têm sempre a mesma medida.",
                 question_id: literature_question.id, score: 0, identifier: "E")

  literature_question.tags.create!(key: "year", value: "2024")
  literature_question.tags.create!(key: "subject", value: "literature")
  literature_question.tags.create!(key: "exam", value: "UFPR")
end

def create_portuguese_questions(user)
  portuguese_question = Question.create!(title: "Português - UFPR",
                                         content: "Assinale a alternativa corretamente pontuada.")

  Choice.create!(content: "A técnica de Mourou e Strickland criada em 1985,
                          e conhecida como: amplificação de pulso com varredura em frequência – CPA,
                          por sua sigla em inglês, tornou-se muito rapidamente a ferramenta-padrão para obter lasers de alta intensidade,
                          utilizados, desde então, em milhões de cirurgias do olho.",
                 question_id: portuguese_question.id, score: 0, identifier: "A")
  Choice.create!(content: "A técnica de Mourou e Strickland, criada em 1985,
                          e conhecida como amplificação de pulso com varredura em frequência (CPA, por sua sigla em inglês);
                          tornou-se muito rapidamente, a ferramenta-padrão para obter lasers de alta intensidade utilizados
                          desde então em milhões de cirurgias do olho.",
                 question_id: portuguese_question.id, score: 0, identifier: "B")
  Choice.create!(content: "A técnica de Mourou e Strickland criada em 1985 e conhecida como amplificação de pulso com varredura em frequência,
                          (CPA, por sua sigla em inglês), tornou-se muito rapidamente a ferramenta-padrão,
                          para obter lasers de alta intensidade utilizados desde então, em milhões de cirurgias do olho.",
                 question_id: portuguese_question.id, score: 0, identifier: "C")
  Choice.create!(content: "A técnica de Mourou e Strickland, criada em 1985 e conhecida como amplificação de pulso com varredura em frequência – CPA,
                          por sua sigla em inglês – tornou-se muito rapidamente, a ferramenta-padrão para:
                          obter lasers de alta intensidade utilizados desde então em milhões de cirurgias do olho.",
                 question_id: portuguese_question.id, score: 0, identifier: "D")
  Choice.create!(content: "A técnica de Mourou e Strickland, criada em 1985 e conhecida como amplificação de pulso com varredura em frequência
                          (CPA, por sua sigla em inglês), tornou-se muito rapidamente a ferramenta-padrão para obter lasers de alta intensidade,
                          utilizados desde então em milhões de cirurgias do olho.",
                 question_id: portuguese_question.id, score: 1, identifier: "E")

  portuguese_question.tags.create!(key: "year", value: "2018")
  portuguese_question.tags.create!(key: "subject", value: "portuguese")
  portuguese_question.tags.create!(key: "exam", value: "UFPR")
end

def create_sociology_questions(user)
  sociology_question = Question.create!(title: "Sociologia - UFPR",
                                        content: "Considere o texto a seguir.
                                        \"Se fato social é considerado por Émile Durkheim o objeto sociológico por excelência,
                                        por trazer ao conhecimento uma realidade da natureza social e coletiva bem diversa da realidade dos fenômenos individuais,
                                        Max Weber elegeu a Sociologia como ciência da ação social.\"
                                        (ARAÚJO, Silvia Maria de Araújo; BRIDI, Maria Aparecida; MOTIM, Benilde Lenzi. Sociologia. São Paulo: Scipione, 2016. p. 29.)
                                        O que Weber entende por ação social?")

  Choice.create!(content: "Um conjunto de ações coletivas que visam à implementação de um poder revolucionário e à ruptura estrutural de uma dada sociedade.",
                 question_id: sociology_question.id, score: 0, identifier: "A")
  Choice.create!(content: "Uma ação isolada e fortalecida pela subjetividade do indivíduo, visto que, na modernidade descrita por Weber, o individualismo se torna instrumento fundamental das relações sociais.",
                 question_id: sociology_question.id, score: 0, identifier: "B")
  Choice.create!(content: "Uma iniciativa privada das empresas com intenção de melhor conduzir o comportamento dos indivíduos na vida pública e nas estruturas burocráticas.",
                 question_id: sociology_question.id, score: 0, identifier: "C")
  Choice.create!(content: "Uma ação orientada por expectativas em relação à(s) outra(s) pessoa(s), sejam elas conhecidas ou não, vivas, mortas (ancenstrais) ou nem nascidas (visando as gerações futuras).",
                 question_id: sociology_question.id, score: 1, identifier: "D")
  Choice.create!(content: "Um conceito utilizado para definir a interação dos cidadãos nas sociedades antigas, nas quais a ação social era necessária para sobrevivência dos coletores e caçadores.",
                 question_id: sociology_question.id, score: 0, identifier: "E")

  sociology_question.tags.create!(key: "year", value: "2023")
  sociology_question.tags.create!(key: "subject", value: "sociology")
  sociology_question.tags.create!(key: "exam", value: "UFPR")
end

def create_philosophy_questions(user)
  philosophy_question = Question.create!(title: "Filosofia - UFPR",
                                         content: "No artigo Da redistribuição ao reconhecimento? Dilemas da justiça numa era pós-socialista, Nancy Fraser trata do
                                                   dilema entre duas demandas de justiça, típicas de nossa era: demandas por redistribuição e demandas por
                                                   reconhecimento. De acordo com a autora, esse dilema reside no fato de que: ")

  Choice.create!(content: "demandas por redistribuição requerem a transformação da sociedade, ao passo que demandas por reconhecimento, não.",
                 question_id: philosophy_question.id, score: 0, identifier: "A")
  Choice.create!(content: "a correção de injustiças distributivas produz injustiças de reconhecimento e vice-versa.",
                 question_id: philosophy_question.id, score: 0, identifier: "B")
  Choice.create!(content: "lutas por reconhecimento são prioritárias, pois diferenças culturais determinam as econômicas.",
                 question_id: philosophy_question.id, score: 0, identifier: "C")
  Choice.create!(content: "lutas por reconhecimento desmobilizam as lutas por distribuição.",
                 question_id: philosophy_question.id, score: 0, identifier: "D")
  Choice.create!(content: "a lógica da redistribuição é a de acabar com a diferença entre os grupos, enquanto a lógica do reconhecimento é a de valorizar diferenças.",
                 question_id: philosophy_question.id, score: 1, identifier: "E")

  philosophy_question.tags.create!(key: "year", value: "2023")
  philosophy_question.tags.create!(key: "subject", value: "philosophy")
  philosophy_question.tags.create!(key: "exam", value: "UFPR")
end

def create_spanish_questions(user)
  spanish_question = Question.create!(title: "Espanhol - UFPR",
                                      content: "El refrán \“cría cuervos y te sacarán los ojos\” se refiere a que:")

  Choice.create!(content: "cada quien tiene que sufrir la suerte que le toca o que merece.",
                 question_id: spanish_question.id, score: 0, identifier: "A")
  Choice.create!(content: "los desagradecidos y las personas viles tienden a ser ingratos con quienes les han tratado bien.",
                 question_id: spanish_question.id, score: 1, identifier: "B")
  Choice.create!(content: "las personas de consabida maldad persisten en hacer daño y no están dispuestas a mejorar su conducta.",
                 question_id: spanish_question.id, score: 0, identifier: "C")
  Choice.create!(content: "las personas imitan o adquieren algunas características o cualidades de sus padres o del entorno en el cual crecen o se crían.",
                 question_id: spanish_question.id, score: 0, identifier: "D")
  Choice.create!(content: "las personas que comparten ciertas características de personalidad y conducta se unen, lo que despierta la atención o las sospechas de quienes las observan.",
                 question_id: spanish_question.id, score: 0, identifier: "E")

  spanish_question.tags.create!(key: "year", value: "2023")
  spanish_question.tags.create!(key: "subject", value: "spanish")
  spanish_question.tags.create!(key: "exam", value: "UFPR")
end

def create_english_questions(user)
  english_question = Question.create!(title: "Inglês - UFPR",
                                      content: "Consider the following piece of news:
                                              \"Coal fire crackdown and London mosque stabbing\"
                                              (Available in: https://www.bbc.com/news/blogs-the-papers-51581385.)
                                              The headline in a British newspaper refers to: ")

  Choice.create!(content: "severe measures against specific fuel fires and a knife attack at a temple in London. ",
                 question_id: english_question.id, score: 1, identifier: "A")
  Choice.create!(content: "the lack of coal supplies for the coming winter and the persecution of a Londoner in a church. ",
                 question_id: english_question.id, score: 0, identifier: "B")
  Choice.create!(content: "the shortage of coal for heating ovens and the attack in a fair in London. ",
                 question_id: english_question.id, score: 0, identifier: "C")
  Choice.create!(content: "some restrictions imposed on coal to heat both houses and Muslim temples in London. ",
                 question_id: english_question.id, score: 0, identifier: "D")
  Choice.create!(content: "a huge explosion and the destruction of a church in London.",
                 question_id: english_question.id, score: 0, identifier: "E")

  english_question.tags.create!(key: "year", value: "2023")
  english_question.tags.create!(key: "subject", value: "english")
  english_question.tags.create!(key: "exam", value: "UFPR")
end

def create_arts_questions(user)
  arts_question = Question.create!(title: "Arte - UFPR",
                                   content: "Leandro Aparecido Ferreira, o MC Fioti, compôs em 2017 a música Bum bum tam tam,
                                             que gerou, em nove meses, 480 milhões de visualizações no YouTube.
                                             É o funk brasileiro mais ouvido na história do site.
                                             A partir de uma gravação da flauta que achou na internet, MC Fioti fez tudo sozinho:
                                             compôs, cantou e produziu em uma noite só. “Comecei a pesquisar alguns tipos de flauta, coisas antigas.
                                             E nisso eu achei a ‘flautinha do Sebastian Bach’”, conta. A descoberta foi por acaso:
                                             Fioti não sabia quem era o músico alemão e não sabe tocar o instrumento.
                                             A “flauta envolvente” da música é um trecho da Partita em Lá menor, escrita pelo alemão Johann Sebastian Bach por volta de 1723.
                                             Disponível em: https://g1.globo.com. Acesso em: 6 jun. 2018 (adaptado).

                                             A incorporação de um trecho da obra para flauta solo de Johann Sebastian Bach na música de MC Fioti demonstra a ")

  Choice.create!(content: "influência permanente da cultura eurocêntrica nas produções musicais brasileiras.",
                 question_id: arts_question.id, score: 0, identifier: "A")
  Choice.create!(content: "homenagem aos referenciais estéticos que deram origem às produções da música popular.",
                 question_id: arts_question.id, score: 0, identifier: "B")
  Choice.create!(content: "necessidade de divulgar a música de concerto nos meios populares nas periferias das grandes cidades.",
                 question_id: arts_question.id, score: 0, identifier: "C")
  Choice.create!(content: "utilização desintencional de uma música excessivamente distante da realidade cultural dos jovens brasileiros.",
                 question_id: arts_question.id, score: 0, identifier: "D")
  Choice.create!(content: "inter-relação de elementos culturais vindos de realidades distintas na construção de uma nova proposta musical.",
                 question_id: arts_question.id, score: 1, identifier: "E")

  arts_question.tags.create!(key: "year", value: "2020")
  arts_question.tags.create!(key: "subject", value: "art")
  arts_question.tags.create!(key: "exam", value: "ENEM")
end

create_math_questions(user)
create_physics_questions(user)
create_chemistry_questions(user)
create_biology_questions(user)
create_geography_questions(user)
create_history_questions(user)
create_literature_questions(user)
create_portuguese_questions(user)
create_sociology_questions(user)
create_philosophy_questions(user)
create_spanish_questions(user)
create_english_questions(user)
create_arts_questions(user)
