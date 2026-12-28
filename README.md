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

Teraz leży tu build 76.

## Co nowego

### Build 76 (28 grudnia 2026)

- **Nora na start ma trzy pokoje.** Reszta pojawia się, gdy grasz dalej, więc łatwiej się połapać.
- **Moduły:** zamontowana część jest gotowa, gdy wrócisz z następnej wyprawy.
- **Huta:** lawa zalewa naraz dużo więcej podłogi.
- **Coop:** podpowiedzi sterowania na padzie znikają po 20 sekundach.

### Build 75 (28 grudnia 2026)

- **Zbrojownia to osobny pokój w Norze.** Stoją tam cztery wielkie budowle. Podejdź, wciśnij E i wybierz część. Pokój otwiera się po 6 postawionych budowlach.
- **Moduły:** plan znajdujesz na wyprawie, moduł wykuwasz w Warsztacie, montaż trwa chwilę i kosztuje grosze. Są też moduły pod konkretne ulepszenia: Moździerz, Rykoszet, prąd i jad.
- **Huta:** lawa parzy cały czas, a nie co chwilę, i może wyjść prawie wszędzie. Za każdym razem zalewa inne miejsca.
- **Peryskop:** nie ma już oddechu. Patrol strzela, a Ty zamykasz okiennice. Jeden pocisk i lusterko do wymiany.
- **Noc i krypty:** lampy oświetlają postacie z jednej strony, a deszcz, śnieg i mgłę widać w ich świetle.
- **GRAJ.bat** pokazuje Twoją i najnowszą wersję. Robi też obok skrót „Missing Cheese” z ikoną gry.

Starsze zmiany: [NOWOSCI.md](NOWOSCI.md)
