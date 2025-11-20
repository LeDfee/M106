/* Aufgabe 1
SELECT * FROM Typ;
SELECT * FROM Marke;
SELECT * FROM Bike;
*/

/* Aufgabe 2
SELECT b.BikeId, m.Bez AS Marke, b.Bez AS Bike, b.Preis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
WHERE m.Bez = 'Flyer';
*/

/* Aufgabe 3
SELECT b.Bez AS Bike, b.Preis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
JOIN Typ t ON b.fk_TypId = t.TypId
WHERE m.Bez = 'Scott'
  AND t.Bez = 'Mountainbike';
*/

/* Aufgabe 4
SELECT m.Bez AS Marke, b.Bez AS Bike, b.Preis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId;
*/

/* Aufgabe 5
SELECT m.Bez AS Marke, b.Bez AS Bike, b.Preis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
ORDER BY b.Preis DESC;
*/

/* Aufgabe 6
SELECT m.Bez AS Marke, b.Bez AS Bike, t.Bez AS Typ, b.Preis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
JOIN Typ t ON b.fk_TypId = t.TypId
ORDER BY m.Bez ASC, t.Bez ASC, b.Bez ASC;
*/

/* Aufgabe 7
SELECT b.BikeId, m.Bez AS Marke, b.Bez AS Bike, b.Preis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
WHERE m.Bez = 'Wheeler'
ORDER BY b.Preis DESC;
*/

/* Aufgabe 8
SELECT ROUND(AVG(b.Preis), 2) AS Durchschnittspreis_EBike
FROM Bike b
JOIN Typ t ON b.fk_TypId = t.TypId
WHERE t.Bez = 'E-Bike';
*/

/* Aufgabe 9
SELECT m.Bez AS Marke, COUNT(*) AS AnzahlBikes
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
GROUP BY m.Bez
ORDER BY AnzahlBikes DESC;
*/

/* Aufgabe 10
SELECT t.TypId, t.Bez AS Typ
FROM Typ t
LEFT JOIN Bike b ON b.fk_TypId = t.TypId
WHERE b.BikeId IS NULL;
*/

/* Aufgabe 11
SELECT t.Bez AS Typ, COUNT(b.BikeId) AS AnzahlBikes
FROM Typ t
LEFT JOIN Bike b ON b.fk_TypId = t.TypId
GROUP BY t.Bez
ORDER BY AnzahlBikes ASC, t.Bez ASC;
*/

/* Aufgabe 12
SELECT m.Bez AS Marke, ROUND(AVG(b.Preis), 2) AS Durchschnitt_Mountainbike_Preis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
JOIN Typ t ON b.fk_TypId = t.TypId
WHERE t.Bez = 'Mountainbike'
GROUP BY m.Bez
ORDER BY Durchschnitt_Mountainbike_Preis DESC;
*/

/* Aufgabe 13
SELECT m.Bez AS Marke,
       ROUND(MAX(b.Preis), 2) AS HoechsterPreis,
       ROUND(MIN(b.Preis), 2) AS KleinsterPreis,
       ROUND(SUM(b.Preis), 2) AS GesamtPreis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
GROUP BY m.Bez
ORDER BY m.Bez ASC;
*/

/* Aufgabe 14
SELECT m.Bez AS Marke, COUNT(*) AS Anzahl_EBikes
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
JOIN Typ t ON b.fk_TypId = t.TypId
WHERE t.Bez = 'E-Bike'
GROUP BY m.Bez
ORDER BY Anzahl_EBikes DESC;
*/

/* Aufgabe 15
SELECT m.Bez AS Marke, b.Bez AS Bike, b.Preis AS Preis_Inkl_MWST,
       ROUND(b.Preis / 1.077, 2) AS Preis_Exkl_MWST,
       ROUND(b.Preis - (b.Preis / 1.077), 2) AS MWST_Betrag
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId;
*/

/* Aufgabe 16
SELECT m.Bez AS Marke, b.Bez AS Bike, b.Preis,
       ROUND(b.Preis * 0.15, 2) AS Gewinn
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId;
*/

/* Aufgabe 17
SELECT m.Bez AS Marke, b.Bez AS Bike, b.Preis AS Normalpreis,
       ROUND(b.Preis - 200, 2) AS Aktionspreis
FROM Bike b
JOIN Marke m ON b.fk_MarkeId = m.MarkeId
JOIN Typ t ON b.fk_TypId = t.TypId
WHERE t.Bez <> 'E-Bike'
  AND b.Preis > 1000
ORDER BY m.Bez ASC, b.Bez ASC;
*/
