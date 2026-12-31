### Version 1.3.50 (31.12.2026) ###
Fix im Programm fehlte mein Lizenzschlüssel für eine externe Bibliothek die ich benutze.

### Version 1.3.49 (25.12.2026) ###
* Beim Programmstart zeigt der Vortragsmanager neue Nachrichten in einem Fenster an. Die erste Nachricht stellt die Beta von Vortragsmanager DeLuxe 2.0 vor und verlinkt auf den Microsoft Store und eine Umfrage zur Plattformwahl.
* Mit „Nicht mehr anzeigen“ blendest du die aktuelle Nachricht bei künftigen Programmstarts aus. Sobald eine neue Nachricht vorliegt, erscheint das Fenster wieder.

### Version 1.3.48 (10.11.2026) ###
* Geänderte Vortragsthemen: 57, 63, 103, 112, 122, 123, 130, 131 und 166
* Die Berechnungsmöglichkeit der Entfernungen zwischen den Versammlungen wurde entfernt. 
  Die Berechnung wurde seit Jahren von keinem Benutzer mehr benutzt. 
  Die Entfernungen können weiterhin manuell in den Versammlungsdaten eingetragen werden.

### Version 1.3.47 (04.05.2026) ###
* Folgende Vorträge sollen ab September nicht mehr gehalten werden: 84, 85, 87, 92, 94, 97, 105, 106, 109, 117, 119, 120, 124, 126, 139, 141, 144, 145, 148, 149, 151, 154, 155, 157, 158, 163, 164, 165, 167 und 168.

### Version 1.3.46 (10.02.2026) ###
* Die Vorträge Nr. 59 und 122 sollen nicht mehr gehalten werden.
* Die Vorträge Nr. 47, 112 und 131 können wieder verwendet werden.
* Folgende Vortragsnummern wurden ersetzt: #12322 -> #62, #12323 -> #108, #12324 -> #132, #-24 -> #-1. 
  Das System mit den Nummern 123+Jahr wird nicht mehr benutzt. Zu jedem Sondervortrag gibt es die "original" Vortragsnummer, die für den Sondervortrag benutzt werden kann.
* Beim Datenimport (Einstellungen->Aktionen->Redner) werden nun auch Versammlungsinformationen und Koordinator-Informationen importiert bzw. aktualisiert.
  Bei gleichem Versammlungsnamen werden die vorhandenen Daten aktualisiert. Wird die Versammlung nicht gefunden, wird sie neu importiert.
  Für das Datenformat einfach unter "Liste ausgeben" -> "Datenexport" ausführen.

### Version 1.3.43 (03.03.2025) ###
* Bug behoben: Kalenderwechsel bei Abwesenheit führt zu Absturz wenn erste Kalenderwoche des Folgejahres gewählt wurde.
* Bug behoben: Bei der Ansicht der Rednereinladung führte der Filter "Nur aktuelles Jahr" manchmal dazu das eigene Vorträge nicht angezeigt wurden.
* Bug behoben: Breite des Feld Vortragsnummer in der Verwaltung vergrößert.

### Version 1.3.36 (28.10.2024) ###
* Bug behoben: die erste Januar-Woche wurde unter Umständen im Aushang nicht mit ausgegeben.

### Version 1.3.35 (04.09.2024) ###
* Neue Vorträge eines Redners werden nach dem Hinzufügen sofort nach der Nummer einsortiert.
* Bei einer Änderung der Redner- oder Versammlungsdaten wird das Datum "Letzte Änderung" aktualisiert.
* Anzeigefehler bei Verwaltung->Vorträge, die Spalte mit dem Thema war zu schmal.
* Anzeigefehler bei Verwaltung->Vorträge, die Spalte mit dem Thema war zu schmal.

### Version 1.2.34 (25.02.2024) ###
* Leser und Vorsitz -Personen können gelöscht werden.
* Vorträge 42, 70, 108 aktualisiert.
* Meine Redner: neuer Filter "nur gewähltes Jahr anzeigen"
* Excel Kontaktliste: Einträge am 31.12. wurden nicht ausgegeben
* Bug behoben: Wenn ein Vortrag von einem Redner gelöscht wird, er aber noch Einladungen zu diesem Thema hat, wurde der Vortrag nicht mehr gespeichert. Diese Vorträge wurden erstmal auf "Unbekannt" gesetzt. Du kannst den Fehler beheben, indem du unter  [Historie] -> [Aktivitäten] -> [Mein Plan] -> nach der jeweiligen Versammlung des eingeladenen Redners filterst und dir die Aktivitäten Historie anschaust. Sollte es bei dir zu diesem Fehler gekommen sein, wirst du beim Update darauf hingewiesen und die betroffenen Wochen werden dir angezeigt.

