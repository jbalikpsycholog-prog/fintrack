# FinTrack OSVC

**Prijmy, vydaje a faktury OSVC na jednom miste** – import vypisu z Ceske sporitelny, rucni zaznamy hotovosti, parovani dokladu, prehled penez, sestavy pro dane a vystavovani faktur.

Aplikace bezi lokalne na vasem pocitaci v prohlizeci. Zadny cloud, zadna registrace, data zustavaji v souboru `fintrack.db` u vas.

---

## Co aplikace umi

**Transakce**
- Import CSV vypisu z Ceske sporitelny (vsechny udaje z exportu vcetne zprav, symbolu a IBAN), historie importu s moznosti importovanou davku smazat
- Rucni zaznamy – hotovost (pokladna) a nepenezni polozky (napr. pausal za auto); u rucnich zaznamu uprava a vytvoreni kopie
- Kategorie (prijem / vydaj) a samostatny priznak **danove relevantni**
- Navrh kategorie podle historie – pri shode popisu a typu transakce s drive zarazenou transakci; kazdy navrh se potvrzuje rucne
- Filtry (zalozky, kategorie, mesic, s dokladem / bez dokladu, hledani), soucet za aktualni filtr a **tisk** vyfiltrovaneho seznamu

**Doklady**
- Odkaz na doklad u kazde transakce (Google Disk nebo PDF na disku)
- Automaticke parovani PDF dokladu z mesicni slozky na Google Disku podle variabilniho symbolu, pripadne castky – navrh se vzdy potvrzuje rucne (tlacitko **Najit doklady**)

**Prehledy**
- **Prehled** (dashboard) za zvoleny rok
- **Penize** – zustatek bezneho uctu a pokladny po mesicich od pocatecniho stavu k 1. 1.
- **Sestavy** – danove relevantni prijmy a vydaje za mesic, ctvrtleti, pololeti nebo rok
- Prepinac roku v horni liste – kazdy rok zvlast, starsi roky zustavaji zachovane

**Faktury**
- Vystavovani faktur (neplatce DPH), cislovani MMRRRR, ulozeni zakaznici, nastaveni dodavatele
- Tiskova verze faktury s **QR platbou**
- Oznaceni „Zaplaceno“ automaticky vytvori prijmovou transakci

---

## Pozadavky

