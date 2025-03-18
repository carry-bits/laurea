Choice.create!(content: "8", question_id: @ufpr_math_question.id, score: 0, identifier: "A")
Choice.create!(content: "11", question_id: @ufpr_math_question.id, score: 0, identifier: "B")
Choice.create!(content: "15", question_id: @ufpr_math_question.id, score: 0, identifier: "C")
Choice.create!(content: "24", question_id: @ufpr_math_question.id, score: 0, identifier: "D")
@math_choice_e = Choice.create!(content: "30", question_id: @ufpr_math_question.id, score: 1, identifier: "E")

Choice.create!(content: "𝜆 = 7 m", question_id: @ufpr_physics_question.id, score: 0, identifier: "A")
Choice.create!(content: "𝜆 = 175 m", question_id: @ufpr_physics_question.id, score: 0, identifier: "B")
Choice.create!(content: "𝜆 = 175 mm", question_id: @ufpr_physics_question.id, score: 0, identifier: "C")
@physics_choice_d = Choice.create!(content: "𝜆 = 7 mm", question_id: @ufpr_physics_question.id, score: 1, identifier: "D")
Choice.create!(content: "𝜆 = 7 km", question_id: @ufpr_physics_question.id, score: 0, identifier: "E")

@chemistry_choice_a = Choice.create!(content: "Sal e sal.", question_id: @ufpr_chemistry_question.id, score: 0, identifier: "A")
@chemistry_choice_b = Choice.create!(content: "Base e sal.", question_id: @ufpr_chemistry_question.id, score: 0, identifier: "B")
@chemistry_choice_c = Choice.create!(content: "Sal e óxido.", question_id: @ufpr_chemistry_question.id, score: 1, identifier: "C")
Choice.create!(content: "Óxido e base.", question_id: @ufpr_chemistry_question.id, score: 0, identifier: "D")
Choice.create!(content: "Óxido e óxido.", question_id: @ufpr_chemistry_question.id, score: 0, identifier: "E")

Choice.create!(content: "Apesar de o sarampo estar erradicado no território brasileiro,
                        medidas como o saneamento básico são importantes para prevenção da doença.",
                question_id: @ufpr_biology_question.id, score: 0, identifier: "A")
Choice.create!(content: "Os principais vetores da febre maculosa são vírus do gênero Rickettsia,
                        que podem ser transmitidos pela picada de carrapatos contaminados.",
                question_id: @ufpr_biology_question.id, score: 0, identifier: "B")
Choice.create!(content: "O ser humano é o vetor da malária, portanto as medidas de isolamento
                        individual são formas efetivas de evitar o contágio da doença.",
                question_id: @ufpr_biology_question.id, score: 0, identifier: "C")
Choice.create!(content: "A principal via de transmissão da Aids/HIV é a sexual,
                        portanto o uso de pílulas anticoncepcionais e dispositivos
                        intrauterinos contribuem para sua prevenção.",
                question_id: @ufpr_biology_question.id, score: 0, identifier: "D")
@biology_choice_e = Choice.create!(content: "A melhoria de condições ambientais, como o saneamento básico,
                                            contribui para a prevenção da poliomielite, causada pelo poliovírus.",
                                  question_id: @ufpr_biology_question.id, score: 1, identifier: "E")

Choice.create!(content: "Com a globalização, as migrações com motivação econômica foram reduzidas,
                        enquanto os conflitos étnicos ganharam predominância como causa.",
                question_id: @ufpr_geography_question.id, score: 0, identifier: "A")
Choice.create!(content: "Os EUA deixaram de ser o país que mais recebe imigrantes no mundo durante o governo Donald Trump,
                        quando foi construído o muro na fronteira mexicana.",
                question_id: @ufpr_geography_question.id, score: 0, identifier: "B")
Choice.create!(content: "A presença dos imigrantes latinos se reflete na cultura dos EUA,
                        manifesta na influência da língua espanhola e da culinária mexicana. ",
                question_id: @ufpr_geography_question.id, score: 1, identifier: "C")
