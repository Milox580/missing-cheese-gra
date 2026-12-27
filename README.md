# The Legend of the Missing Cheese

<p align="center"><a href="https://github.com/Milox580/missing-cheese-gra/archive/refs/heads/start.zip"><img src="pobierz.png" alt="POBIERZ GRĘ (GRAJ.bat, Windows)" width="100%"></a></p>

## Pierwszy raz

1. Kliknij **POBIERZ GRĘ** wyżej. Od razu pobierze się mały zip.
2. Kliknij go prawym przyciskiem i wybierz **Wyodrębnij wszystkie**. W środku jest jeden plik: `GRAJ.bat`.
3. Odpal `GRAJ.bat`. Sam ściągnie całą grę (około 450 MB) do tego folderu i ją włączy. Zobaczysz okno z paskiem postępu.

Przeglądarka marudzi przy pobieraniu? Wybierz „Zachowaj”. Windows pokazuje niebieskie okno? „Więcej informacji”, potem „Uruchom mimo to”.

## Następne razy

Zawsze odpalaj `GRAJ.bat`. Ściągnie nowości (tylko zmienione pliki), pokaże, co nowego, i włączy grę. Bez internetu włącza od razu. Zapisy zostają.

Jeśli wyjdzie nowsza wersja, kiedy grasz, gra napisze o tym na ekranie. Wtedy ją wyłącz i odpal `GRAJ.bat`.

## Alternatywnie: cała gra w zipie

Nie chcesz pliku `.bat` albo coś go blokuje? [**Pobierz zip z całą grą**](https://github.com/Milox580/missing-cheese-gra/archive/refs/heads/main.zip), rozpakuj **cały** do zwykłego folderu i odpal `MissingCheese.exe` (bez aktualizacji) albo `GRAJ.bat` (z aktualizacją).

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
- **Od builda 67 także:** jakie karty były do wyboru i co wziąłeś, przebieg walk z szefami, postęp konta w grze, moment wyjścia i Twoja ocena biegu.
- **Wersja DEV:** nie wysyła nic.
- **Wyłączenie:** Ustawienia, „Wysyłaj statystyki”. Klikniesz „Nie”, to nic nie leci.

Błędy gry nie wysyłają się same. Jak coś się sypnie, napisz autorowi, co robiłeś, i wyślij zrzut ekranu.

Teraz leży tu build 71.

## Co nowego

### Build 71 (27 grudnia 2026)

**Gra we dwóch**

- **Karty na podzielonym ekranie:** góra dla gracza 1, dół dla gracza 2. Każdy ma swoje trzy i wybieracie naraz.
- **Pad robi więcej:** B wchodzi do jaskiń, handluje, głaszcze i obsługuje działo. Nad szczurem widać, co się da zrobić.
- **Łatwiej trafić z pada:** strzał sam szuka kota, a gałka lekko dociąga.
- **Leżący czołga się do kolegi.** Wstaje też sam po pokonaniu bossa i na koniec fali.
- **Nikt nie chowa się pod paskami i mapą.** Pasek gracza 2 pokazuje też unik.
- **Futro gracza 2** do wyboru, a pad drży tylko, gdy obrywa gracz 2.
- **Na koniec:** kto ile bił, ile kotów, kto oberwał i kto ratował.

**Żeby się nie nudziło**

- Mniej więcej co minutę coś się dzieje na Wyprawie: deszcz ryb, ogórki, kocia potańcówka, gruby skarbnik, kot zdrajca i fale z pomysłem.
- Zjedzone ryby wzmacniają koty, a skarbnik ucieka z jedną trzecią Twojego sera.
- Elity rozpadają się na kawałki, a koty czasem komentują Twój zestaw.

**Wygląd**

- Władca nie zlewa się już w żółtą plamę, a drzewa i krzaki są spokojniejsze.

**Statystyki:** ile obrażeń zadała każda broń, szczur i budowla, i jaki to procent całości.

Starsze zmiany: [NOWOSCI.md](NOWOSCI.md)
