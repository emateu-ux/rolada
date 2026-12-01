# Full de ruta

## v1 · Publicat
- Joc de cenyida amb 5 nivells + regata lliure, ruta ideal i resum de la regata.
- App instal·lable (PWA) a GitHub Pages, sense connexió.
- Perfils sense dades personals al codi, recompenses (estrelles, XP, garatge, repte del dia).
- Rànquing de família amb Supabase i codi de família.

## v2 · Regata completa · Publicat
Recorregut: sortida → cenyida → **través** → **popa** → **porta de sotavent** (dues boies) → **última cenyida** → arribada.
- Al través i a la popa el vaixell també navega sol; les decisions són: orsar o arribar, trasluchar (botó que canvia de nom segons el tram) i per quina boia de la porta passar.
- Ombra de vent a la popa (els de darrere tapen els de davant).
- La ruta ideal i el resum per trams, amb colors de sector (lila = millor, verd = bo).
- Fet com a mode nou («Regata completa»). Els 5 nivells i la regata lliure continuen sent només cenyida.

## v2.1 · Botiga i rànquing per prova · Publicat
- Monedes en lloc de desbloquejar per nivells: es compren vaixells, esteles, banderes i celebracions.
- Cinc nivells d'article: Normal, Rar, Mític, Llegendari i Ultrallegendari.
- Rànquing de família per prova (cada nivell i la regata completa).
- Triar on surts amb calma: el rellotge espera i hi ha botons per moure's per la línia.

## v2.2 · Que no compensi sempre anar a l'extrem · Publicat
- El vent ja no compleix sempre la previsió (rolada persistent i canvi de vent amb força i moment variables, i oscil·lacions a sobre).
- Ratxes més repartides i que es mouen de costat.
- Al resum, a més de la ruta ideal, el temps d'un bon regatista que no sap el futur.
- Comentari quan fas un extrem, amb dades de quantes vegades fa podi.
- Mesura (40 regates per nivell): la ruta ideal amb una sola virada a Persistent baixa de 33 a 5, i a Canvi de vent de 20 a 1. L'extrem guanya a Persistent 10 cops en lloc de 15, i a Canvi de vent 4 en lloc d'11.