Choice.create!(content: "A formação da União Europeia exigiu a instituição de uma política migratória comum para os países do bloco,
                        que se abriram para as imigrações.",
                question_id: @ufpr_geography_question.id, score: 0, identifier: "D")
Choice.create!(content: "O grau de diferenciação entre civilizações define os padrões migratórios,
                        como se vê pela pouca participação de asiáticos na população estrangeira residente nos EUA.",
                question_id: @ufpr_geography_question.id, score: 0, identifier: "E")

Choice.create!(content: "A Convenção de Itu.", question_id: @ufpr_history_question.id, score: 0, identifier: "A")
Choice.create!(content: "A Revolta da Armada.", question_id: @ufpr_history_question.id, score: 0, identifier: "B")
Choice.create!(content: "A Questão Christie.", question_id: @ufpr_history_question.id, score: 0, identifier: "C")
Choice.create!(content: "A Revolução Praieira.", question_id: @ufpr_history_question.id, score: 0, identifier: "D")
Choice.create!(content: "A Guerra do Paraguai.", question_id: @ufpr_history_question.id, score: 1, identifier: "E")

Choice.create!(content: "Severino constata a presença reiterada da morte em seu percurso e afirma:
                        “só a morte deparei / e às vezes até festiva”; a festa a que ele se refere comemorava o Dia de Finados,
                        também conhecido como Dia dos Mortos.",
                question_id: @ufpr_literature_question.id, score: 0, identifier: "A")
Choice.create!(content: "Chegando à Zona da Mata, Severino se anima ao perceber que os rios que correm naquela região não se interrompem,
                        o que torna a terra mais fértil, porém em seguida ele se depara com mais um enterro.",
                question_id: @ufpr_literature_question.id, score: 1, identifier: "B")
Choice.create!(content: "Após escutar uma conversa entre dois coveiros que trabalham em cemitérios de Recife,
                        Severino compreende que só a morte pode igualar as pessoas, pois,
                        a partir do momento em que os corpos são enterrados, as diferenças sociais deixam de existir.",
                question_id: @ufpr_literature_question.id, score: 0, identifier: "C")
Choice.create!(content: "O auto se encerra com uma fala em que, antevendo que seu filho recém-nascido teria uma vida
                        tão difícil quanto a do retirante que ele conhecera um pouco antes,
                        Seu José pergunta se não seria melhor para Severino desistir de viver. ",
                question_id: @ufpr_literature_question.id, score: 0, identifier: "D")
Choice.create!(content: "As referências ao tamanho pequeno das covas nos cemitérios do interior,
                        como por exemplo em “Esta cova em que estás / com palmos medida”,
                        relacionam-se ao tamanho dos próprios versos de Morte e vida severina, que têm sempre a mesma medida.",
                question_id: @ufpr_literature_question.id, score: 0, identifier: "E")

Choice.create!(content: "A técnica de Mourou e Strickland criada em 1985,
                e conhecida como: amplificação de pulso com varredura em frequência – CPA,
                por sua sigla em inglês, tornou-se muito rapidamente a ferramenta-padrão para obter lasers de alta intensidade,
                utilizados, desde então, em milhões de cirurgias do olho.",
              question_id: @ufpr_portuguese_question.id, score: 0, identifier: "A")
Choice.create!(content: "A técnica de Mourou e Strickland, criada em 1985,
                e conhecida como amplificação de pulso com varredura em frequência (CPA, por sua sigla em inglês);
                tornou-se muito rapidamente, a ferramenta-padrão para obter lasers de alta intensidade utilizados
                desde então em milhões de cirurgias do olho.",
              question_id: @ufpr_portuguese_question.id, score: 0, identifier: "B")
Choice.create!(content: "A técnica de Mourou e Strickland criada em 1985 e conhecida como amplificação de pulso com varredura em frequência,
                (CPA, por sua sigla em inglês), tornou-se muito rapidamente a ferramenta-padrão,
                para obter lasers de alta intensidade utilizados desde então, em milhões de cirurgias do olho.",
              question_id: @ufpr_portuguese_question.id, score: 0, identifier: "C")
