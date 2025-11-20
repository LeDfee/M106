/* Aufgabe 1
SELECT k.Bez AS Klasse, l.Nachname, l.Vorname
FROM Lernender l
JOIN LeIstInKl lik ON l.LernenderId = lik.fk_LernenderId
JOIN Klasse k ON lik.fk_KlasseId = k.KlasseId
ORDER BY k.Bez, l.Nachname, l.Vorname;
*/

/* Aufgabe 2
SELECT k.Bez AS Klasse, lp.Nachname AS Lehr_Nachname, lp.Vorname AS Lehr_Vorname
FROM Klasse k
JOIN Lehrperson lp ON k.fk_LehrpersonId = lp.LehrpersonId
ORDER BY k.Bez;
*/

/* Aufgabe 3
SELECT k.Bez AS Klasse, COUNT(lik.fk_LernenderId) AS Anzahl_Lernende
FROM Klasse k
LEFT JOIN LeIstInKl lik ON k.KlasseId = lik.fk_KlasseId
GROUP BY k.Bez
ORDER BY k.Bez;
*/

/* Aufgabe 4
SELECT lp.LehrpersonId, lp.Nachname, lp.Vorname,
       COUNT(DISTINCT khf.fk_FachId) AS Anzahl_Faecher
FROM Lehrperson lp
LEFT JOIN KlHatFa khf ON lp.LehrpersonId = khf.fk_LehrpersonId
GROUP BY lp.LehrpersonId, lp.Nachname, lp.Vorname
ORDER BY Anzahl_Faecher DESC;
*/

/* Aufgabe 5
SELECT k.Bez AS Klasse, f.KurzBez, f.LangBez
FROM KlHatFa khf
JOIN Klasse k ON khf.fk_KlasseId = k.KlasseId
JOIN Fach f ON khf.fk_FachId = f.FachId
WHERE k.Bez LIKE 'INF2%'
ORDER BY k.Bez, f.KurzBez;
*/

/* Aufgabe 6
SELECT f.KurzBez AS FachKurz, f.LangBez AS FachLang, r.Bez AS Raum,
       lp.Nachname AS Lehr_Nachname, lp.Vorname AS Lehr_Vorname
FROM KlHatFa khf
JOIN Fach f ON khf.fk_FachId = f.FachId
JOIN Raum r ON khf.fk_RaumId = r.RaumId
JOIN Lehrperson lp ON khf.fk_LehrpersonId = lp.LehrpersonId
JOIN Klasse k ON khf.fk_KlasseId = k.KlasseId
WHERE k.Bez = 'MMA1a'
ORDER BY f.KurzBez;
*/

/* Aufgabe 7
SELECT lp.LehrpersonId, lp.Nachname, lp.Vorname
FROM Lehrperson lp
LEFT JOIN KlHatFa khf ON lp.LehrpersonId = khf.fk_LehrpersonId
WHERE khf.KlHatFaId IS NULL
ORDER BY lp.Nachname, lp.Vorname;
*/

/* Aufgabe 8
SELECT k.Bez AS Klasse, lp.Nachname AS Lehr_Nachname, lp.Vorname AS Lehr_Vorname
FROM Klasse k
JOIN Lehrperson lp ON k.fk_LehrpersonId = lp.LehrpersonId
LEFT JOIN KlHatFa khf 
  ON khf.fk_KlasseId = k.KlasseId 
 AND khf.fk_LehrpersonId = lp.LehrpersonId
WHERE khf.KlHatFaId IS NULL
ORDER BY k.Bez;
*/
