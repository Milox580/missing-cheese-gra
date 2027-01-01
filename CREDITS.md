# Podziękowania

## Ikony
Ikony w folderze `icons/` pochodzą z **game-icons.net** (https://game-icons.net, repozytorium https://github.com/game-icons/icons),
na licencji **Creative Commons Attribution 3.0** (https://creativecommons.org/licenses/by/3.0/). Zostały zrasteryzowane do 64x64 px
i pomalowane na biało (kolorowane w grze). Autorzy: **Lorc**, **Delapouite**, **Sbed**, **Carl Olsen**.

Użyte pliki: lorc/battle-axe, carl-olsen/crossbow, delapouite/slingshot, lorc/wizard-staff, lorc/thrown-daggers, delapouite/barricade, sbed/turret, sbed/spikes, delapouite/street-light, lorc/castle, lorc/cheese-wedge, lorc/cog, lorc/gems, lorc/scroll-unfurled, lorc/tombstone, lorc/gears, lorc/fire-bomb, lorc/snowflake-1, lorc/poison-bottle, lorc/bleeding-wound, lorc/mushroom, delapouite/toaster, delapouite/horseshoe, lorc/lantern, delapouite/robot-grab, lorc/crystal-shine, lorc/broadsword, lorc/scythe, lorc/anvil, lorc/ram, sbed/shield, sbed/battery-pack, sbed/medical-pack, lorc/radar-dish, lorc/campfire, lorc/crossed-swords, lorc/cannon, lorc/tinker, lorc/robot-golem, delapouite/rat, lorc/cat, lorc/hammer-nails

## Reszta
Dźwięki walki i większość efektów: własna synteza kodem. Silnik: Godot 4.8 (MIT).

## Grafika postaci

Arkusze Władcy Rodu i kotów (`art/lord_sheet.png`, `art/cats_foes.png`, `art/cats_bosses.png`): dostarczone przez autora gry, przygotowane do gry (siatka pikseli, tło, kolory, klatki chodu) w trakcie produkcji.

## Czcionki
`fonts/naglowek.ttf` i `fonts/tekst.ttf` to zmienione wersje (skala, cyfry, połączone zestawy znaków) czcionek **New Rocker** (Pablo Impallari, Brenda Gallo, Rodrigo Fuenzalida)
i **Grenze** (Omnibus-Type), na licencji SIL Open Font License 1.1. Pełne licencje: `fonts/OFL-NewRocker.txt`, `fonts/OFL-Grenze.txt`.

## Muzyka i odgłosy otoczenia (music/)
Własna synteza: tools/music.py, tools/songs.py, tools/amb.py. Melodie własne, wyjątek: „Pijany sternik” to aranżacja tradycyjnej szanty z XIX wieku (domena publiczna).

## Głos
Narrator i Wielki Ser: synteza mowy Piper, model `pl_PL-darkman-medium` (CC0), obróbka własna (`tools/glos.py`).

Efekty w folderze `art/efekty/` pochodzą z **pixelfx** (https://github.com/patch-gg/pixelfx), licencja MIT, Copyright (c) 2026 patch-gg.
Część z nich korzysta z kodu Hugo Dupreza / Sprite Fusion (MIT) i Hollow Crown, rehan-remade (MIT).
- Dźwięki bicza: Superpowers Asset Packs (Pixel-boy, sparklinlabs), CC0.
- Dźwięki grozy Aktów V i VI (`s_g5_*`): nagrania CC0 z opengameart.org (rubberduck, Darsycho, pauliuw, IgnasD, fvcalderan) w obróbce własnej i własna synteza (tools/dzwieki_groza5.py).
- Muzyka (`x_*`): **The Cynic Project** (cynicmusic, cynicmusic.com): Town Theme RPG, Battle Theme A, Battle Theme B, Crystal Cave, Mysterious Ambience, Awake!, Sinister Boss Appears!; **Juhani Junkala** (SubspaceAudio): Epic Boss Battle. Wszystko CC0, opengameart.org, utwory z lat 2013-2018.
- Muzyka (`h_*`): **HydroGene**, „High Quality 16 bit RPG Music”, hydrogene.itch.io/high-quality-16-bit-music (wolno używać dowolnie, podpis nieobowiązkowy)
- Dźwięki (`s_r_*`, `amb_potok`, `amb_swierszcze`): paczka 800 dźwięków CC0 z OpenGameArt i Kenney (Kenney, rubberduck, artisticdude, OwlishMedia, qubodup, Independent.nu, Ogrebane, NenadSimic, Pixel-boy, Vehicle, TinyWorlds, remaxim) oraz „Lo-Fi Lo-Fantasy SFX Pack” (GNOMO)
- Runda 2: świst sztyletu (Micro Pack - Organic Wooshes), pomruk wielkiego kota i ciężki cios (rubberduck: 80 CC0 creature SFX, 75 CC0 breaking/falling/hit SFX, 100 CC0 wood/metal SFX), wszystko CC0.

## Build 81
- Dźwięki broni, klubu i jednorękiego bandyty (`music/s_r_w_*`, `music/s_r_b_*`, `music/s_n_klub.ogg`): wygenerowane w ElevenLabs Sound Effects (płatny plan autora).
- Animacje bossów (`art/boss`), klub, bar, zespół, karciarze i automat (`art/kino/nn_*`, `art/nora/klub.png`): PixelLab (płatny plan autora), na podstawie rysunków z gry.

- Śmierci i trafienia kotów (`s_r_smierc_*`, `s_r_hit_*`, `s_r_kill_*`, od builda 85): złożone z 24 nagrań z tej samej paczki CC0 (impact, punch, slime, mud, splat), obróbka własna (`narzedzia_claude/dzwieki/spojne.py`).
- Cięcie mieczem (`s_r_dagger_*`) i woda w kanale (`amb_potok`), od builda 88: wygenerowane w ElevenLabs Sound Effects (płatny plan autora), obróbka własna.