Choice.create!(content: "A técnica de Mourou e Strickland, criada em 1985 e conhecida como amplificação de pulso com varredura em frequência – CPA,
                por sua sigla em inglês – tornou-se muito rapidamente, a ferramenta-padrão para:
                obter lasers de alta intensidade utilizados desde então em milhões de cirurgias do olho.",
              question_id: @ufpr_portuguese_question.id, score: 0, identifier: "D")
Choice.create!(content: "A técnica de Mourou e Strickland, criada em 1985 e conhecida como amplificação de pulso com varredura em frequência
                (CPA, por sua sigla em inglês), tornou-se muito rapidamente a ferramenta-padrão para obter lasers de alta intensidade,
                utilizados desde então em milhões de cirurgias do olho.",
              question_id: @ufpr_portuguese_question.id, score: 1, identifier: "E")

Choice.create!(content: "Um conjunto de ações coletivas que visam à implementação de um poder revolucionário e à ruptura estrutural de uma dada sociedade.",
                question_id: @ufpr_sociology_question.id, score: 0, identifier: "A")
Choice.create!(content: "Uma ação isolada e fortalecida pela subjetividade do indivíduo, visto que, na modernidade descrita por Weber, o individualismo se torna instrumento fundamental das relações sociais.",
                question_id: @ufpr_sociology_question.id, score: 0, identifier: "B")
Choice.create!(content: "Uma iniciativa privada das empresas com intenção de melhor conduzir o comportamento dos indivíduos na vida pública e nas estruturas burocráticas.",
                question_id: @ufpr_sociology_question.id, score: 0, identifier: "C")
Choice.create!(content: "Uma ação orientada por expectativas em relação à(s) outra(s) pessoa(s), sejam elas conhecidas ou não, vivas, mortas (ancenstrais) ou nem nascidas (visando as gerações futuras).",
                question_id: @ufpr_sociology_question.id, score: 1, identifier: "D")
Choice.create!(content: "Um conceito utilizado para definir a interação dos cidadãos nas sociedades antigas, nas quais a ação social era necessária para sobrevivência dos coletores e caçadores.",
                question_id: @ufpr_sociology_question.id, score: 0, identifier: "E")

Choice.create!(content: "demandas por redistribuição requerem a transformação da sociedade, ao passo que demandas por reconhecimento, não.",
                question_id: @ufpr_philosophy_question.id, score: 0, identifier: "A")
Choice.create!(content: "a correção de injustiças distributivas produz injustiças de reconhecimento e vice-versa.",
                question_id: @ufpr_philosophy_question.id, score: 0, identifier: "B")
Choice.create!(content: "lutas por reconhecimento são prioritárias, pois diferenças culturais determinam as econômicas.",
                question_id: @ufpr_philosophy_question.id, score: 0, identifier: "C")
Choice.create!(content: "lutas por reconhecimento desmobilizam as lutas por distribuição.",
                question_id: @ufpr_philosophy_question.id, score: 0, identifier: "D")
Choice.create!(content: "a lógica da redistribuição é a de acabar com a diferença entre os grupos, enquanto a lógica do reconhecimento é a de valorizar diferenças.",
                question_id: @ufpr_philosophy_question.id, score: 1, identifier: "E")

Choice.create!(content: "cada quien tiene que sufrir la suerte que le toca o que merece.",
                question_id: @ufpr_spanish_question.id, score: 0, identifier: "A")
Choice.create!(content: "los desagradecidos y las personas viles tienden a ser ingratos con quienes les han tratado bien.",
                question_id: @ufpr_spanish_question.id, score: 1, identifier: "B")
Choice.create!(content: "las personas de consabida maldad persisten en hacer daño y no están dispuestas a mejorar su conducta.",
                question_id: @ufpr_spanish_question.id, score: 0, identifier: "C")
