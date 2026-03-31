*** Settings ***
Library     Browser
Resource    pages/commun.robot
Resource    pages/page_recherche.robot
Test Teardown    Fermer Le Navigateur

*** Test Cases ***
Le champ de recherche invite a saisir un nom d'entreprise
    Ouvrir Le Portail De Recherche Du Registre
    Le Champ De Recherche Devrait Inviter A Chercher Une Entreprise

Le portail est disponible en francais par defaut
    Ouvrir Le Portail De Recherche Du Registre
    La Langue Francaise Devrait Etre Selectionnee Par Defaut

Le terme recherche est mis en evidence dans les resultats
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par Nom    Rolex
    Les Resultats Devraient Mettre En Evidence Le Terme Recherche

Le nombre total de resultats est affiche apres une recherche
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par Nom    Rolex
    Le Nombre Total De Resultats Devrait Etre Affiche

La fiche detaillee d'une entreprise s'affiche au clic sur un resultat
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par Nom    Rolex
    La Fiche D'Une Entreprise Devrait S'Afficher Au Clic

Le portail propose quatre langues de consultation
    Ouvrir Le Portail De Recherche Du Registre
    Le Portail Devrait Proposer Quatre Langues

Cinq filtres de recherche complementaires sont disponibles
    Ouvrir Le Portail De Recherche Du Registre
    Cinq Filtres De Recherche Devraient Etre Disponibles

Les resultats affichent le siege et la nature juridique de chaque entreprise
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par Nom    Rolex
    Les Colonnes De Resultats Devraient Etre Triables

La fiche detaillee affiche le numero IDE de l'entreprise
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par Nom    Rolex
    La Fiche Devrait Afficher Le Numero IDE

Des suggestions apparaissent pendant la saisie d'un nom
    Ouvrir Le Portail De Recherche Du Registre
    Saisir Un Terme De Recherche    Rol
    Des Suggestions Devraient Apparaitre Pendant La Saisie

Une entreprise peut etre trouvee par son numero IDE
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par IDE    CHE-105.962.823

Le filtre entreprises radiees est disponible
    Ouvrir Le Portail De Recherche Du Registre
    Le Filtre Entreprises Radiees Devrait Etre Disponible

Le bouton filtres permet d'affiner la recherche
    Ouvrir Le Portail De Recherche Du Registre
    Le Bouton Filtres Devrait Etre Present

Les options de recherche elargie sont decochees par defaut
    Ouvrir Le Portail De Recherche Du Registre
    Les Options Aussi Dans Devraient Etre Decochees Par Defaut

Les boutons imprimer et exporter sont disponibles apres une recherche
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par Nom    Rolex
    Le Bouton Imprimer Devrait Etre Visible
    Le Bouton Exporter Devrait Etre Visible

Les resultats sont tries par raison sociale par defaut
    Ouvrir Le Portail De Recherche Du Registre
    Rechercher Une Entreprise Par Nom    Rolex
    Les Resultats Devraient Etre Tries Par Raison Sociale Par Defaut
