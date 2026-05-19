/*
1 Cohérence du grain

Tous les faits (montants, coûts, nombre d’articles) décrivent une seule commande finalisée. Aucun fait ne viole le grain déclaré.

2 Simplicité des requêtes

Toutes les questions métier peuvent être répondues à l’aide de jointures simples entre la table de faits et les tables de dimensions. Aucune sous requête ni transformation complexe n’est nécessaire.

3 Dénormalisation

Les dimensions sont entièrement descriptives. Par exemple, le statut d’adhésion est stocké directement dans la table DimCustomer. Aucun schéma en flocon (snowflaking) n’est requis.

4 Intégrité référentielle

Les clés étrangères assurent que chaque ligne de la table de faits référence des lignes valides dans les tables de dimensions.

5 Limites du grain

Ce modèle ne permet pas de répondre à la question suivante

Quels produits individuels sont le plus souvent achetés ensemble

Pour répondre à ce type de question, un grain plus fin serait nécessaire, par exemple une table de faits au niveau de la ligne de commande, puisque dans ma table de faits je ne sais pas quels produits précis composent la commande, seulement qu’elle contient X articles...*/