Choice.create!(content: "las personas imitan o adquieren algunas características o cualidades de sus padres o del entorno en el cual crecen o se crían.",
                question_id: @ufpr_spanish_question.id, score: 0, identifier: "D")
Choice.create!(content: "las personas que comparten ciertas características de personalidad y conducta se unen, lo que despierta la atención o las sospechas de quienes las observan.",
                question_id: @ufpr_spanish_question.id, score: 0, identifier: "E")

Choice.create!(content: "severe measures against specific fuel fires and a knife attack at a temple in London. ",
                question_id: @ufpr_english_question.id, score: 1, identifier: "A")
Choice.create!(content: "the lack of coal supplies for the coming winter and the persecution of a Londoner in a church. ",
                question_id: @ufpr_english_question.id, score: 0, identifier: "B")
Choice.create!(content: "the shortage of coal for heating ovens and the attack in a fair in London. ",
                question_id: @ufpr_english_question.id, score: 0, identifier: "C")
Choice.create!(content: "some restrictions imposed on coal to heat both houses and Muslim temples in London. ",
                question_id: @ufpr_english_question.id, score: 0, identifier: "D")
Choice.create!(content: "a huge explosion and the destruction of a church in London.",
                question_id: @ufpr_english_question.id, score: 0, identifier: "E")

Choice.create!(content: "influência permanente da cultura eurocêntrica nas produções musicais brasileiras.",
                question_id: @ufpr_arts_question.id, score: 0, identifier: "A")
Choice.create!(content: "homenagem aos referenciais estéticos que deram origem às produções da música popular.",
                question_id: @ufpr_arts_question.id, score: 0, identifier: "B")
Choice.create!(content: "necessidade de divulgar a música de concerto nos meios populares nas periferias das grandes cidades.",
                question_id: @ufpr_arts_question.id, score: 0, identifier: "C")
Choice.create!(content: "utilização desintencional de uma música excessivamente distante da realidade cultural dos jovens brasileiros.",
                question_id: @ufpr_arts_question.id, score: 0, identifier: "D")
Choice.create!(content: "inter-relação de elementos culturais vindos de realidades distintas na construção de uma nova proposta musical.",
                question_id: @ufpr_arts_question.id, score: 1, identifier: "E")

Choice.create!(content: "135 000,00.",
                question_id: @enem_math_question.id, score: 0, identifier: "A")
Choice.create!(content: "1 350 000,00.",
                question_id: @enem_math_question.id, score: 0, identifier: "B")
Choice.create!(content: "13 500 000,00.",
                question_id: @enem_math_question.id, score: 0, identifier: "C")
Choice.create!(content: "135 000 000,00.",
                question_id: @enem_math_question.id, score: 0, identifier: "D")
Choice.create!(content: "1 350 000 000,00.",
                question_id: @enem_math_question.id, score: 1, identifier: "E")

Choice.create!(content: "apresentar daltonismo.",
                question_id: @enem_physics_question.id, score: 0, identifier: "A")
Choice.create!(content: "perceber cores fora do espectro do visível.",
                question_id: @enem_physics_question.id, score: 0, identifier: "B")
Choice.create!(content: "enxergar bem em ambientes mal iluminados.",
                question_id: @enem_physics_question.id, score: 1, identifier: "C")
Choice.create!(content: "necessitar de mais luminosidade para enxergar.",
                question_id: @enem_physics_question.id, score: 0, identifier: "D")
Choice.create!(content: "fazer uma pequena distinção de cores em ambientes iluminados.",
                question_id: @enem_physics_question.id, score: 0, identifier: "E")

                Choice.create!(content: "catalisador.",
                question_id: @enem_chemistry_question.id, score: 0, identifier: "A")
Choice.create!(content: "oxidante.",
                question_id: @enem_chemistry_question.id, score: 1, identifier: "B")
Choice.create!(content: "redutor.",
                question_id: @enem_chemistry_question.id, score: 0, identifier: "C")
