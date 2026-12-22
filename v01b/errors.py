from data import *
a=json.loads(read('v01/befunde.json'))
for r,s in zip(a,[
 '21 liefert 64 vor dem Entfernen aller Zweier, also U=1. Kein Verlust für O06.',
 'D(1)=0 erlaubt zusätzliche Einsen. D(2)=D(4) widerlegt die gerade Erweiterung. Keine Korrektur des Satzes auf ungeraden Quellen gleicher Größe.',
 'Einpunktmaß bei 5 ergibt Gleichheit in Jensen. Bei der Verschärfung sind außerdem Intervall und Krümmungsabschätzung mitzuführen.',
 'Nur der archivierte Typ ist widerlegt. Siehe remote.json und externe Prüfung. Keine Abhängigkeit des Projektkernels.',
 '13046834−5620063=7426771. controls.py bestätigt beide Lösungen mit anderer Enumeration. Geändert wird nur die Aufwandserklärung.',
 'Die Zweierbewertung ist erzwungen. Aus Stichproben folgt keine Induktionsbrücke. Rücknahme des historischen Gesamtbeweises bleibt erforderlich.',
 'Für jeden Zeitvorschlag k liefert 2^(k+1) nach k Schritten zwei. Spätere endliche Maxima gelten nur auf ihrem Bereich.',
 'Sieben unterschreitende Datensätze in der Originalauswahl. Der ganzzahlige Vergleich 53/84 bleibt separat gültig.'
],strict=True):r['Revision']=s
for i,original,problem,grund,test,fix in [
 ('01','volle Zustandsmenge, unter U invariant','Unklarer Träger und Richtung','U ist nur auf den ungeraden Zuständen definiert. Erst Bildgleichheit ergibt auf endlichen Mengen Bijektivität.','3→5→1→1 ist eine einzige Vorwärtsbahn mit echter Bildinklusion.','Endliche ungerade Menge X mit U(X)=X und einer einzigen Permutationsbahn.'),
 ('02','Minimum folgt automatisch','Markierung des Anfangs','Rotation erhält die Periode, aber nicht die Startposition am Minimum.','Das rationale Wort (3,1) liefert 11/7 und 5/7. Nur Illustration der Indexwahl.','Das Minimum existiert durch Endlichkeit. Rotiere so, dass x₀ das Minimum ist.')
]:
 a.append(dict(ID='V01B-'+i,Grad='HINWEIS',Runde='Altkatalog',Ort='COLLATZ_EINZELPRUEFUNG_ALLER_BEDINGUNGEN.md:'+('121' if i=='01' else '114'),Original=original,Problem=problem,Grund=grund,Gegenprobe=test,Folge='Klarstellung beim isolierten Zitieren',Korrektur=fix,Fassung=fix,Status='Präzisierung',Risiko='Verkürztes Zitat',Revision='Der Beweis nennt die erforderliche Lesart. Kein widerlegter Satz.'))
dump('befunde',a)
