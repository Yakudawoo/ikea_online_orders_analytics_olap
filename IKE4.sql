/*
4 Définition explicite du grain

Chaque table de faits doit avoir un grain clairement défini. Le grain indique ce que représente une ligne de la table de faits et conditionne toutes les dimensions et tous les faits qui y sont associés.

5 Tables de faits centrées sur des événements métier

Les tables de faits représentent des événements mesurables tels qu’une commande, une transaction ou une visite. Les faits doivent être numériques et cohérents avec le grain choisi.
*/

/*

GrossOrderAmount
Description : Montant total de la commande avant remise
Type : Additif
Justification : Peut être additionné sur toutes les dimensions (temps, pays, clients)

DiscountAmount
Description : Montant total des remises appliquées
Type : Additif
Justification : L’addition des remises donne le coût total des promotions

NetOrderAmount
Description : Montant final payé par le client
Type : Additif
Justification : Représente le chiffre d’affaires réel encaissé

DeliveryCost
Description : Coût de livraison de la commande
Type : Additif
Justification : Peut être additionné pour analyser les coûts logistiques

ItemCount
Description : Nombre d’articles dans la commande
Type : Additif
Justification : L’addition permet de calculer le volume total d’articles vendus
*/
