/*
1 Approche orientée métier

La conception du modèle commence par les besoins analytiques du métier et non par la structure technique des bases transactionnelles. Les modèles sont construits pour répondre directement aux questions des décideurs.

3 Modélisation dimensionnelle

Kimball recommande l’utilisation de modèles dimensionnels, généralement sous forme de schémas en étoile. Ces modèles sont plus simples à interroger, plus performants et plus compréhensibles que des modèles relationnels fortement normalisés.

8 Simplicité des requêtes

Un bon modèle Kimball permet de répondre aux questions analytiques avec des requêtes simples utilisant des jointures directes entre la table de faits et les dimensions, sans logique complexe.
*/

/*
                    DimCustomer
                    (CustomerKey)
                         |
                         |
    DimDate              |              DimProduct
    (DateKey)            |              (ProductKey)
         \               |               /
          \              |              /
           \             |             /
            +------ FactOnlineOrder ------+
                    (OrderKey)
                    
                    - CustomerKey
                    - ProductKey
                    - DateKey
                    - GeographyKey
                    - DeliveryKey

                    - GrossOrderAmount
                    - DiscountAmount
                    - NetOrderAmount
                    - DeliveryCost
                    - ItemCount
                         |
                         |
                   DimGeography
                   (GeographyKey)

                         |
                         |
                    DimDelivery
                    (DeliveryKey)

*/