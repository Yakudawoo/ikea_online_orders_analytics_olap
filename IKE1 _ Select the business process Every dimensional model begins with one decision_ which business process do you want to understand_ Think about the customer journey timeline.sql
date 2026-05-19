/* Principes fondamentaux de Kimball

La méthodologie de Ralph Kimball repose sur une approche orientée métier pour la conception des entrepôts de données. Elle vise à faciliter l’analyse décisionnelle en privilégiant la simplicité, la performance et la compréhension par les utilisateurs.

1 Approche orientée métier

La conception du modèle commence par les besoins analytiques du métier et non par la structure technique des bases transactionnelles. Les modèles sont construits pour répondre directement aux questions des décideurs.

2 Séparation OLTP et OLAP

Les systèmes transactionnels servent à enregistrer les opérations en temps réel. Les systèmes analytiques sont dédiés à l’analyse historique et aux agrégations. Les modèles analytiques ne doivent pas impacter les performances des systèmes opérationnels.

3 Modélisation dimensionnelle

Kimball recommande l’utilisation de modèles dimensionnels, généralement sous forme de schémas en étoile. Ces modèles sont plus simples à interroger, plus performants et plus compréhensibles que des modèles relationnels fortement normalisés.

4 Définition explicite du grain

Chaque table de faits doit avoir un grain clairement défini. Le grain indique ce que représente une ligne de la table de faits et conditionne toutes les dimensions et tous les faits qui y sont associés.

5 Tables de faits centrées sur des événements métier

Les tables de faits représentent des événements mesurables tels qu’une commande, une transaction ou une visite. Les faits doivent être numériques et cohérents avec le grain choisi.

6 Dimensions descriptives et dénormalisées

Les dimensions contiennent les attributs descriptifs permettant d’analyser les faits. Elles sont volontairement dénormalisées afin de simplifier les requêtes et d’améliorer la lisibilité analytique.

7 Clés substituts

Kimball préconise l’utilisation de clés substituts dans les dimensions pour garantir la stabilité des relations et gérer l’évolution des données dans le temps indépendamment des clés métiers.

8 Simplicité des requêtes

Un bon modèle Kimball permet de répondre aux questions analytiques avec des requêtes simples utilisant des jointures directes entre la table de faits et les dimensions, sans logique complexe.

9 Gestion de l’historique

Les dimensions doivent être conçues pour gérer l’évolution des données dans le temps, notamment via des stratégies de Slowly Changing Dimensions lorsque cela est nécessaire.

10 Évolutivité du modèle

Le modèle doit pouvoir évoluer facilement pour intégrer de nouveaux besoins analytiques sans remise en cause de l’existant, notamment par l’ajout de nouvelles dimensions ou de nouveaux faits.*/