# *Pac-Man* en JavaFX

### Chef de projet : Babahamou Malik

## Description

Ce projet fournit une implémentation de base du jeu *Pac-Man* en *JavaFX*.
Pour pouvoir développer votre propre implémentation de ce projet, vous devez
en créer une **divergence** en cliquant sur le bouton `Fork` en haut à droite
de cette page.

Lorsque ce sera fait, vous pourrez inviter les membres de votre groupe en tant
que *Developer* pour vous permettre de travailler ensemble sur ce projet.

## Consignes

Vous pouvez retrouver ci-dessous les liens vers les sujets de TP vous guidant
dans le développement de votre projet :

- [Lancement du projet](https://gitlab.univ-artois.fr/enseignements-rwa/modules/but-2/r3-04/tp/-/tree/main/tp/TP03)
- [Des patrons de conception dans *Pac-Man* (1)](https://gitlab.univ-artois.fr/enseignements-rwa/modules/but-2/r3-04/tp/-/tree/main/tp/TP04)
- [Des patrons de conception dans *Pac-Man* (2)](https://gitlab.univ-artois.fr/enseignements-rwa/modules/but-2/r3-04/tp/-/tree/main/tp/TP05)
- [Des patrons de conception dans *Pac-Man* (3)](https://gitlab.univ-artois.fr/enseignements-rwa/modules/but-2/r3-04/tp/-/tree/main/tp/TP06)
- [Bonnes pratiques de la POO dans le projet *Pac-Man*](https://gitlab.univ-artois.fr/enseignements-rwa/modules/but-2/r3-04/tp/-/tree/main/tp/TP07)

## Diagramme de classes

```plantuml
hide empty members

title Diagramme de classe – Pacman 

skinparam packageStyle rectangle
skinparam hyperlinkColor blue
skinparam defaultTextAlignment center

package "pacman" {

    class PacmanApplication {
    }

    class PacmanGame {
    }

    package "controller" as controller_pkg {
        class "Controller" as CTRL_LINK [[diagrammes/classes/controller.puml]]
    }

    package "model" as model_pkg {
        class "Model" as MODEL_LINK [[diagrammes/classes/model.puml]]
    }

    package "view" as view_pkg {
        class "View" as VIEW_LINK [[diagrammes/classes/view.puml]]
    }

}

PacmanApplication --> PacmanGame : démarre

PacmanGame --> controller_pkg : utilise
PacmanGame --> model_pkg : utilise
PacmanGame --> view_pkg : utilise
```

## Tâches réalisées

### Jalon n°1 - TP n°3

| Fonctionnalité                             | Terminée ? | Auteur(s) |
| ------------------------------------------ |------------|-----------|
| Gestion des collisions spécifiques         | Oui        | 4 membres |
| Représentation des pac-gommes              | Oui        | membre 1  |
| Représentation de Pac-Man                  | Oui        | membre 2  |
| Intégration de Pac-Man dans la partie      | Oui        | membre 2  |
| Représentation des fantômes                | Oui        | membre 3  |
| Intégration des fantômes dans la partie    | Oui        | membre 3  |
| Création de la carte du jeu                | Oui        | membre 4  |
| Ajout des pac-gommes sur la carte          | Oui        | membre 4  |

### Jalon n°2 - TP n°4

| Fonctionnalité                             | Patron de Conception ?     | Terminée ? | Auteur(s)           |
| ------------------------------------------ |----------------------------|------------|---------------------|
| Variantes de génération de labyrinthe      | Patron Stratégie(strategy) | Oui        | membre 4 & membre 2 |
| Complétion d'un labyrinthe existant        | Decorator                  | Oui        | membre 4            |
| Variantes de déplacement pour les fantômes | Patron Stratégie(strategy) | Oui        | membre 3 & membre 4 |

### Jalon n°3 - TP n°5

| Fonctionnalité                             | Patron de Conception ? | Terminée ? | Auteur(s) |
| ------------------------------------------ |------------------------|------------|-----------|
| Pac-Man vulnérable                         | l'état (state)         | oui        | Membre 1  |
| Pac-Man invulnérable                       | l'état (state)         | oui        | Membre 1  |
| Fantômes vulnérables                       | l'état (state)         | oui        | Membre 1  |
| Fantômes fuyants                           | Stratégie              | oui        | Membre 3  |
| Fantômes presque invulnérables             | l'état (state)         | oui        | Membre 1  |
| Fantômes invulnérables                     | l'état (state)         | oui        | Membre 1  |
| Réutilisation des fantômes existants       | Aucun                  | oui        | Membre 4  |
| Ajout des méga-gommes                      | Aucun                  | oui        | Membre 1  |

### Jalon n°4 - TP n°6

| Fonctionnalité                                       | Patron de Conception ? | Terminée ? | Auteur(s)  |
|------------------------------------------------------|------------------------|------------|------------|
| Définition d'un seul `SpriteStore`                   | Singleton              | oui        | Membre 4   |
| Définition d'une seule instance quand c'est possible | Singleton              | oui        | Membre 4   |
| Ajout des bonus de vitesse sur Pac-Man               | Decorator              | oui        | Membre 1   |
| Ajout des bonus de vitesse sur les fantômes          |                        |            |            |
| Ajout des bonus de score                             |                        |            |            |
| Ajout des bonus multiples                            |                        |            |            |
| Gestion des différents niveaux                       | Strategy               | oui        | Membre 3+4 |


### Jalon n°5 - TP n°7

| Fonctionnalité                             | Patron de Conception ? | Terminée ? | Auteur(s) |
| ------------------------------------------ |------------------------|------------|-----------|
| Correction des avertissements              | Aucun                  | oui        | Membre 1  |
| Correction des défauts sur *SonarQube*     | Aucun                  | oui        | Membre 1  |
| Rangement des classes en paquetages        |                        |            |           |
| Modularisation du projet                   |                        |            |           |