- **Windows** – nektere funkce (otevirani dokladu z disku, ikonka u hodin) jsou jen pro Windows
- **Python 3.10 nebo novejsi** – stahni z [python.org](https://www.python.org/downloads/)
- Behem instalace Pythonu **zatrhni "Add Python to PATH"**
- Internetove pripojeni – pri prvnim spusteni (stazeni zavislosti) a pro spravny vzhled stranek (styly se nacitaji z internetu). Data se nikam neodesilaji.
- Pro parovani dokladu a zalohy na Google Disk: **Google Disk pro pocitace** (napr. jednotka `G:`)

---

## Jak stahnout aplikaci

1. Klikni na zelene tlacitko **Code** na teto strance
2. Zvol **Download ZIP**
3. Rozbal stazeny ZIP do slozky (napr. `C:\FinTrack`)

---

## Aktualizace na novou verzi

Data jsou v souboru `fintrack.db` a zalohy ve slozce `zalohy`. **Ty pri aktualizaci nikdy neprepisuj ani nemaz.**

1. Ukonci FinTrack (prave tlacitko na ikonce u hodin → Ukoncit FinTrack)
2. Stahni novy ZIP a nakopiruj jeho obsah do slozky s aplikaci (prepis stare soubory programu; `fintrack.db`, `zalohy`, `zaloha_config.txt` a `doklady_config.txt` nech byt)
3. Spust jednou **setup.bat** – doinstaluje nove zavislosti. Samotny restart pres ikonku nestaci, nove knihovny by chybely.

---

## Spusteni na Windows

**Poprve (a po kazde aktualizaci):**

1. Otevri slozku s aplikaci
2. Dvakrat klikni na soubor **setup.bat**
3. Pockej, az se nainstaluje – poprve muze trvat 1-2 minuty
4. Automaticky se otevre prohlizec na adrese <http://localhost:8000>

**Bezne spusteni:** dvakrat klikni na **Spustit_FinTrack.vbs** (bez cerneho okna).

FinTrack pak bezi na pozadi a u hodin (v system tray, pripadne pod sipkou „^“) se objevi modra ikonka. Pres ni jde FinTrack znovu otevrit v prohlizeci nebo ukoncit. Zavrenim karty v prohlizeci se FinTrack neukonci.

**Technicky rezim:** `spustit_technicky.bat` spusti FinTrack ve viditelnem okne prikazoveho radku (ukonceni `Ctrl+C`). Hodi se pri reseni problemu, kdyz se ikonka neobjevi.

Poznamka: Pokud Windows zobrazi varovani Neznamy vydavatel, klikni na Dalsi informace a pak Spustit.

---

## Spusteni na Mac nebo Linux

1. Otevri Terminal
2. Prejdi do slozky s aplikaci, napr.: `cd ~/FinTrack`
3. Povol spusteni skriptu (jen jednou): `chmod +x start.sh`
4. Spust aplikaci: `./start.sh`
5. Automaticky se otevre prohlizec na adrese <http://localhost:8000>

FinTrack bezi, dokud je otevreny Terminal. Ukonceni: `Ctrl+C`. Otevirani dokladu z disku primo z aplikace funguje jen na Windows.

---

## Nastaveni

Oba soubory jsou ve slozce s aplikaci a upravis je v Poznamkovem bloku. Nejsou soucasti repozitare, protoze obsahuji osobni cesty.

- `zaloha_config.txt` – slozka pro druhou kopii zaloh (napr. `G:\Muj disk`)
- `doklady_config.txt` – korenova slozka s doklady; FinTrack v ni hleda podslozky `<rok>_VYDAJE\<rok><mesic>_Doklady` (napr. `2026_VYDAJE\202601_Doklady`)

Kdyz slozka chybi nebo neni dostupna, FinTrack ji preskoci – nic se nerozbije.

---

## Zalohovani

Automaticka zaloha databaze probehne pri kazdem spusteni pres `setup.bat` / `start.sh` (max 1x denne), lokalne do slozky `zalohy` a navic do slozky z `zaloha_config.txt`.

Rucni zaloha: `zaloha_nyni.bat` / `zaloha_nyni.sh`. Obnoveni ze zalohy: `obnovit_zalohu.bat` / `obnovit_zalohu.sh` (pred obnovenim se aktualni data vzdy zalohuji).

---

## Reseni problemu

| Problem | Reseni |
|---|---|
| Python neni nainstalovan | Stahni Python z python.org, pri instalaci zatrhni Add Python to PATH |
| Prohlizec se neotevre | Klikni na ikonku FinTracku u hodin → Otevrit FinTrack, nebo zadej rucne <http://localhost:8000> |
| Hlaska „FinTrack uz bezi“ | FinTrack uz bezi na pozadi – najdes ho jako ikonku u hodin |
| Hlaska „FinTrack se nepodarilo spustit“ | Podivej se do souboru `fintrack_tray.log` ve slozce s aplikaci – na konci je popis chyby. Pripadne spust `spustit_technicky.bat`, chyba bude videt primo v okne |
| Windows hlasi „Cast teto aplikace byla zablokovana“ (soubor `.pyd`) | Blokuje to Inteligentni rizeni aplikaci ve Windows 11. Ukonci FinTrack a spust znovu **setup.bat** – zablokovane soubory knihovny SQLAlchemy odstrani a aplikace pouzije jejich ekvivalent v cistem Pythonu |
| Hlaska „Chybi knihovna pro cteni PDF“ | Spust jednou **setup.bat** |
| Doklady se nenaparuji | Zkontroluj, ze bezi Google Disk pro pocitace a cestu v `doklady_config.txt`. Naskenovane doklady bez textove vrstvy se neparuji |
| Port 8000 je obsazen jinou aplikaci | Zavri ji nebo restartuj pocitac (PayRoll bezi na 8001, s FinTrackem se nebije) |

---

## Technicke info

Python, FastAPI a SQLite. Data jsou ulozena lokalne v souboru `fintrack.db` ve stejne slozce jako aplikace. Import vypisu: `parser_cs.py`, parovani dokladu: `doklady_utils.py` (pdfplumber), faktury a QR platba: `faktury_utils.py` (qrcode, format SPAYD). Verze knihoven jsou v `requirements.txt` presne uzamcene.

Aplikace bezi na portu **8000** (PayRoll pouziva 8001, takze mohou bezet soucasne).
