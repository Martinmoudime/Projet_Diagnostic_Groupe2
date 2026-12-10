:- encoding(utf8).
% ==============================================================================
% MODULE DE CONNAISSANCES : MALADIES FÉBRILES (GROUPE 2)
% Fichier : connaissances/maladies_febriles.pl
% ==============================================================================
% Prototype pédagogique : ne remplace pas un avis médical. Les règles doivent
% être validées par un professionnel de santé avant tout usage réel.

% ==============================================================================
% SECTION 1 : RÈGLES DIAGNOSTIQUES
% ==============================================================================
% Format : regle(IdRegle, Hypothese, Antecedents, Score, Source).
%
% Explications des arguments :
%  - IdRegle     : Identifiant unique commençant par gr2_ (ex: gr2_regle_001)
%  - Hypothese   : Atome de la maladie en minuscules (ex: paludisme)
%  - Antecedents : Liste des symptômes [symptome_1, symptome_2, ...]
%  - Score       : Facteur de certitude entre 0.0 et 1.0
%  - Source      : Référence médicale entre simples quotes '...'
% ------------------------------------------------------------------------------
% Les scores sont des poids heuristiques (score sur 5 du dossier, divisé par 5).
% Ce ne sont pas des probabilités médicales.
% La mention URGENCE signale une orientation médicale urgente.
% ------------------------------------------------------------------------------

% --- Paludisme ----------------------------------------------------------------

% PAL-01
regle(gr2_regle_001, paludisme,
      [fievre, frissons, cephalees, sueurs],
      0.8, 'OMS - Fiche paludisme : https://www.who.int/news-room/fact-sheets/detail/malaria').

% PAL-02
regle(gr2_regle_002, paludisme,
      [fievre, fatigue_intense, douleurs_musculaires, nausees],
      0.6, 'OMS - Fiche paludisme : https://www.who.int/news-room/fact-sheets/detail/malaria').

% PAL-03 : paludisme grave suspecté (URGENCE)
regle(gr2_regle_003, paludisme,
      [fievre, vomissements, troubles_conscience],
      1.0, 'OMS - Directives paludisme : https://www.who.int/teams/global-malaria-programme/guidelines-for-malaria').

% PAL-04 : paludisme avec anémie possible
regle(gr2_regle_004, paludisme,
      [fievre, paleur, fatigue_intense, essoufflement],
      0.8, 'OMS - Directives paludisme : https://www.who.int/teams/global-malaria-programme/guidelines-for-malaria').

% --- Dengue -------------------------------------------------------------------

% DEN-01
regle(gr2_regle_005, dengue,
      [fievre_elevee, cephalees_intenses, douleurs_retro_orbitaires, douleurs_musculaires],
      1.0, 'OMS - Fiche dengue : https://www.who.int/news-room/fact-sheets/detail/dengue-and-severe-dengue').

% DEN-02
regle(gr2_regle_006, dengue,
      [fievre, eruption_cutanee, douleurs_articulaires, nausees],
      0.8, 'OMS - Fiche dengue : https://www.who.int/news-room/fact-sheets/detail/dengue-and-severe-dengue').

% DEN-03 : dengue sévère suspectée (URGENCE)
regle(gr2_regle_007, dengue,
      [fievre, douleurs_abdominales_intenses, vomissements_persistants, saignements],
      1.0, 'OMS - Fiche dengue : https://www.who.int/news-room/fact-sheets/detail/dengue-and-severe-dengue').

% DEN-04 : renforce l hypothèse (résultats de NFS)
regle(gr2_regle_008, dengue,
      [fievre, fatigue_intense, leucopenie, thrombopenie],
      0.8, 'CDC - Dengue, guide de diagnostic : https://www.cdc.gov/dengue/hcp/diagnosis-testing/index.html').

% --- Fièvre typhoïde ----------------------------------------------------------