### Version 1.2.33 (30.09.2023) ###
* Vorträge 112 und 131 gesperrt
* Vorträge 104,107,111 aktualisiert
* Programmeinstellungen wurden bei bestimmten Windows-Konfigurationen bei jedem Update zurückgesetzt und mussten neu vorgenommen werden. Dies ist nun behoben (erst ab dem nächsten Update wirksam, diesmal müssen diese evtl. nochmal neu eingestellt werden.).
* Excel Aushang Template: Bug bei Platzhalter Auswärts_Nr. behoben.
* Erweiterte Prüfung bei Programmstart: Ist die Vortragsmanager Datei nicht vorhanden wird das letzte Backup (sofern vorhanden) geöffnet.
* In der Verwaltung ist die Liste der Redner im Dropdown für das Auswahlfeld nicht mehr auf 10 beschränkt.
* Prozess für Erstbenutzer verbessert, Wizard aus den Einstellungen heraus aufrufbar
* Kleine Fehler behoben (Zugriffsprobleme beim lesen der Einstellungen)
* Unter Mein Plan - Redner Suchen wird der DropDown für die Termine auf die max Monate für die Rednersuche in den Einstellungen gefiltert.

### Version 1.2.32 (11.04.2023) ###
* Excel Aushang Template: Neuer Platzhalter Auswärts_Nr. Siehe Handbuch unter [Einstellungen]
 
### Version 1.2.29 (18.02.2023) ###
* Rednersuche: Filter "Anzahl Monate die ein Redner nicht nochmal eingeladen werden soll" kann nun in den Einstellungen geändert werden zwischen 1 Monat und 99 Monaten. Der Wert kann unter Einstellungen-Programmverhalten geändert werden.
* Excel Aushang: Eigene Vorlagen können für die Ausgabe benutzt werden (Einstellungen->Aussehen, Platzhalter sind im Handbuch beschrieben)
* Excel Aushang: Das Startdatum für den Aushang kann individuell gewählt werden

### Version 1.2.27 (22.01.2023) ###
* Fehlerbehebung: Wird ein Vortrag eines Redners gelöscht, können Buchungen mit diesem Vortrag nicht mehr bearbeitet werden
* Geänderte Vortragsthemen: 62, 39, 34, 68, 100, 95, 93
* Gelöschte Vortragsthemen: 82
* Erinnerungsmail direkt von der Startseite versenden
* Hervorheben der aktuellen Woche in "Mein Kalender"
* Anzeige der Vortragsnr. im Aushang
* Rednersuche: Vortragsthemen von offenen Anfragen können in neuen Suchen ausgeblendet werden.

### Version 1.2.26 (14.11.2022) ###
* Fehlerbehebung Excel Aushang, doppelte Wochenanzeige in der ersten Januar-Woche
* Fehlerbehebung Rednersuche ohne gewählten Redner

### Version 1.2.25 (03.08.2022) ###
* Sondervortrag 2023
* maximaler Zeitraum der Rednersuche kann nun von 6 Monate bis 36 Monate eingestellt werden unter Einstellungen -> Programmverhalten (bisher 12 Monate)
* Fehlerbehebung, Löschen von Rednern

### Version 1.2.24 (21.05.2022) ###
* Laden, Ändern, Löschen, Exportieren von Fotos der Redner
* Anzeige des Fotos auf Startseite, Verwaltung-Redner, Mein Kalender, Redner suchen

### Version 1.1.22 (23.04.2022) ###
* Externe Rednerbuchungen verschieben
* kleinere Programmverbesserungen

### Version 1.1.18 (02.03.2022) ###
* Neue Oberfläche, neue Navigation! Ich empfehle dir für die neue Navigation einen kurzen Blick ins Handbuch, Kapitel Startseite
* Programm-Style umstellbar von Dunkel auf Hell
* Neue Startseite
* Geänderte Themen 75,78,79,80,81

### Version 1.0.17 (27.01.2022) ###
* kleiner Fehler behoben bei der Ausgabe des Aushang

