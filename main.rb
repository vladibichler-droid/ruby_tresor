# Ruby Tresor Projekt
# Version 7: Finale Abschlussversion + Endkontrolle

MAXIMALE_VERSUCHE = 3
BONUS_FEHLERFREI = 25

TRESORE = {
  "1" => {
    name: "Bronze-Tresor",
    code: "1111",
    sicherheitsstufe: "NIEDRIG",
    belohnung: "eine bronzene Ruby-Muenze",
    punkte: 50
  },
  "2" => {
    name: "Silber-Tresor",
    code: "2222",
    sicherheitsstufe: "MITTEL",
    belohnung: "ein silberner Ruby-Schluessel",
    punkte: 100
  },
  "3" => {
    name: "Gold-Tresor",
    code: "3333",
    sicherheitsstufe: "HOCH",
    belohnung: "eine goldene Ruby-Medaille",
    punkte: 150
  }
}

def zeige_logo
  puts "======================================"
  puts "        RUBY TRESOR PROJEKT"
  puts "======================================"
  puts "              _________"
  puts "             |  _____  |"
  puts "             | |  _  | |"
  puts "             | | |_| | |"
  puts "             | |_____| |"
  puts "             |  _____  |"
  puts "             | |_____| |"
  puts "             |_________|"
  puts "======================================"
end

def zeige_begruessung
  puts
  puts "Willkommen zur finalen Version 1.0."
  puts
  puts "Du befindest dich in einem digitalen Sicherheitsraum."
  puts "Oeffne Tresore, sammle Punkte und verbessere deinen Rang."
  puts
  puts "Neu in Version 7:"
  puts "- verbessertes Startbild"
  puts "- Bonuspunkte fuer fehlerfreie Oeffnungen"
  puts "- Spielzusammenfassung beim Beenden"
  puts "- finale Endkontrolle"
end

def zeige_menue
  puts
  puts "===== HAUPTMENUE ====="
  puts
  puts "1 - Tresor auswaehlen und oeffnen"
  puts "2 - Sicherheitsstatus anzeigen"
  puts "3 - Statistik anzeigen"
  puts "4 - Projekt-Info anzeigen"
  puts "5 - Hilfe anzeigen"
  puts "6 - Programm beenden"
  puts
  print "Deine Auswahl: "
end

def zeige_tresor_auswahl
  puts
  puts "===== TRESOR-AUSWAHL ====="
  puts
  puts "1 - Bronze-Tresor"
  puts "2 - Silber-Tresor"
  puts "3 - Gold-Tresor"
  puts
  print "Welchen Tresor moechtest du oeffnen? "
end

def sicherheitsstatus_anzeigen
  puts
  puts "===== SICHERHEITSSTATUS ====="
  puts

  TRESORE.each do |nummer, tresor|
    puts "#{nummer} - #{tresor[:name]}"
    puts "    Sicherheitsstufe: #{tresor[:sicherheitsstufe]}"
    puts "    Punkte: #{tresor[:punkte]}"
    puts "    Status: geschlossen"
    puts
  end
end

def rang_berechnen(punkte)
  if punkte >= 400
    "Tresor-Legende"
  elsif punkte >= 300
    "Tresor-Meister"
  elsif punkte >= 180
    "Sicherheits-Profi"
  elsif punkte >= 100
    "Code-Knacker"
  elsif punkte >= 50
    "Tresor-Anfaenger"
  else
    "Neuling"
  end
end

def statistik_anzeigen(statistik)
  puts
  puts "===== STATISTIK ====="
  puts
  puts "Geoeffnete Tresore: #{statistik[:geoeffnete_tresore]}"
  puts "Fehlversuche: #{statistik[:fehlversuche]}"
  puts "Fehlerfreie Oeffnungen: #{statistik[:fehlerfreie_oeffnungen]}"
  puts "Punkte: #{statistik[:punkte]}"
  puts
  puts "Aktueller Rang:"
  puts rang_berechnen(statistik[:punkte])
end

def hilfe_anzeigen
  puts
  puts "===== HILFE ====="
  puts
  puts "Ziel:"
  puts "Oeffne die Tresore mit dem richtigen Code."
  puts
  puts "Regeln:"
  puts "- Du hast pro Tresor 3 Versuche."
  puts "- Bei falschen Eingaben bekommst du Hinweise."
  puts "- Jeder Tresor bringt unterschiedlich viele Punkte."
  puts "- Wenn du einen Tresor ohne Fehler oeffnest, bekommst du Bonuspunkte."
  puts
  puts "Test-Codes:"
  puts "- Bronze-Tresor: 1111"
  puts "- Silber-Tresor: 2222"
  puts "- Gold-Tresor: 3333"
end

def projekt_info_anzeigen
  puts
  puts "===== PROJEKT-INFO ====="
  puts
  puts "Name: Ruby Tresor Projekt"
  puts "Version: 7"
  puts "Abschlussversion: 1.0"
  puts "Sprache: Ruby"
  puts "Status: Finale Abschlussversion"
  puts
  puts "Gelernt:"
  puts "- Ausgaben mit puts"
  puts "- Eingaben mit gets.chomp"
  puts "- Bedingungen mit if / elsif / else"
  puts "- Schleifen mit while"
  puts "- Methoden mit def"
  puts "- Hashes fuer strukturierte Daten"
  puts "- Statistik mit Variablen"
