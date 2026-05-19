/*
6 Dimensions descriptives et dénormalisées

Les dimensions contiennent les attributs descriptifs permettant d’analyser les faits. Elles sont volontairement dénormalisées afin de simplifier les requêtes et d’améliorer la lisibilité analytique.*/

/*
----------------------------------------> DimCustomer — Qui a passé la commande ?

Exemples d’attributs attendus :
CustomerKEY clé substitut
CustomerID clé naturelle

MembershipStatus (IKEA Family / Regular)

AccountAgeYears

CustomerSegment (New / Returning / Loyal)

RegistrationCountry

----------------------------------------> DimProduct — Qu’a acheté le client ?

Exemples d’attributs attendus :
ProductKEY clé substitut

ProductSKU clé naturelle

ProductName

Category

Subcategory

PriceRange

                                                        ---> DimDate — Quand la commande a-t-elle été passée ?

Exemples d’attributs attendus :
DAteKey
FullDate

DayOfWeek

Month

Quarter

Year

IsPromotionalPeriod

IsWeekend

---------------------------------------> DimGeography — Où se situe le client / la commande ?

Exemples d’attributs attendus :
GeographKEY

Country

Region

City

PostalCode

MarketTier

----------------------------------------> DimDelivery — Comment la commande est-elle livrée ?

Exemples d’attributs attendus :
DeliveryKEY

DeliveryMethod

DeliverySpeed

DeliveryCostCategory*/