### Version 1.0.16 (22.01.2022) ##
* Geändertes Thema 121
* Liste der Vortragseinladungen eigener Redner etwas kompakter gemacht und die Informationen je Einladung neu formatiert.
* Externe Anfrage: bei den Hinweisen werden nun auch Zuteilungen wie Leser+Vorsitz berücksichtigt, außerdem wird bei Termin Doppelbelegungen die Schriftfarbe auf Rot geändert.
* ExcelListe Aushang: Die Anzahl der Wochen die auf dem Plan ausgegeben werden ist nun einstellbar, max. 24 Wochen sind möglich

### Version 1.0.15 (11.01.2022) ###
* Neues Sicherungssystem, um Änderungen Rückgängig machen zu können. Bitte lies dir dazu das Kapitel im Handbuch durch.

### Version 1.0.14 (25.12.2021) ###
* Fehlerbehebung: Im Fenster "Antwort Eintragen" können neben den angefragten Terminen auch alternative Termine benutzt werden. 
  Ab KW 47 wurden nicht die nächsten Freien Termine eines Jahres, sondern nur der nächsten 6 Wochen angezeigt.

### Version 1.0.13 (24.12.2021) ###
* Anzeige der Änderungen nach einem Update. Die Anzeige kann in den Programmeinstellungen deaktiviert werden.
* Excelliste: Liste aller gespeicherten Vortragsredner erweitert um Versammlungs- und Koordinatorendaten.
* Individueller Mindest-Terminabstand zwischen zwei Vorträgen je Redner.

### Version 1.0.12 (09.12.2021) ###
* Redner verschieben, auswahl der neuen Versammlung über Tastatureingabe

### Version 1.0.11 (24.11.2021) ###
* Geänderte Vortragsthemen
* Schutz vor dem löschen Systemrelevanter Objekte (Unbekannte Versammlung/Redner)

### Version 1.0.10 (28.10.2021) ###
Fehlerbehebungen:
* Beim Versuch einen Redner in einer andere Versammlung zu verschieben war die Auswahlliste leer
* Wenn im Folgejahr in der ersten Woche ein Event eingeplant war, kam es zum Absturz beim Aufruf des Mini-Jahreskalender

### Version 1.0.9 (25.09.2021) ###

Ab Sofort wird der Vortragsmanager über den Microsoft Store angeboten.
Deinstalliere bitte die aktuelle Version und installiere die Version aus dem Microsoft Store.
Im Handbuch findest du weitere Hinweise zur Installation.

### Version 1.0.8 (02.08.2021) ###

* Dashboard Datum bei MeinPlan auf Versammlungstag gesetzt.
* Setupwizard Beispieldatei für Excelimport ließ sich nicht öffnen.
* Datumsauswahl wird nicht mehr auf nächste Zusammenkunft korrigiert, sondern auf Tag der gewählten Woche.

### Version 1.0.7 (27.06.2021) ###

Angepasste Navigation:
* Die obere Navigationsleiste wurde angepasst. Der Linke Pfeil führt nun nicht immer auf die Startseite, sondern funktioniert als "Zurück"-Button. Dafür wurde im Rechten Menü die Verknüpfung auf die Startseite (in orange) mit aufgenommen.

Externe Anfrage:
* Der Kalender für deine Redner wird nun auch hier angezeigt.

Bereich Versammlungen
* Die Ansicht wurde überarbeitet, so dass man seltener Scrollen muß, sondern der Inhalt meistens in das Fenster passt.
* Das Bearbeiten der Redner verzweigt nun in die Ansicht Redner, mit dem Zurück-Button kommt man wieder zur Versammlung zurück.

* Fix: Versammlung zusammenlegen
* Fix: Verbesserte Formatierung der Rednerliste
* Fix: nach dem löschen einer Versammlung wurde das Fenster leer angezeigt, nun gelangt man zurück in die Versammlungsübersicht
* Fix: Beim Bearbeiten einer Versammlung wird der Button zum anlegen einer neuen Versammlung nun ausgeblendet


### Version 1.0.6 (19.06.2021) ###

Mein Plan:
* Rechts-Klick-Menü kann durch Button erreicht werden
* Statusanzeige und Quick-Link auf Erinnerungsmail

Fehlerbehebungen:
* Mein Plan - Antwort Eintragen - freie Termine laden umgestellt, jetzt werden alle freien Termine der nächsten 12 Monate geladen
* AktivitätenLog, Anzeigefehler behoben, nach der Filterung gab es zu große Abstände zwischen den angezeigten Elementen

