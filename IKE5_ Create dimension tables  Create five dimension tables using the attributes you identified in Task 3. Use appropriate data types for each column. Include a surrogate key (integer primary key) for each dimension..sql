/*
Une clé de substitut est une clé technique interne au data warehouse, sans signification métier, utilisée pour relier la table de faits aux tables de dimensions.
6 Dimensions descriptives et dénormalisées

Les dimensions contiennent les attributs descriptifs permettant d’analyser les faits. Elles sont volontairement dénormalisées afin de simplifier les requêtes et d’améliorer la lisibilité analytique.

7 Clés substituts

Kimball préconise l’utilisation de clés substituts dans les dimensions pour garantir la stabilité des relations et gérer l’évolution des données dans le temps indépendamment des clés métiers.
*/

-- DimCustomer
CREATE TABLE if not exists ikea.DimCustomer  (
    CustomerKey INT64,
    CustomerID STRING,
    MembershipStatus STRING,
    AccountAgeYears INT64,
    CustomerSegment STRING,
    RegistrationCountry STRING
);


-- DimProduct
CREATE TABLE if not exists ikea.DimProduct (
    ProductKey INT64,
    ProductSKU STRING,
    ProductName STRING,
    Category STRING,
    Subcategory STRING,
    PriceRange STRING
);


-- DimDate
CREATE TABLE if not exists ikea.DimDate (
    DateKey INT64,
    FullDate DATE,
    DayOfWeek STRING,
    Month INT64,
    Quarter INT64,
    Year INT64,
    IsPromotionalPeriod BOOL,
    IsWeekend BOOL
);


-- DimGeography
CREATE TABLE if not exists ikea.DimGeography (
    GeographyKey INT64,
    Country STRING,
    Region STRING,
    City STRING,
    PostalCode STRING,
    MarketTier STRING
);


-- DimDelivery
CREATE TABLE if not exists ikea.DimDelivery (
    DeliveryKey INT64,
    DeliveryMethod STRING,
    DeliverySpeed STRING,
    DeliveryCostCategory STRING
);