% TYP-01
regle(gr2_regle_009, fievre_typhoide,
      [fievre_prolongee, cephalees, fatigue, perte_appetit],
      0.8, 'OMS - Fiche typhoïde : https://www.who.int/news-room/fact-sheets/detail/typhoid').

% TYP-02
regle(gr2_regle_010, fievre_typhoide,
      [fievre, douleurs_abdominales, constipation, nausees],
      0.8, 'OMS - Fiche typhoïde : https://www.who.int/news-room/fact-sheets/detail/typhoid').

% TYP-03
regle(gr2_regle_011, fievre_typhoide,
      [fievre_prolongee, diarrhee, vomissements, douleurs_abdominales],
      0.6, 'OMS - Fiche typhoïde : https://www.who.int/news-room/fact-sheets/detail/typhoid').

% TYP-04
regle(gr2_regle_012, fievre_typhoide,
      [fievre, eruption_cutanee, fatigue, douleurs_abdominales],
      0.6, 'CDC - Typhoïde, guide clinique : https://www.cdc.gov/typhoid-fever/hcp/clinical-guidance/index.html').

% --- Fièvre jaune -------------------------------------------------------------

% JAU-01
regle(gr2_regle_013, fievre_jaune,
      [fievre, cephalees, douleurs_musculaires, frissons],
      0.6, 'OMS - Fiche fièvre jaune : https://www.who.int/news-room/fact-sheets/detail/yellow-fever').

% JAU-02 : atteinte hépatique possible (URGENCE)
regle(gr2_regle_014, fievre_jaune,
      [fievre, jaunisse, urines_foncees, douleurs_abdominales],
      1.0, 'OMS - Fiche fièvre jaune : https://www.who.int/news-room/fact-sheets/detail/yellow-fever').

% JAU-03 : fièvre jaune sévère suspectée (URGENCE)
regle(gr2_regle_015, fievre_jaune,
      [fievre, vomissements, saignements, faiblesse_intense],
      1.0, 'OMS - Fiche fièvre jaune : https://www.who.int/news-room/fact-sheets/detail/yellow-fever').

% JAU-04
regle(gr2_regle_016, fievre_jaune,
      [fievre, nausees, perte_appetit, douleurs_dorsales],
      0.6, 'OMS - Fiche fièvre jaune : https://www.who.int/news-room/fact-sheets/detail/yellow-fever').

% --- Méningite ----------------------------------------------------------------

% MEN-01 : forte suspicion (URGENCE)
regle(gr2_regle_017, meningite,
      [fievre, cephalees_intenses, raideur_nuque, vomissements],
      1.0, 'OMS - Fiche méningite : https://www.who.int/news-room/fact-sheets/detail/meningitis').

% MEN-02 (URGENCE)
regle(gr2_regle_018, meningite,
      [fievre, raideur_nuque, photophobie, cephalees],
      1.0, 'OMS - Fiche méningite : https://www.who.int/news-room/fact-sheets/detail/meningitis').

% MEN-03 : atteinte neurologique possible (URGENCE)
regle(gr2_regle_019, meningite,
      [fievre, confusion, somnolence, cephalees],
      1.0, 'OMS - Recommandations méningite : https://www.who.int/publications/i/item/9789240108042').

% MEN-04 : méningite sévère suspectée (URGENCE)
regle(gr2_regle_020, meningite,
      [fievre, convulsions, raideur_nuque, vomissements],
      1.0, 'OMS - Recommandations méningite : https://www.who.int/publications/i/item/9789240108042').

% ==============================================================================
% SECTION 2 : EXAMENS DE CONFIRMATION
% ==============================================================================
% Format : examen_confirmation(Hypothese, Examen, Source).
%
% Explications des arguments :
%  - Hypothese : Atome de la maladie retenue
%  - Examen    : Atome de l'examen qui confirme la maladie
%  - Source    : Référence médicale entre simples quotes '...'
% ------------------------------------------------------------------------------
% Un résultat positif n exclut pas une co-infection.
% ------------------------------------------------------------------------------

