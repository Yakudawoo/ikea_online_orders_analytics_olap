/*
principe 4 KIMBALL
4 Définition explicite du grain

Chaque table de faits doit avoir un grain clairement défini. La granularité indique ce que représente une ligne de la table de faits et conditionne toutes les dimensions et tous les faits qui y sont associés.*/

/*Granularité : Une ligne par commande

--> Ce que je perds par rapport à un grain plus fin

(ex. : une ligne par ligne de commande)

Impossible d’analyser les produits individuellement

Impossible d’étudier les paniers (produits achetés ensemble)

--> Ce que je gagne par rapport à un grain moins fin

(ex. : une ligne par client)

- Conservation de l’historique temporel des commandes

- Possibilité de calculer :

    * la valeur moyenne des commandes

    * le chiffre d’affaires par période


une ligne par 
*/