### Version 1.0.5 (31.05.2021) ###

Überarbeitung des Wizard für den ersten Programmstart

Neue Option: Programm mit Demodaten öffnen
Geänderte Option: Import von vplanung.net Ersetzt durch Import aus Excel-Listen

### Version 1.0.4 (16.05.2021) ###

Zwei neue Funktionen

Vortragsthemen:
* Aktualisieren aller Vortragsthemen (Stand 16.05.2021)
* Neue Verwaltungsmöglichkeit der Vortragsthemen

Bereich WT Leiter und Leser:
- "Nicht vorgesehen" kann für Vorsitz und Leser gespeichert werden
- Personen mit einer Einsatzhäufigkeit von 1* werden nicht automatisiert zugeteilt, sondern nur manuell

### Version 1.0.3 (04.04.2021) ###

Der Vortrag #70 soll ab dem 01.09.2021 nicht mehr gehalten werden und wurde deshalb deaktiviert. Bitte vorhandene Einteilungen prüfen und entfernen.

* Fix: Datumsanzeige in Sonntagsplannung korrigiert
* Fix: Keine Vorschlagsgenerierung bei Events ohne entsprechende Funktion (Leser, Leiter)

### Version 1.0.2 (16.03.2021) ###

Einstellungen für Wochentage je Versammlung

In den Versammlungen können nun die Wochentage getrennt von der Uhrzeit eingestellt werden.
Listen und Kalenderanzeigen berücksichtigen den Eingestellten Tag der eigenen Versammlung,
Vortragseinladungen von anderen Versammlungen berücksichtigen in der Mail an deinen Redner den entsprechenden Wochentag.

Nach dem Update werden die aktuellen Zeiten ausgelesen und versucht der Wochentag auszulesen. Wenn du ihn mit vollem Namen eingetragen hast,
wird er direkt korrekt eingetragen und aus dem Text entfernt.
Wird kein Wochentag erkannt, wird der Sonntag eingetragen und du musst evtl. für die Versammlungen den Tag nachträglich einstellen.

Außerdem werden Vorträge in deiner Versammlung von Ältesten deiner eigenen Versammlung in deinem Plan in grün hervorgehoben.

### Version 1.0.1 (10.01.2021) ###

Neue Abwesenheitsverwaltung für Redner.

* Kalenderanzeige im Menü Redner und Versammlung.
* Berücksichtigung der Abwesenheiten bei Vortragsanfragen und Zuteilungen, bei Vorsitz und Leser
* Liste der Einladung für eigene Redner um Zoom Information erweitert
* Neuer Sondervortrag 24

### Version 1.0.0 (30.11.2020) ###

Neu: Verwalten des Vorsitzenden und des WT Lesers im Programm. Siehe dazu auch das Handbuch.

Sonstige Fehlerbehebungen und Verbesserungen:
* Meine Redner: es werden alle Zukünftigen Vorträge ab dem gewählten Jahr angezeigt (Hilfreich kurz vor Jahreswechsel)
* Neue Externe Anfrage: Im Rechten Bereich wird bei Ereignissen dieses im Feld Redner angezeigt (bisher keine Anzeige)
* Redner: Vorträge werden nach der Nr sortiert angezeigt
* Neue DropDown Elemente mit verbesserter Such- und Filterfunktion (z.B. bei den Rednernamen). Beginnt man zu tippen, werden die Einträge im Menü gefiltert.
* Rednersuche: Anzeige der Privaten Info
* Verwaltung -> Versammlung: Elemente werden nur noch über die Titelleiste minimiert
* Prüft ob bei der Zusage eines Vortragsredners der Vortrag noch vorhanden ist.
* MeinPlan: Neuberechnen der Zeiträume wann ein Vortrag das letzte mal gehalten wurde nicht nur beim Programmstart
 
### Version 0.9.13 (27.08.2020) ###

Redner: Anzeige der letzen 10 Aktivitäten
Mailtexte: können im Programm geändert werden, die geänderten Mailtexte werden dann auch im Activitäten Log gespeichert.
kleinere Fehler behoben und Stabilitätsverbesserungen

### Version 0.9.12 (09.08.2020) ###

Aktivitäten Log:
* Ab sofort werden alle wichtigen Änderungen deiner Planungen mitgeschrieben und können im Log nachvollzogen werden.