Choice.create!(content: "ácido.",
                question_id: @enem_chemistry_question.id, score: 0, identifier: "D")
Choice.create!(content: "base.",
                question_id: @enem_chemistry_question.id, score: 0, identifier: "E")

Choice.create!(content: "predação do vírus pela bactéria.",
                question_id: @enem_biology_question.id, score: 0, identifier: "A")
Choice.create!(content: "esterilização de mosquitos infectados.",
                question_id: @enem_biology_question.id, score: 0, identifier: "B")
Choice.create!(content: "alteração no genótipo do mosquito pela bactéria.",
                question_id: @enem_biology_question.id, score: 0, identifier: "C")
Choice.create!(content: "competição do vírus e da bactéria no hospedeiro.",
                question_id: @enem_biology_question.id, score: 1, identifier: "D")
Choice.create!(content: "inserção de material genético do virus na bactéria.",
                question_id: @enem_biology_question.id, score: 0, identifier: "E")

Choice.create!(content: "proteção da economia nacional.",
                question_id: @enem_geography_question.id, score: 0, identifier: "A")
Choice.create!(content: "valorização da cultura tradicional.",
                question_id: @enem_geography_question.id, score: 0, identifier: "B")
Choice.create!(content: "diminuição da formação acadêmica.",
                question_id: @enem_geography_question.id, score: 0, identifier: "C")
Choice.create!(content: "estagnação da manifestação artística.",
                question_id: @enem_geography_question.id, score: 0, identifier: "D")
Choice.create!(content: "ampliação do desemprego estrutural.",
                question_id: @enem_geography_question.id, score: 1, identifier: "E")

Choice.create!(content: "surgimento de novas práticas culturais.",
                question_id: @enem_history_question.id, score: 1, identifier: "A")
Choice.create!(content: "contestação de antigos hábitos masculinos.",
                question_id: @enem_history_question.id, score: 0, identifier: "B")
Choice.create!(content: "valorização de recentes publicações juvenis.",
                question_id: @enem_history_question.id, score: 0, identifier: "C")
Choice.create!(content: "circulação de variados manuais pedagógicos.",
                question_id: @enem_history_question.id, score: 0, identifier: "D")
Choice.create!(content: "aparecimento de diversas editoras comerciais.",
                question_id: @enem_history_question.id, score: 0, identifier: "E")

Choice.create!(content: "capitalista, marcado pela distribuição funcional do trabalho.",
                question_id: @enem_literature_question.id, score: 0, identifier: "A")
Choice.create!(content: "liberal, buscando a igualdade entre pessoas escravizadas e livres.",
                question_id: @enem_literature_question.id, score: 0, identifier: "B")
Choice.create!(content: "científico, considerando o ser humano como um fenômeno biológico.",
                question_id: @enem_literature_question.id, score: 1, identifier: "C")
Choice.create!(content: "religioso, fundamentado na fé e na aceitação dos dogmas do cristianismo.",
                question_id: @enem_literature_question.id, score: 0, identifier: "D")
Choice.create!(content: "afetivo, manifesto na determinação de acolher familiares e no respeito mútuo.",
                question_id: @enem_literature_question.id, score: 0, identifier: "E")

Choice.create!(content: "impessoalização ao longo do texto, como em: “se não há mais tempo”.",
                question_id: @enem_portuguese_question.id, score: 0, identifier: "A")
Choice.create!(content: "construção de uma atmosfera de urgência, em palavras como: “pressa”.",
                question_id: @enem_portuguese_question.id, score: 0, identifier: "B")
Choice.create!(content: "repetição de uma determinada estrutura sintática, como em: “Se tudo é para ontem”.",
                question_id: @enem_portuguese_question.id, score: 0, identifier: "C")
Choice.create!(content: "ênfase no emprego da hipérbole, como em: “uma refeição que pode durar uma vida”.",
                question_id: @enem_portuguese_question.id, score: 0, identifier: "D")
Choice.create!(content: "emprego de metáforas, como em: “a vida engata uma primeira e sai em disparada”.",
                question_id: @enem_portuguese_question.id, score: 1, identifier: "E")

