 
% ==============================================================================
% MODULE DE CONNAISSANCES : MALADIES FÉBRILES (GROUPE 2)
% Fichier : connaissances/maladies_febriles.pl
% ==============================================================================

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

% --- Insérez vos règles ci-dessous (ex: gr2_regle_001, gr2_regle_002, ...) ---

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

% --- Insérez vos examens de confirmation ci-dessous ---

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

% --- Insérez vos examens d'exclusion ci-dessous ---

