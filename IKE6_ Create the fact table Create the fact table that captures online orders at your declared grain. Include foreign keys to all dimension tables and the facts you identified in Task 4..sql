/*
2 Séparation OLTP et OLAP

Les systèmes transactionnels servent à enregistrer les opérations en temps réel. Les systèmes analytiques sont dédiés à l’analyse historique et aux agrégations. Les modèles analytiques ne doivent pas impacter les performances des systèmes opérationnels.

3 Modélisation dimensionnelle

Kimball recommande l’utilisation de modèles dimensionnels, généralement sous forme de schémas en étoile. Ces modèles sont plus simples à interroger, plus performants et plus compréhensibles que des modèles relationnels fortement normalisés.
*/

CREATE TABLE IF NOT EXISTS ikea.FactOnlineOrder (
    OrderKey INT64,
/*
Les cles primaires et etrangeres sont definies conceptuellement.
BigQuery ne supporte pas leur enforcement physique
attention aux typages SQL vs BQ :  
int64, numeric, bool, string en BQ.

*/
    CustomerKey INT64,
    ProductKey INT64,
    DateKey INT64,
    GeographyKey INT64,
    DeliveryKey INT64,

    GrossOrderAmount NUMERIC,
    DiscountAmount NUMERIC,
    NetOrderAmount NUMERIC,
    DeliveryCost NUMERIC,
    ItemCount INT64
);
