// Fotos dos textos do aluno, todas do Wikimedia Commons. Cada uma tem o nome
// que aparece na legenda, o local (como dado na página do arquivo), o autor,
// o ano e a licença, conferidos nos metadados do Commons (imagens-candidatas.md),
// e a página de onde veio. Os arquivos, recortados e reduzidos, estão em
// figuras/fotos/ (scripts/recortar-fotos.py).
//
// O bugio-ruivo foi fotografado no "distrito de Passo do Verde", segundo a
// descrição; o município não é dito. A bromélia e a araponga não têm local.

#let commons(arquivo) = "https://commons.wikimedia.org/wiki/File:" + arquivo

#let fotos = (
  // Paisagens
  campo-ibirapuita: (nome: [Campo nativo], local: [APA do Ibirapuitã (RS)], autor: [Roberta Farenzena], ano: 2019, licenca: [CC BY-SA 4.0], pagina: commons("Área_de_Proteção_Ambiental_Ibirapuitã_por_Roberta_Farenzena_(02).jpg")),
  coxilhas: (nome: [Coxilhas com campos e matas], local: [Morro Redondo (RS)], autor: [Scheridon], ano: 2007, licenca: [CC BY-SA 3.0], pagina: commons("Coxilhas.jpg")),
  banhado: (nome: [Rio Gravataí no Banhado Grande], local: [APA do Banhado Grande (RS)], autor: [Thiagodps], ano: 2013, licenca: [CC BY-SA 4.0], pagina: commons("Banhado,_Rio_Gravataí.jpg")),
  itapua: (nome: [Vista do morro do Pontal de Itapuã], local: [Parque Estadual de Itapuã, Viamão (RS)], autor: [André Ganzarolli Martins], ano: 2017, licenca: [CC BY 4.0], pagina: commons("Panoramica_do_Parque_Estadual_de_Itapuã,_tirada_do_morro_do_Pontal_de_Itapuã_2.jpg")),
  guaiba: (nome: [Entrada do Guaíba, entre Barra do Ribeiro e Viamão], local: [Parque Estadual de Itapuã (RS)], autor: [André Ganzarolli Martins], ano: 2017, licenca: [CC BY 4.0], pagina: commons("Entrada_do_Rio_Guaíba_no_Parque_Estadual_de_Itapuã._De_um_lado_Barra_do_Ribeiro_e_outro_Viamão.jpg")),
  epifitas: (nome: [Epífitas sobre o tronco de uma árvore], local: [Serra dos Órgãos (RJ)], autor: [Mateus Figueiredo], ano: 2017, licenca: [CC BY-SA 4.0], pagina: commons("Epifitismo_e_parasitismo_(1353).jpg")),
  // Animais
  ema: (nome: [ema], local: [Pantanal], autor: [Charles J. Sharp], ano: 2015, licenca: [CC BY-SA 4.0], pagina: commons("Greater_rhea_(Rhea_americana).JPG")),
  seriema: (nome: [seriema], local: [Paraíba], autor: [Rhalah], ano: 2017, licenca: [CC0], pagina: commons("Cariama_cristata-seriema-01.jpg")),
  quero-quero: (nome: [quero-quero], local: [Pantanal], autor: [Charles J. Sharp], ano: 2015, licenca: [CC BY-SA 4.0], pagina: commons("Southern_lapwing_(Vanellus_chilenis_lampronotus).JPG")),
  joao-de-barro: (nome: [joão-de-barro], local: [Colonia (Uruguai)], autor: [Charles J. Sharp], ano: 2025, licenca: [CC BY-SA 4.0], pagina: commons("Rufous_hornero_(Furnarius_rufus)_at_nest_Colonia.jpg")),
  tatu: (nome: [tatu], local: [Uruguai], autor: [Enrique González], ano: 2020, licenca: [CC BY 4.0], pagina: commons("Tatu_(dasypus_novemcinctus),_Uruguay,_2020.jpg")),
  veado-campeiro: (nome: [veado-campeiro], local: [Rocha (Uruguai)], autor: [Fedaro], ano: 2015, licenca: [CC BY-SA 4.0], pagina: commons("Venado-Campo-UY-Ozotoceros_bezoarticus.jpg")),
  graxaim: (nome: [graxaim], local: [RS], autor: [Cláudio Dias Timm], ano: 2010, licenca: [CC BY-SA 2.0], pagina: commons("Lycalopex_gymnocercus.jpg")),
  capivara: (nome: [capivara], local: [Banhado do Taim (RS)], autor: [Paulo Hopper], ano: 2018, licenca: [CC BY-SA 4.0], pagina: commons("Capivara_no_Taim.jpg")),
  bugio-ruivo: (nome: [bugio-ruivo], local: [Passo do Verde], autor: [Arlei Antunes], ano: 2019, licenca: [CC BY-SA 4.0], pagina: commons("Bugio-ruivo_(Alouatta_Guariba_Clamitans).jpg")),
  onca-parda: (nome: [onça-parda], local: [Chile], autor: [Charles J. Sharp], ano: 2025, licenca: [CC BY-SA 4.0], pagina: commons("Puma_(Puma_concolor_concolor)_female_Leona_Amarga.jpg")),
  carcara: (nome: [carcará], local: [Pantanal], autor: [Charles J. Sharp], ano: 2015, licenca: [CC BY-SA 4.0], pagina: commons("Southern_crested_caracara_(Caracara_plancus).JPG")),
  teiu: (nome: [teiú], local: [Treinta y Tres (Uruguai)], autor: [Kristof Zyskowski e Yulia Bereshpolova], ano: 2005, licenca: [CC BY 2.0], pagina: commons("Teiidae-_Salvator_merianae_(Argentine_Black-and-white_Tegu).jpg")),
  jaguatirica: (nome: [jaguatirica], local: [Parque Estadual do Rio Doce (MG)], autor: [Richard Hatakeyama], ano: 2014, licenca: [CC BY-SA 4.0], pagina: commons("Ocelot_(Leopardus_pardalis)_at_the_Rio_Doce_state_park_001.png")),
  quati: (nome: [quati], local: [Uruguai], autor: [Enrique González], ano: 2023, licenca: [CC BY-SA 4.0], pagina: commons("Coati_(Nasua_nasua)._Uruguay,_2023.jpg")),
  tucano: (nome: [tucano-de-bico-verde], local: [Santa Maria (RS)], autor: [Frank Thomas Sautter], ano: 2025, licenca: [CC0], pagina: commons("Ramphastos_dicolorus_-_Frank_Thomas_Sautter_-_537226741.jpeg")),
  jacutinga: (nome: [jacutinga], local: [Argentina], autor: [Diego Carús], ano: 2024, licenca: [CC0], pagina: commons("Pipile_jacutinga_429724142.jpg")),
  araponga: (nome: [araponga], local: [local não informado], autor: [Bcmyrtlau], ano: 2016, licenca: [CC BY-SA 4.0], pagina: commons("Procnias_nudicollis_,_araponga_,_floresta.jpg")),
  // Plantas
  corticeira: (nome: [corticeira], local: [Buenos Aires (Argentina)], autor: [Pablo Bombín], ano: 2020, licenca: [CC0], pagina: commons("Erythrina_crista-galli_104709049.jpg")),
  butia: (nome: [butiazal], local: [Rocha (Uruguai)], autor: [Rafael Tosi], ano: 2022, licenca: [CC BY 4.0], pagina: commons("Butia_odorata_253485524.jpg")),
  maria-mole: (nome: [maria-mole], local: [entre São Miguel e São Borja (RS)], autor: [Valerio Pillar], ano: 2005, licenca: [CC BY-SA 2.0], pagina: commons("Senecio_brasiliensis_3248.jpg")),
  gravata: (nome: [gravatá], local: [Bagé (RS)], autor: [Gabriel Collares], ano: 2025, licenca: [CC BY 4.0], pagina: commons("Caraguatá_(do_tupi_karagûatá),_Eryngium_horridum.jpg")),
  tuna: (nome: [tuna], local: [RS], autor: [Valerio Pillar], ano: 2007, licenca: [CC BY-SA 2.0], pagina: commons("Opuntia_elata_(410645786).jpg")),
  trevo: (nome: [trevo], local: [Uruguai], autor: [Andrés González], ano: 2009, licenca: [CC BY-SA 4.0], pagina: commons("Trifolium_polymorphum_var._polymorphum.jpg")),
  araucaria: (nome: [araucária], local: [São Francisco de Paula (RS)], autor: [Éliocentrismo], ano: 2026, licenca: [CC BY-SA 4.0], pagina: commons("Araucária-FLONA_de_São_Francisco_de_Paula-Éliocentrismo(001).jpg")),
  bromelia: (nome: [bromélias], local: [local não informado], autor: [Amanda Salviano], ano: 2017, licenca: [CC BY-SA 4.0], pagina: commons("Bromélia_Vriesea_procera.jpg")),
  ipe-roxo: (nome: [ipê-roxo], local: [Bagé (RS)], autor: [Bageense], ano: 2025, licenca: [CC BY 4.0], pagina: commons("Ipê-roxo_(do_tupi_'ypé),_Handroanthus_heptaphyllus_05.jpg")),
  camboata-vermelho: (nome: [camboatá-vermelho], local: [Rivera (Uruguai)], autor: [Roderick Cameron], ano: 2024, licenca: [CC BY 4.0], pagina: commons("Cupania_vernalis_361858630.jpg")),
  camboata-branco: (nome: [camboatá-branco], local: [Uruguai], autor: [Carol Fontes], ano: 2024, licenca: [CC0], pagina: commons("Matayba_elaeagnoides_439414694.jpg")),
  figueira: (nome: [figueira], local: [Imigrante (RS)], autor: [Cristian Zerwes], ano: 2012, licenca: [CC BY-SA 3.0], pagina: commons("Figueira_(Ficus_cestrifolia)_gigante_(circunferência_de_16,8_m_e_altura_de_22_m)_no_Morro_da_Linh_Ernesto_Alves,_Imigrante-RS._-_panoramio.jpg")),
  araca: (nome: [araçá], local: [Bagé (RS)], autor: [Gabriel Collares], ano: 2025, licenca: [CC BY 4.0], pagina: commons("Araçá-rosa_(do_tupi_arasá)_02.jpg")),
  guajuvira: (nome: [guajuvira], local: [Bagé (RS)], autor: [O Tupinólogo], ano: 2026, licenca: [CC BY 4.0], pagina: commons("Guajuvira_(nome_do_tupi,_de_étimo_indeterminado),_Cordia_americana,_em_Bagé,_RS,_Brasil.jpg")),
  sucara: (nome: [sucará], local: [Artigas (Uruguai)], autor: [Andrés González], ano: 2011, licenca: [CC BY-SA 4.0], pagina: commons("Gleditsia_amorphoides.jpg")),
  cambara: (nome: [cambará], local: [Tacuarembó (Uruguai)], autor: [Andrés González], ano: 2012, licenca: [CC BY-SA 4.0], pagina: commons("Moquiniastrum_polymorphum_ssp._ceanothifolium.jpg")),
  cauna: (nome: [caúna], local: [Rivera (Uruguai)], autor: [Andrés González], ano: 2013, licenca: [CC BY-SA 3.0], pagina: commons("Ilex_dumosa-_Rivera,_Ladera_rocosa_al_Este_del_Cerro_Buena_Vista.jpg")),
)