end

def hinweis_anzeigen(versuch, tresor)
  puts

  if versuch == 1
    puts "Hinweis 1:"
    puts "Der Code fuer #{tresor[:name]} besteht aus 4 Zahlen."
  elsif versuch == 2
    puts "Hinweis 2:"
    puts "Die Sicherheitsstufe ist #{tresor[:sicherheitsstufe]}."
  else
    puts "Letzter Hinweis:"
    puts "Der Code hat vier gleiche Zahlen."
  end
end

def tresor_oeffnen(tresor, statistik)
  versuche = 0
  tresor_geoeffnet = false

  puts
  puts "Ausgewaehlt: #{tresor[:name]}"
  puts "Sicherheitsstufe: #{tresor[:sicherheitsstufe]}"
  puts "Moegliche Punkte: #{tresor[:punkte]}"
  puts "Bonus fuer fehlerfreie Oeffnung: #{BONUS_FEHLERFREI}"
  puts "Du hast #{MAXIMALE_VERSUCHE} Versuche."
  puts

  while versuche < MAXIMALE_VERSUCHE && tresor_geoeffnet == false
    print "Bitte Code eingeben: "
    eingegebener_code = gets.chomp

    if eingegebener_code == tresor[:code]
      tresor_geoeffnet = true

      statistik[:geoeffnete_tresore] += 1
      statistik[:punkte] += tresor[:punkte]

      puts
      puts "Code korrekt."
      puts "#{tresor[:name]} wird geoeffnet..."
      puts
      puts "======================================"
      puts "        TRESOR GEOEFFNET"
      puts "======================================"
      puts
      puts "Im Tresor findest du #{tresor[:belohnung]}."
      puts "Du erhaeltst #{tresor[:punkte]} Punkte."

      if versuche == 0
        statistik[:fehlerfreie_oeffnungen] += 1
        statistik[:punkte] += BONUS_FEHLERFREI
        puts "Bonus: Fehlerfreie Oeffnung!"
        puts "Du erhaeltst zusaetzlich #{BONUS_FEHLERFREI} Punkte."
      end
    else
      versuche += 1
      statistik[:fehlversuche] += 1
      verbleibende_versuche = MAXIMALE_VERSUCHE - versuche

      puts
      puts "Code falsch."
      puts "Fehlversuche bei diesem Tresor: #{versuche} von #{MAXIMALE_VERSUCHE}"
      puts "Fehlversuche gesamt: #{statistik[:fehlversuche]}"

      if verbleibende_versuche > 0
        puts "Verbleibende Versuche: #{verbleibende_versuche}"
        hinweis_anzeigen(versuche, tresor)
      else
        puts
        puts "Keine Versuche mehr uebrig."
        puts "#{tresor[:name]} wurde aus Sicherheitsgruenden gesperrt."
      end
    end
  end
end

def tresor_auswaehlen_und_oeffnen(statistik)
  zeige_tresor_auswahl
  auswahl = gets.chomp

  if TRESORE.key?(auswahl)
    tresor = TRESORE[auswahl]
    tresor_oeffnen(tresor, statistik)
  else
    puts
    puts "Diese Tresor-Auswahl kenne ich nicht."
    puts "Bitte waehle 1, 2 oder 3."
  end
end

def spielzusammenfassung_anzeigen(statistik)
  puts
  puts "===== SPIELZUSAMMENFASSUNG ====="
  puts
  puts "Geoeffnete Tresore: #{statistik[:geoeffnete_tresore]}"
  puts "Fehlversuche: #{statistik[:fehlversuche]}"
  puts "Fehlerfreie Oeffnungen: #{statistik[:fehlerfreie_oeffnungen]}"
  puts "Endpunkte: #{statistik[:punkte]}"
  puts "Endrang: #{rang_berechnen(statistik[:punkte])}"
  puts
  puts "Danke fuers Spielen."
  puts "Ruby Tresor Projekt abgeschlossen."
end

statistik = {
  geoeffnete_tresore: 0,
  fehlversuche: 0,
  fehlerfreie_oeffnungen: 0,
  punkte: 0
}

zeige_logo
zeige_begruessung

programm_laeuft = true

while programm_laeuft
  zeige_menue
  auswahl = gets.chomp

  if auswahl == "1"
    tresor_auswaehlen_und_oeffnen(statistik)
  elsif auswahl == "2"
    sicherheitsstatus_anzeigen
  elsif auswahl == "3"
    statistik_anzeigen(statistik)
  elsif auswahl == "4"
    projekt_info_anzeigen
  elsif auswahl == "5"
    hilfe_anzeigen
  elsif auswahl == "6"
    spielzusammenfassung_anzeigen(statistik)
    programm_laeuft = false
  else
    puts
    puts "Diese Auswahl kenne ich nicht."
    puts "Bitte waehle 1, 2, 3, 4, 5 oder 6."
  end
end