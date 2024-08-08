@math_question = Question.create!(title: "Matemática - UFPR",
                                  content: "Ana quer descobrir a senha do celular de seu irmão Carlos, a qual é formada por uma sequência de quatro dígitos
                                          numéricos dentre 0, 1, 2, 3, 4, 5, 6, 7, 8 e 9. Ela sabe que o irmão sempre usa, em suas senhas, os três dígitos de sua
                                          residência: 4, 6 e 8. Recentemente, ela descobriu que o número formado pela senha é ímpar. De acordo com essas
                                          informações, quantas possibilidades Ana deve considerar para descobrir a senha de Carlos?")

@physics_question = Question.create!(title: "Física - UFPR",
                                    content: "Deseja-se produzir uma onda sonora num dado meio onde a velocidade do som vale 𝒗 = 𝟑𝟓𝟎 m/s. A frequência 𝒇 dessa
                                              onda sonora deve ser 𝒇 = 𝟓𝟎 kHz. Considerando as informações apresentadas, assinale a alternativa que apresenta
                                              corretamente o valor do comprimento de onda 𝝀 dessa onda.")

@chemistry_question = Question.create!(title: "Química - UFPR",
                                       content: "Recentemente, pesquisadores identificaram dois minerais, nunca antes vistos na natureza, presentes num meteorito
                                                que caiu na Somália em 2020. Os compostos puderam ser identificados pois já haviam sido sinteticamente produzidos
                                                na década de 1980. Um dos minerais tem em sua composição unidades do tipo (i) Fe3(PO4)2 e (ii) FeO.
                                                Assinale a alternativa que apresenta as funções inorgânicas às quais pertencem as espécies (i) e (ii) mencionadas no
                                                texto, respectivamente.")

@biology_question = Question.create!(title: "Biologia - UFPR",
                                    content: "Doenças transmissíveis são causadas pela transmissão de agentes patogênicos para um hospedeiro. As inter-relações
                                              entre hospedeiros, vetores, agentes e ambiente definem a estrutura epidemiológica dessas doenças. Considerando as
                                              informações apresentadas, assinale a alternativa correta.")

@geography_question = Question.create!(title: "Geografia - UFPR",
                                      content: "Sobre as migrações internacionais, é correto afirmar:")

@history_question = Question.create!(title: "História - UFPR",
                                    content: "Um dos fatores da crise da monarquia no Brasil foi a série de atritos entre a Coroa e o exército brasileiro.
                                    Qual evento foi fundamental para o fortalecimento desse exército naquele período?")

@literature_question = Question.create!(title: "Literatura - UFPR",
                                       content: "Assinale a alternativa correta a respeito de Morte e vida severina, de João Cabral de Melo Neto.")

@portuguese_question = Question.create!(title: "Português - UFPR",
                                       content: "Assinale a alternativa corretamente pontuada.")

@sociology_question = Question.create!(title: "Sociologia - UFPR",
                                       content: "Considere o texto a seguir.
                                       \"Se fato social é considerado por Émile Durkheim o objeto sociológico por excelência,
                                       por trazer ao conhecimento uma realidade da natureza social e coletiva bem diversa da realidade dos fenômenos individuais,
                                       Max Weber elegeu a Sociologia como ciência da ação social.\"
                                       (ARAÚJO, Silvia Maria de Araújo; BRIDI, Maria Aparecida; MOTIM, Benilde Lenzi. Sociologia. São Paulo: Scipione, 2016. p. 29.)
                                       O que Weber entende por ação social?")

@philosophy_question = Question.create!(title: "Filosofia - UFPR",
                                       content: "No artigo Da redistribuição ao reconhecimento? Dilemas da justiça numa era pós-socialista, Nancy Fraser trata do
                                                  dilema entre duas demandas de justiça, típicas de nossa era: demandas por redistribuição e demandas por
                                                  reconhecimento. De acordo com a autora, esse dilema reside no fato de que: ")

@spanish_question = Question.create!(title: "Espanhol - UFPR",
                                    content: "El refrán \“cría cuervos y te sacarán los ojos\” se refiere a que:")

@english_question = Question.create!(title: "Inglês - UFPR",
                                    content: "Consider the following piece of news:
                                            \"Coal fire crackdown and London mosque stabbing\"
                                            (Available in: https://www.bbc.com/news/blogs-the-papers-51581385.)
                                            The headline in a British newspaper refers to: ")

@arts_question = Question.create!(title: "Artes - ENEM",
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

p "Created #{Question.count} questions"