## v3 · Competició · Publicat
- Dos modes: Entrenament (el joc d'abans) i Competició.
- Temporada: Campionat de Catalunya (40, passen 20) → Campionat d'Espanya (50, passen 10) → Europeu (50, passen 5) → Mundial (60).
- Recorregut complet, puntuació baixa, descart a l'Europeu i al Mundial, rivals fixos durant el campionat.
- Si no et classifiques, tornes a provar el campionat amb vents nous. En acabar el Mundial comença una temporada nova, amb més nivell.
- Premis en monedes, trofeus al garatge i pestanya Competició al rànquing de família.
- Calibratge (12 campionats per etapa, temporada 1, amb un bon regatista sense saber el futur al lloc del jugador): Catalunya sempre, Espanya la meitat de les vegades, Europeu 1 de cada 4, Mundial al voltant del 15è.

## v4 · Seus, lligues i reptes · Publicat
- Popa d'Optimist: gairebé en popa redona i poques trasluchades; la decisió és el costat.
- Lligues a cada nivell i a cada seu (Bronze, Plata, Or, Platí, Diamant): amb 3 estrelles es puja.
- Seus: Garda (Ora, l'Ora que entra, Pelèr), Saint-Raphaël (brisa tèrmica, mistral, canvi de vent), Palma (embat, embat a clapes, xaloc) i Barcelona/Maresme (garbí, llevant, terral). Primera versió, per revisar amb la Mia.
- Reptes entre germans amb vaixell fantasma i comparació per trams (esquema v4 executat a Supabase l'11/11/2026).
- Popa calibrada amb 1.300 popes reals (MetaSail, Cap d'Agde 2026): TWA mediana 164° i, sobretot, una sola amura.
- Menú nou: pantalla d'inici, apartats separats, barra d'onglets i rànquing amb tres pestanyes.

## v4.1 · Garda ben fet · Publicat
- Ora: el camp és sota els penya-segats, a la dreta. Més vent i gir a prop de la pedra, i la majoria de la flota hi va. Guanya la dreta gairebé sempre.
- Pelèr: guanya l'esquerra, amb més joc de rolades.
- Palma (embat): una mica millor l'esquerra. Barcelona (garbí): una mica més de vent a prop de terra, a la dreta.
- A totes les seus el camp queda muntat al vent.
- Per revisar amb la Mia: cap on gira el vent a prop de la pedra i quanta flota va a la dreta.

## v4.2 · Saint-Raphaël per a la CIP · Publicat
- Quatre dies: tèrmic de tarda, tèrmic fluix, mistral i vent d'est.
- Tèrmic de tarda: entra després de la calma del migdia i va pujant; sovint paga l'esquerra, a prop de la costa.
- Tèrmic fluix: no s'estableix, clapes i rolades grans.
- Mistral: de terra, amb menys vent i més irregular a prop de la platja.
- Vent d'est: el més freqüent, amb onada.
- Tret de cròniques de regates de Pasqua a la mateixa badia. Cal contrastar-ho amb algú que hi hagi regatejat.

## v4.3 · Els dies d'abril a Saint-Raphaël · Publicat
- Els quatre dies surten de dades reals de vent de la badia (19-26 d'abril, 2016-2026) i porten el seu percentatge: tèrmic del sud 49%, llevant 35%, mistral 9%, dia fluix 7%.
- «Un dia d'abril»: no saps quin dia toca, només veus els senyals d'abans de sortir. Al resum et diu quin era.
- «Com reconèixer el dia» a la pàgina de la seu: què es veu i com funciona cada vent.

## v4.4 · Els dies de febrer a Garda · Publicat
- Garda amb dades de vent de Riva de l'última setmana de febrer: Ora 62%, Ora fluixa 18%, vent del nord 13%, Pelèr de matí 7%.
- L'Ora d'hivern és més fluixa que la d'estiu i la dreta encara pesa més.
- «Un dia de febrer» i «Com reconèixer el dia», com a Saint-Raphaël.
- Els models no coincideixen en quanta Ora hi ha: cal contrastar-ho amb el que han vist a l'aigua.

## v4.5 · El mateix recorregut a tot arreu · Publicat
- A Garda el recorregut ja no està girat: través, popa i porta a l'esquerra, com sempre en Optimist.
- Amb l'Ora, la segona cenyida surt de l'esquerra, lluny de la pedra i amb menys vent.
- Pendent de parlar: què fa difícil la segona cenyida a Garda.

## v4.6 · Recorregut oficial, través real i Garraf · Publicat
- Recorregut amb les mides del trapezi oficial d'Optimist: través a 120° del vent, popa llarga fins a una porta per sota de la sortida i última cenyida curta.
- Través: anar recte és el més ràpid. Els rivals orsen per defensar-se i es barallen; qui pot anar recte guanya. Més ombra de vent al través.
- Seu nova: Garraf, amb els dies de finals de novembre (Ventolina, Terral, Garbí, Llevant), «Un dia de novembre» i «Com reconèixer el dia».
- Els temps i els rànquings antics de la regata completa i de les seus ja no són comparables.
- Per confirmar amb els nens: on és l'arribada i com de llarga és la popa.

## v4.7 · Palma al desembre · Publicat
- Palma amb els dies del Ciutat de Palma (primers de desembre): Calma i embat fluix 37%, Mestral 28%, Vent del nord 16%, Gregal 13%, Llebeig 6%.
- «Un dia de desembre» i «Com reconèixer el dia».
- Barcelona es queda com estava: és on entrenen.

## v4.8 · Més premis al garatge · Publicat
- Vaixells nous: de gel, de neó, de tempesta, Moth amb foils, Holandès Errant, Kraken, nebulosa i catamarà F50.
- Esteles noves: escuma, neu, tinta, neó i llamps.
- Celebracions noves: nevada, dofins, disco, onada gegant, volcà i tempesta amb trons.
- Premis que no es venen: Optimist de diamant (30 estrelles), estela de pols d'or (10 victòries), Copa de campió (un trofeu de la Competició) i Aurora boreal (passar el Campionat d'Espanya).
- Conjunts que fan joc (vaixell + estela + celebració), indicats a cada targeta.
- Els premis guanyats ja no es perden (abans l'Optimist daurat marxava si es trencava la ratxa).
- Per ajustar amb els nens: preus i quantes estrelles o victòries demana cada premi.

## v4.9 · Rolades com a l'aigua · Publicat
- A les seus (menys Barcelona) les rolades ja no són un vaivé regular: canvien de mida i de ritme, i arriben abans a dalt del camp i per un costat.
- Vents de terra: rolades grans i lentes, amb girs curts a les ratxes. Tèrmics: rolades petites i ràpides; a Saint-Raphaël, a més, una de lenta que sembla persistent i torna.
- Els temps estan escalats: una cenyida del joc dura poc més de la meitat d'una de real, i hi passen el mateix nombre de rolades.
- Abans de sortir es veu el vent dels últims 8 minuts, com quan es prenen rumbs abans de la sortida.
- Al resum, gràfic del vent de tota la regata: tendència, rolades i si anaves per la bordada que pujava.
- Per confirmar amb els nens: quant dura una primera cenyida real, i si les rolades de cada seu s'assemblen al que han vist.
- Els reptes pendents fets a les seus abans d'aquesta versió ja no tenen el mateix vent.

## v4.10 · Interfície més clara, Skins i Botiga · Publicat
- Inici: propera regata (amb els dies que falten) i repte del dia a un toc.
- «Garatge» ara és «Skins», amb dues vistes: «Les meves» i «Botiga». Conjunt de la setmana amb un 25% menys, sense compte enrere.
- Resum: botons sempre visibles a baix. Deixar una regata demana confirmar. La pausa es veu.
- Targetes de les seus més llegibles, categories en una sola fila, formulari d'entrada que no talla el text.
- Pendent: packs de conjunt i missions.

## v4.11 · Torrevieja · Publicat
- Seu nova: Torrevieja, amb els dies de finals de gener (Ponent 33%, Calma i vent de mar fluix 25%, Gregal i llevant 22%, Llebeig 21%), «Un dia de gener» i «Com reconèixer el dia».
- Data exacta de Garda: 26-28 de febrer de 2027.
- v4.11.1: la Botiga és un apartat a part, fora de Skins, amb entrada pròpia a l'inici i a la barra de baix.
- v4.11.2: l'arribada ja no és sempre al mateix lloc; a cada regata queda més per fora o més per dins de la porta.
- Per confirmar: les dates de Torrevieja (la premsa diu 28-31 de gener i TracTrac 30 de gener - 2 de febrer) i on munten el camp.

## v4.12 · Menys rolada, més pressió · Publicat
- Garda amb Ora: gairebé sense rolades (1 o 2° a cada costat). La dreta guanya per la ratxa de sota la pedra, no per la direcció. Ho va corregir el Loris després de navegar-hi.
- Vents de terra establerts (mistral, mestral, ponent de Torrevieja): direcció més estable, amb un gir curt a cada ratxa.
- Tèrmic de Saint-Raphaël i llebeig de Palma: rolades més petites. Fora l'oscil·lació lenta del tèrmic.
- Nord i Pelèr de Garda: rolades més petites.
- Per fer: mesurar les rolades amb fitxers de MetaSail de cada seu, i que la Mia i el Loris repassin dia per dia.

## v4.12.1 · Garraf fora de la llista · Publicat
- La regata ja ha passat: la seu del Garraf no surt a Seus. Les estrelles que hi tenien es conserven.

## v4.13 · Mala sortida · Publicat
- Nou entrenament (idea del Loris): surts a la segona fila, tapat, i has de buscar vent lliure i remuntar. El lloc de la línia canvia a cada regata.
- Estrelles: meitat de davant, primer terç, podi. Al resum: vaixells passats i segons fins a tenir vent lliure.
- Per revisar amb els nens: si 12 m de desavantatge i el con d'aire brut de 40 m s'assemblen a la realitat.

## v4.14 · Aire brut més fort a la Mala sortida · Publicat (ara)
- Els nens: darrere d'un vaixell has d'anar més lent que ell, perquè et pren el vent, i primer has de buscar vent lliure. Abans només perdies un 7% a 13 m i seguir recte et feia passar de l'últim al 12è de 15.
- Només a la Mala sortida: velocitat extra perduda amb l'aire brut (−28% pegat darrere, −15% a 13 m, −10% a 25 m, a 9 nusos). La resta de nivells i la Competició no canvien.
- Text de l'encàrrec nou: ja no diu «aguanta», diu que busquis vent lliure primer.
- Per confirmar amb els nens: si aquesta pèrdua s'assembla al que passa a l'aigua, i si cal estendre-la a tots els nivells (llavors cal recalibrar `N` i `COMPTUNE`).

## v5 · Sortida real
- Compte enrere de 3 minuts accelerat; el vaixell es pot moure abans del senyal (accelerar, frenar, virar).
- OCS si ets a sobre de la línia al senyal, amb retorn obligatori.
- Lectura de la línia: costat afavorit segons el vent.

## v4 · Regles i creuaments
- Protestes simples quan hi ha contacte o no es cedeix el pas; gir de penalització de 720°.
- Rivals que tapen a propòsit (cobertura) i rivals que es deixen tapar.
- Zona de 3 eslores a les boies.