Choice.create!(content: "Racismo estrutural.",
                question_id: @enem_sociology_question.id, score: 1, identifier: "A")
Choice.create!(content: "Desemprego latente.",
                question_id: @enem_sociology_question.id, score: 0, identifier: "B")
Choice.create!(content: "Concentração de renda.",
                question_id: @enem_sociology_question.id, score: 0, identifier: "C")
Choice.create!(content: "Exclusão informacional.",
                question_id: @enem_sociology_question.id, score: 0, identifier: "D")
Choice.create!(content: "Precariedade da educação.",
                question_id: @enem_sociology_question.id, score: 0, identifier: "E")

Choice.create!(content: "epicuristas, envolvidos como ideal de vida feliz.",
                question_id: @enem_philosophy_question.id, score: 0, identifier: "A")
Choice.create!(content: "Os estoicos, dedicados à superação dos infortúnios.",
                question_id: @enem_philosophy_question.id, score: 0, identifier: "B")
Choice.create!(content: "Os sofistas, comprometidos com o ensino da retórica.",
                question_id: @enem_philosophy_question.id, score: 1, identifier: "C")
Choice.create!(content: "Os peripatéticos, empenhados na dinâmica do ensino.",
                question_id: @enem_philosophy_question.id, score: 0, identifier: "D")
Choice.create!(content: "Os poetas rapsodos, responsáveis pela narrativa do mito.",
                question_id: @enem_philosophy_question.id, score: 0, identifier: "E")

Choice.create!(content: "conhecimento das pessoas sobre as tecnologias.",
                question_id: @enem_spanish_question.id, score: 0, identifier: "A")
Choice.create!(content: "uso do celular alheio por pessoas desautorizadas.",
                question_id: @enem_spanish_question.id, score: 0, identifier: "B")
Choice.create!(content: "funcionamento de recursos tecnológicos obsoletos.",
                question_id: @enem_spanish_question.id, score: 0, identifier: "C")
Choice.create!(content: "ingerência do celular sobre as escolhas dos usuários.",
                question_id: @enem_spanish_question.id, score: 1, identifier: "D")
Choice.create!(content: "falta de informação sobre a configuração de alertas no celular.",
                question_id: @enem_spanish_question.id, score: 0, identifier: "E")

Choice.create!(content: "oferecer recursos de fotografia.",
                question_id: @enem_english_question.id, score: 0, identifier: "A")
Choice.create!(content: "divulgar problemas dos usuários.",
                question_id: @enem_english_question.id, score: 0, identifier: "B")
Choice.create!(content: "estimular aceitação dos seguidores.",
                question_id: @enem_english_question.id, score: 0, identifier: "C")
Choice.create!(content: "provocar ansiedade nos adolescentes.",
                question_id: @enem_english_question.id, score: 1, identifier: "D")
Choice.create!(content: "aproximar pessoas ao redor do mundo.",
                question_id: @enem_english_question.id, score: 0, identifier: "E")

Choice.create!(content: "utilização de aparelhos musicais eletrônicos em lugar dos instrumentos tradicionais.",
                question_id: @enem_arts_question.id, score: 0, identifier: "A")
Choice.create!(content: "ocupação de espaços da natureza local para a produção de eventos musicais memoráveis.",
                question_id: @enem_arts_question.id, score: 1, identifier: "B")
Choice.create!(content: "substituição de antigas práticas musicais, como o frevo, por melodias e harmonias inovadoras.",
                question_id: @enem_arts_question.id, score: 0, identifier: "C")
Choice.create!(content: "recuperação de composições tradicionais folclóricas e sua apresentação em grandes festivais.",
                question_id: @enem_arts_question.id, score: 0, identifier: "D")
Choice.create!(content: "integração de referenciais culturais de diferentes origens, criando uma nova combinação estética.",
                question_id: @enem_arts_question.id, score: 0, identifier: "E")

p "Created #{Choice.count} choices"
