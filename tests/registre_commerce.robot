*** Settings ***
Library     Browser
Resource    pages/commun.robot
Resource    pages/page_essentiel.robot
Resource    pages/page_donnees_libre_acces.robot
Resource    pages/page_lexique.robot
Test Teardown    Fermer Le Navigateur

*** Test Cases ***
Le logo du site renvoie vers la page d'accueil
    Ouvrir La Page Essentiel Du Registre
    Le Logo Devrait Renvoyer Vers La Page D'Accueil

Le fil d'ariane affiche les 4 niveaux de navigation
    Ouvrir La Page Essentiel Du Registre
    Le Fil D'Ariane Devrait Afficher Le Chemin Complet

Le sommaire est organise en deux colonnes
    Ouvrir La Page Essentiel Du Registre
    Le Sommaire Devrait Presenter Deux Colonnes De Navigation

Un bouton permet d'acceder au registre en ligne
    Ouvrir La Page Essentiel Du Registre
    Un Lien Devrait Permettre D'Acceder Au Registre En Ligne

La page donnees en libre acces affiche le bon titre
    Ouvrir La Page Des Donnees En Libre Acces
    Le Titre Devrait Indiquer La Consultation Des Donnees

Un lien vers la consultation en ligne est disponible
    Ouvrir La Page Des Donnees En Libre Acces
    Un Lien Vers Le Registre En Ligne Devrait Etre Present

La section voir aussi propose des demarches complementaires
    Ouvrir La Page Des Donnees En Libre Acces
    La Section Voir Aussi Devrait Etre Visible

Le lexique classe les definitions par ordre alphabetique
    Ouvrir La Page Du Lexique
    Les Definitions Devraient Etre Classees Par Ordre Alphabetique

Chaque terme du lexique peut etre consulte individuellement
    Ouvrir La Page Du Lexique
    Les Termes Devraient Etre Consultables Individuellement

Un formulaire de satisfaction est propose au citoyen
    Ouvrir La Page Du Lexique
    Un Formulaire De Satisfaction Devrait Etre Propose
