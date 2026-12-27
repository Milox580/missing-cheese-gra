# The Legend of the Missing Cheese

<p align="center"><a href="https://github.com/Milox580/missing-cheese-gra/archive/refs/heads/main.zip"><img src="pobierz.png" alt="POBIERZ GRĘ (Windows)" width="100%"></a></p>

**Albo mniejsza droga:** pobierz sam [`GRAJ.bat`](https://github.com/Milox580/missing-cheese-gra/blob/main/GRAJ.bat) (ikona ze strzałką w dół po prawej), włóż do pustego folderu i odpal. Sam ściągnie całą grę.

## Pierwszy raz

1. Kliknij **POBIERZ GRĘ** wyżej. To jeden zip, około 450 MB po rozpakowaniu. GitHub pakuje go po kliknięciu, więc pobieranie może ruszyć po kilkunastu sekundach.
2. Rozpakuj **cały** zip do zwykłego folderu. Nie odpalaj gry z wnętrza zipa.
3. Odpal `GRAJ.bat`.
4. Jeśli Windows pokaże niebieskie okno: „Więcej informacji”, potem „Uruchom mimo to”.

## Następne razy

Zawsze odpalaj `GRAJ.bat`. Pokaże okienko z paskiem postępu, ściągnie nowości (tylko zmienione pliki), włączy grę i samo się zamknie. Pierwsze odpalenie po buildzie 64 może jeszcze wyglądać po staremu. Bez internetu włącza od razu. Zapisy zostają.

Jeśli wyjdzie nowsza wersja, kiedy grasz, gra napisze o tym na ekranie. Wtedy ją wyłącz i odpal `GRAJ.bat`.

Masz starą paczkę bez `GRAJ.bat`? Pobierz grę jeszcze raz, tak jak za pierwszym razem. Zapisy nie znikną.

## Który plik

- `GRAJ.bat`: tego używasz.
- `MissingCheese.exe`: sama gra, bez sprawdzania nowości.
- `MissingCheese-DEV.exe`: gra z odblokowaną zawartością i menu testowym. Odpalaj tylko, jeśli chcesz coś konkretnego sprawdzić.

## Statystyki dla testerów

Gra raz pyta, czy może wysyłać autorowi wyniki. Pomagają ustawić trudność i balans.

- **Kiedy:** po każdym biegu (śmierć, wygrana albo wyjście). Bez internetu wyśle przy następnym uruchomieniu.
- **Co:** wynik i czas, z czym grałeś (Lord, broń, karty, relikty, łupy), ser i złom, kto Cię zabił i od czego obrywałeś, liczbę klatek, system, kartę graficzną, datę i losowy numer do odróżniania graczy.
- **Czego nie:** imienia, maila, plików z komputera.
- **Gdzie:** do formularza Google autora. Wyniki widzi tylko on.
- **Wyłączenie:** Ustawienia, „Wysyłaj statystyki”. Klikniesz „Nie”, to nic nie leci.

Błędy gry nie wysyłają się same. Jak coś się sypnie, napisz autorowi, co robiłeś, i wyślij zrzut ekranu.

Teraz leży tu build 64.

## Co nowego

### Build 64 (27 grudnia 2026)

- **Szaleństwa to teraz coś za coś:** każde daje i zabiera, i zmienia sposób gry. Samo nie zabije, ale potrafi zostawić z 1 HP.
- **Nowe okno aktualizacji:** z obrazkiem i paskiem. Jego zamknięcie nie wyłączy już gry.
- **„Co nowego” w menu głównym.**
- **Mniejszy dymek z łupem** i mniej nachalna strzałka celu (przygasa, żeby nie zasłaniać).

Starsze zmiany: [NOWOSCI.md](NOWOSCI.md)