Sonstiges:
* Kleinere Fehlerbehebungen

### Version 0.9.11 (05.08.2020) ###

Hotfix: Fehlertoleranterer Updatemechanismus.

### Version 0.9.10 (24.07.2020) ###

Neues System zum speichern der Vorlagen. Als neue Vorlage wurde "Signatur" hinzugefügt. Die Signatur kann wiederum in allen anderen Vorlagen benutzt werden.
Wird eine Vorlage verändert, kann sie nun wieder auf den Originaltext zurückgesetzt werden.  
__Achtung:__ Durch die Änderungen müssen leider alle Vorlagen zurückgesetzt und nochmals von dir angepasst werden!  

Neue Redner Einstellungen:
* Es kann nun zu jedem Redner auch das Lied + Ersatzlied zu seinen Vorträgen gespeichert werden.
* Es kann nun zu jedem Redner die jwpub Adresse gespeichert werden.

Neue Versammlungseinstellungen:
* Zu jeder Versammlung können die Zoom Zugangsdaten gespeichert werden.
* Versammlungen können nun zusammengelegt werden.

Neuer Menübereich:
* Auf dem Dashboard gibt es einen neuen Menüpunkt "Redner" mit Schnellzugriff auf alle Redner.

Sonstige Fehlerbehebungen und Verbesserungen:
* Ungültige Vorträge werden nicht mehr angezeigt
* Fehler beim Verschieben von Ereignissen behoben
* Fehler in Rednersuche behoben (Filtereinstellungen)
* Fehlerbehebung in Berechnung wann ein Vortrag zuletzt gehalten wurde
* Handbuch Anzeige im Web optimiert
* Verbessertes löschen von Rednern und Versammlungen (intern)

### Version 0.9.9 (14.05.2020) ###
Handbuch Ergänzungen

### Version 0.9.8 (27.04.2020) ###

Mein Plan: 
* Neue Funktion: Senden einer Erinnerungsmail mit Hinweisen, z.B. Zoom Zugangsdaten
* kleine Fehlerbehebungen

### Version 0.9.7 (15.04.2020) ###
* Antwort Eintragen: Datumsfeld mit erstem Datum vorausgewählt 
* Updater: Beim Wizard wurde die Dateiversion falsch gesetzt

### Version 0.9.6 (12.04.2020) ###
* UpdateDialog: Zeilenumbruch bei Anzeige langer Texte
* Redner suchen: Zukünftig werden die generierten Mail-Text einer Vortragsanfrage gespeichert (Ich wollte einen Koordinator an eine ausstehende Einladung erinnern, die Mail war in jwpub aber schon gelöscht...) und es gibt einen kleinen Button zur Anzeige in der Anzeige der offenen Anfragen. Wird die Anfrage bestätigt oder gelöscht, wird der Mailtext mit gelöscht.

### Version 0.9.5 (03.03.2020) ###
Mein Plan: 
 * Direktes Eintragen von Vortragsbuchungen
 * Detailansicht bei Buchungen wird jetzt über das neue X oben rechts im Popup geschlossen, bei Klick auf eine Information (z.B. Telefonnr des Koordinator) wird diese in die Zwischenablage kopiert. Das Kopieren wird durch eine kurzzeitige optische Hervorhebung signalisiert.
 
### Version 0.9.4 (24.02.2020) ###
* kleine Bugs behoben beim Listen erstellen
* Verbesserter Log zur Fehlersuche

### Version 0.9.3 (18.02.2020) ###
* Redner Extern planen:
  * Doppeltes speichern verhindern
* Redner suchen: 
  * Neuer Filter Vortrags-Nr
* Listen Erstellen
  *  Dateien nach dem erstellen direkt öffnen
  * Liste der Vorträge erweitert um Spalte "zuletzt gehört"
* Redner bearbeiten
  * Neuen Vortrag eingeben und speichern mit Enter (beide Eingabemöglichkeiten)
  * Die Box wird nur noch bei klick auf den Header geschlossen

### Version 0.9.2 (10.02.2020) ###
Fehlerbehebung:
* Beim öffnen einer Datenbank werden Absagen nun vor dem einlesen korrekt geleert.
* Das Excel-Template ist nun im Setup enthalten
* Redner suchen:
  * Liste der Versammlungen ist Alphabetisch sortiert
  * gewählte Kreise und der Status des Parameters "zukünftige Vorträge..." wird nun gemerkt