examen_confirmation(paludisme, tdr_paludisme,
    'CDC - Diagnostic du paludisme : https://www.cdc.gov/malaria/hcp/clinical-guidance/evaluation-and-diagnosis.html').
examen_confirmation(paludisme, goutte_epaisse,
    'CDC - Diagnostic du paludisme : https://www.cdc.gov/malaria/hcp/clinical-guidance/evaluation-and-diagnosis.html').
examen_confirmation(paludisme, frottis_sanguin,
    'CDC - Diagnostic du paludisme : https://www.cdc.gov/malaria/hcp/clinical-guidance/evaluation-and-diagnosis.html').

examen_confirmation(dengue, test_ns1,
    'CDC - Dengue, diagnostic : https://www.cdc.gov/Dengue/healthcare-providers/diagnosis.html').
examen_confirmation(dengue, rt_pcr_dengue,
    'CDC - Dengue, diagnostic : https://www.cdc.gov/Dengue/healthcare-providers/diagnosis.html').

examen_confirmation(fievre_typhoide, hemoculture,
    'CDC - Typhoïde, guide clinique : https://www.cdc.gov/typhoid-fever/hcp/clinical-guidance/index.html').
% Coproculture : à interpréter avec prudence (porteurs chroniques possibles).
examen_confirmation(fievre_typhoide, coproculture,
    'CDC - Typhoïde, guide clinique : https://www.cdc.gov/typhoid-fever/hcp/clinical-guidance/index.html').

% RT-PCR : tenir compte d une vaccination récente contre la fièvre jaune.
examen_confirmation(fievre_jaune, rt_pcr_fievre_jaune,
    'CDC - Fièvre jaune, définition de cas : https://ndc.services.cdc.gov/case-definitions/yellow-fever-2019').

examen_confirmation(meningite, culture_lcr,
    'OMS - Recommandations méningite : https://www.ncbi.nlm.nih.gov/books/NBK614846/').
examen_confirmation(meningite, pcr_lcr,
    'OMS - Recommandations méningite : https://www.ncbi.nlm.nih.gov/books/NBK614846/').
examen_confirmation(meningite, coloration_gram,
    'OMS - Recommandations méningite : https://www.ncbi.nlm.nih.gov/books/NBK614846/').

% ==============================================================================
% SECTION 3 : EXAMENS D'EXCLUSION
% ==============================================================================
% Format : examen_exclusion(Hypothese, Examen, Source).
%
% Explications des arguments :
%  - Hypothese : Atome de la maladie retenue
%  - Examen    : Atome de l'examen qui écarte la maladie (si négatif)
%  - Source    : Référence médicale entre simples quotes '...'
% ------------------------------------------------------------------------------
% On ne déclare ici que les résultats négatifs qui permettent réellement
% d écarter la maladie. Un TDR, un NS1 ou une RT-PCR négatifs ne suffisent pas.
% ------------------------------------------------------------------------------

% Trois examens microscopiques négatifs, espacés de 12 à 24 heures.
examen_exclusion(paludisme, goutte_epaisse_repetee,
    'CDC - Tests du paludisme : https://www.cdc.gov/malaria/hcp/diagnosis-testing').

% IgM négatives sur un prélèvement fait plus de 7 jours après le début.
examen_exclusion(dengue, serologie_igm_tardive,
    'CDC - Sérologie de la dengue : https://www.cdc.gov/dengue/hcp/diagnosis-testing/serologic-tests-for-dengue-virus.html').

% Fièvre typhoïde : aucun examen d exclusion fiable (une hémoculture négative
% ne l écarte pas).
% Fièvre jaune : une RT-PCR négative ne l écarte pas ; sérologie à discuter
% avec un professionnel de santé.
% Méningite : un LCR normal est possible si la ponction est très précoce ;
% elle ne doit donc pas être écartée automatiquement.
