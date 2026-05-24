-- ====================================================================
-- ESERCIZI SQL - INTERROGARE E FILTRARE LE TABELLE
-- Studente: Aurora Manzo
-- ====================================================================

-- --------------------------------------------------------------------
-- Esercizio 1: Esplorazione e Filtri su DimProduct
-- --------------------------------------------------------------------

-- Punto 2 & 3: Selezione dei campi richiesti con alias parlanti 
-- e filtro per mostrare esclusivamente i prodotti finiti (FinishedGoodsFlag = 1).
SELECT 
    ProductKey AS ID_Prodotto, 
    ProductAlternateKey AS Codice_Modello, 
    EnglishProductName AS Nome_Prodotto, 
    Color AS Colore, 
    StandardCost AS Costo_Standard, 
    FinishedGoodsFlag AS Flag_Prodotto_Finito
FROM 
    DimProduct
WHERE 
    FinishedGoodsFlag = 1;


-- Punto 4 & 5: Filtro per prodotti il cui codice modello comincia con FR oppure BK.
-- Output: codice, modello, nome, costo standard, prezzo di listino e calcolo del Markup (ListPrice - StandardCost).
SELECT 
    ProductKey AS ID_Prodotto, 
    ProductAlternateKey AS Codice_Modello, 
    EnglishProductName AS Nome_Prodotto, 
    StandardCost AS Costo_Standard, 
    ListPrice AS Prezzo_Listino,
    (ListPrice - StandardCost) AS Markup
FROM 
    DimProduct
WHERE 
    (ProductAlternateKey LIKE 'FR%' OR ProductAlternateKey LIKE 'BK%')
    AND FinishedGoodsFlag = 1;


-- --------------------------------------------------------------------
-- Esercizio 2: Ulteriori Filtri e Analisi delle Vendite
-- --------------------------------------------------------------------

-- Punto 2: Elenco dei prodotti finiti il cui prezzo di listino è compreso tra 1000 e 2000.
SELECT 
    ProductKey AS ID_Prodotto,
    EnglishProductName AS Nome_Prodotto,
    ListPrice AS Prezzo_Listino
FROM 
    DimProduct
WHERE 
    FinishedGoodsFlag = 1 
    AND ListPrice BETWEEN 1000 AND 2000;


-- Punto 3 & 4: Elenco dei soli agenti commerciali dalla tabella degli impiegati (SalespersonFlag = 1).
SELECT 
    EmployeeKey AS ID_Impiegato, 
    FirstName AS Nome, 
    LastName AS Cognome, 
    Title AS Ruolo_Aziendale,
    SalespersonFlag AS Flag_Agente
FROM 
    DimEmployee
WHERE 
    SalespersonFlag = 1;


-- Punto 5: Elenco transazioni registrate dal 1 gennaio 2020 per i prodotti 597, 598, 477, 214.
-- Calcolo del profitto per ciascuna transazione (SalesAmount - TotalProductCost).
SELECT 
    SalesOrderNumber AS Numero_Ordine,
    SalesOrderLineNumber AS Linea_Ordine,
    ProductKey AS ID_Prodotto, 
    OrderDate AS Data_Ordine,
    SalesAmount AS Importo_Vendita, 
    TotalProductCost AS Costo_Totale_Prodotto,
    (SalesAmount - TotalProductCost) AS Profitto_Transazione
FROM 
    FactResellerSales
WHERE 
    OrderDate >= '2020-01-01' 
    AND ProductKey IN (597, 598, 477, 214);