* Mein Plan:
  * Beim Klick auf einen Eintrag (linke Maustaste) wird nun je nach Typ des Eintrags ein Dialog aufgerufen.
    * Ereigniss: Ereignis bearbeiten
    * offener Eintrag: Rednersuche
    * Buchung: Info-Dialog mit Kontaktinformationen. Bei einem Klick auf das Feld, wird dieses wieder geschlossen.

### Version 0.9.1 (02.02.2020) ###
Fehlerbehebung: 
* Abgesagte Vorträge wurden noch nicht gespeichert.
Verbesserungen:
* Fehlerlog erweitert, mehr Fehler werden aufgezeichnet. 
* Standard-Log-Level ist jetzt auf "Fehler" eingestellt.
* Changelog von Versionsnummern auf Datum umgestellt, damit können Benutzer meistens mehr anfangen.
* Changelog auf Github verschoben.

### Version 0.9.0 (27.01.2020) ###
Neue Funktion:
* Buchung verschieben.
* Programmversion und geöffnete Datei werden im Fenstertitel angezeigt.
* Neue Möglichkeit eine Anfrage für ein anderes freies Datum zu bestätigen.
* Möglichkeit zum aktivieren eines Log zur Fehlersuche
* Rednersuche: Neuer Filter: Redner für die in der Zukunft eine Absage erteilt wurde nicht nochmal anfragen
* Bei der Vortragsanzeige unter "Meine Redner" werden auch die Planungen in meiner eigenen Versammlung mit angezeigt.
* Neuer Vortrag 56
* Neues Attribut für Redner "Einladen" - wirkt genauso wie Aktiv. Wenn ein Redner zwar aktiv ist, aber z.B. nicht so weit bis zu deiner Versammlung reisen will, kannst du ihn bei "Einladen" deaktivieren. Wenn dann nach 1-2 Jahren eine neue Liste kommt, musst du nicht überlegen ob ein ehemals deaktivierter Redner wieder aktiv reist oder warum er bei dir deaktiviert ist...
* Neue Liste: Alle Redner die im System hinterlegt sind ausgeben.
* Neue Einstellmöglichkeit, ob beim Speichern eine Sicherungsdatei angelegt werden soll.
Bugs: Viele kleinere Programmverbesserung und Fehlerbehebungen

### Version 0.8.4 (13.01.2020) ###
* Anzeige der nächsten Ereignisse direkt auf der Startseite
  * Einladung am Sonntag
  * Nächster externer Redner
* Externe Anfrage:
  * prüfen ob alle Felder korrekt gefüllt sind
  * kleine UI Fehler behoben
  * Hinweise anzeigen die gegen die Einladung sprechen: Redner ist bereits verplant, Redner hat innerhalb 1 Monats mehr als 1 Einladung, an dem angefragten Datum sind bereits 2 oder mehr Redner auswärts unterwegs.
* Rednersuche
  * Offene Anfragen für Versammlungen werden jetzt berücksichtigt, neuer Filter
  * Anzeige des letzten Besuch eines Redners in meiner Versammlung
* kleine UI (Oberflächen) Verbesserungen 


### Version 0.8.3 (06.01.2020) ###
* Rednersuche berücksichtigt nun auch offene Anfragen + deaktivierte Redner
* Im Bereich der Versammlungen->Rednerverwaltung kann man bei neuen Rednern die Vorträge jetzt auch als kommagetrennte Liste eingeben, was wesentlich schneller geht.

### Version 0.8.2 (05.01.2020) ###
* Fehler im Einrichtungsassistent, import von vplanung.net Dateien war nicht möglich
* Neue Listen: 
 * Rednerdaten der Versammlung zum Versenden an Koordinatoren 
 * Liste aller Vorträge mit Anzahl der Ausarbeitungen
* kleinere Programmverbesserungen der Oberfläche

### Version 0.8.1 (04.01.2020) ###
* Kritischer Bug bei Funktion "andere Datenbank öffnen", Anfragen wurden verdoppelt
* Mail an Koordinatoren im Kreis erweitert um neue Funktion "Mail an Koordinatoren < x km Entfernung"
* Redner verwalten, hinzufügen von Vorträgen zum Rednern vereinfacht, die Vortragsnummer kann im offenen DropDown über die Tastatur eingegeben werden.

### Version 0.8.0 (28.12.2019) ###
Erste Testversion (Beta)
