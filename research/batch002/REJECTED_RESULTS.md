# Batch 002 · Gegenproben und Grenzen

Die lokalen Zeugen betreffen einzelne Präfixgleichungen. Die O-Zeugen betreffen eine relaxierte Ungleichung. Keiner ist ein Zyklus.

## B039 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → c.x 0 + 239638968*269872 ≤ 2688439913334 + 239638968*w.k → 7500 ≤ rises c + misses c`

Bei k=269873, N=2688679552302, g=7499, m=0 reicht Fenster 17 allein nicht. Mit um 258280326 reduzierter Höhengrenze bewiesen.

Lean prüft `B039_barrier` und `B039_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*269873+39900 : ℕ) ≤ 10816890*(17+1+(2688679552302-1)/258280326+(17+15)*7499+17*0) ∧ (2688679552302 : ℕ)+239638968*269872 ≤ 2688439913334+239638968*269873 ∧ ¬ (7500 : ℕ) ≤ 7499+0`

## B040 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → c.x 0 + 26626552*269872 ≤ 212622103926 + 26626552*w.k → 8100 ≤ rises c + misses c`

Bei k=269873, N=212648730478, g=8099, m=0 reicht Fenster 15 allein nicht. Mit um 28697814 reduzierter Höhengrenze bewiesen.

Lean prüft `B040_barrier` und `B040_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*269873+39900 : ℕ) ≤ 10816890*(15+1+(212648730478-1)/28697814+(15+15)*8099+17*0) ∧ (212648730478 : ℕ)+26626552*269872 ≤ 212622103926+26626552*269873 ∧ ¬ (8100 : ℕ) ≤ 8099+0`

## B041 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*269872 ≤ 39567908214 + 2958505*w.k → 8500 ≤ rises c + misses c`

Bei k=269873, N=39570866719, g=8499, m=0 reicht Fenster 13 allein nicht. Mit um 3188646 reduzierter Höhengrenze bewiesen.

Lean prüft `B041_barrier` und `B041_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*269873+39900 : ℕ) ≤ 10816890*(13+1+(39570866719-1)/3188646+(13+15)*8499+17*0) ∧ (39570866719 : ℕ)+2958505*269872 ≤ 39567908214+2958505*269873 ∧ ¬ (8500 : ℕ) ≤ 8499+0`

## B042 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*269872 ≤ 17247386214 + 2958505*w.k → 8750 ≤ rises c + misses c`

Bei k=269873, N=17250344719, g=8749, m=0 reicht Fenster 13 allein nicht. Mit um 3188646 reduzierter Höhengrenze bewiesen.

Lean prüft `B042_barrier` und `B042_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*269873+39900 : ℕ) ≤ 10816890*(13+1+(17250344719-1)/3188646+(13+15)*8749+17*0) ∧ (17250344719 : ℕ)+2958505*269872 ≤ 17247386214+2958505*269873 ∧ ¬ (8750 : ℕ) ≤ 8749+0`

## B043 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → c.x 0 + 718916904*275000 ≤ 5939930937348 + 718916904*w.k → 7500 ≤ rises c + misses c`

Bei k=275013, N=5949276857100, g=7499, m=0 reicht Fenster 18 allein nicht. Mit um 774840978 reduzierter Höhengrenze bewiesen.

Lean prüft `B043_barrier` und `B043_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*275013+39900 : ℕ) ≤ 10816890*(18+1+(5949276857100-1)/774840978+(18+15)*7499+17*0) ∧ (5949276857100 : ℕ)+718916904*275000 ≤ 5939930937348+718916904*275013 ∧ ¬ (7500 : ℕ) ≤ 7499+0`

## B044 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → c.x 0 + 79879656*275000 ≤ 350055935172 + 79879656*w.k → 8100 ≤ rises c + misses c`

Bei k=275013, N=351094370700, g=8099, m=0 reicht Fenster 16 allein nicht. Mit um 86093442 reduzierter Höhengrenze bewiesen.

Lean prüft `B044_barrier` und `B044_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*275013+39900 : ℕ) ≤ 10816890*(16+1+(351094370700-1)/86093442+(16+15)*8099+17*0) ∧ (351094370700 : ℕ)+79879656*275000 ≤ 350055935172+79879656*275013 ∧ ¬ (8100 : ℕ) ≤ 8099+0`

## B045 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 8875517*275000 ≤ 82898418708 + 8875517*w.k → 8500 ≤ rises c + misses c`

Bei k=275013, N=83013800429, g=8499, m=0 reicht Fenster 14 allein nicht. Mit um 9565938 reduzierter Höhengrenze bewiesen.

Lean prüft `B045_barrier` und `B045_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*275013+39900 : ℕ) ≤ 10816890*(14+1+(83013800429-1)/9565938+(14+15)*8499+17*0) ∧ (83013800429 : ℕ)+8875517*275000 ≤ 82898418708+8875517*275013 ∧ ¬ (8500 : ℕ) ≤ 8499+0`

## B046 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*275000 ≤ 32415775236 + 2958505*w.k → 8750 ≤ rises c + misses c`

Bei k=275013, N=32454235801, g=8749, m=0 reicht Fenster 13 allein nicht. Mit um 3188646 reduzierter Höhengrenze bewiesen.

Lean prüft `B046_barrier` und `B046_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*275013+39900 : ℕ) ≤ 10816890*(13+1+(32454235801-1)/3188646+(13+15)*8749+17*0) ∧ (32454235801 : ℕ)+2958505*275000 ≤ 32415775236+2958505*275013 ∧ ¬ (8750 : ℕ) ≤ 8749+0`

## B047 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 19410756424*300000 ≤ 174938946966972 + 19410756424*w.k → 7500 ≤ rises c + misses c`

Bei k=300008, N=175094233018364, g=7499, m=0 reicht Fenster 21 allein nicht. Mit um 20920706406 reduzierter Höhengrenze bewiesen.

Lean prüft `B047_barrier` und `B047_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*300008+39900 : ℕ) ≤ 10816890*(21+1+(175094233018364-1)/20920706406+(21+15)*7499+17*0) ∧ (175094233018364 : ℕ)+19410756424*300000 ≤ 174938946966972+19410756424*300008 ∧ ¬ (7500 : ℕ) ≤ 7499+0`

## B048 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 718916904*300000 ≤ 8571290898636 + 718916904*w.k → 8100 ≤ rises c + misses c`

Bei k=300008, N=8577042233868, g=8099, m=0 reicht Fenster 18 allein nicht. Mit um 774840978 reduzierter Höhengrenze bewiesen.

Lean prüft `B048_barrier` und `B048_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*300008+39900 : ℕ) ≤ 10816890*(18+1+(8577042233868-1)/774840978+(18+15)*8099+17*0) ∧ (8577042233868 : ℕ)+718916904*300000 ≤ 8571290898636+718916904*300008 ∧ ¬ (8100 : ℕ) ≤ 8099+0`

## B049 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 239638968*300000 ≤ 1643179434012 + 239638968*w.k → 8500 ≤ rises c + misses c`

Bei k=300008, N=1645096545756, g=8499, m=0 reicht Fenster 17 allein nicht. Mit um 258280326 reduzierter Höhengrenze bewiesen.

Lean prüft `B049_barrier` und `B049_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*300008+39900 : ℕ) ≤ 10816890*(17+1+(1645096545756-1)/258280326+(17+15)*8499+17*0) ∧ (1645096545756 : ℕ)+239638968*300000 ≤ 1643179434012+239638968*300008 ∧ ¬ (8500 : ℕ) ≤ 8499+0`

## B050 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 79879656*300000 ≤ 612296559504 + 79879656*w.k → 8750 ≤ rises c + misses c`

Bei k=300008, N=612935596752, g=8749, m=0 reicht Fenster 16 allein nicht. Mit um 86093442 reduzierter Höhengrenze bewiesen.

Lean prüft `B050_barrier` und `B050_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*300008+39900 : ℕ) ≤ 10816890*(16+1+(612935596752-1)/86093442+(16+15)*8749+17*0) ∧ (612935596752 : ℕ)+79879656*300000 ≤ 612296559504+79879656*300008 ∧ ¬ (8750 : ℕ) ≤ 8749+0`

## B051 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 14150441433364*350000 ≤ 148744904542156422 + 14150441433364*w.k → 7500 ≤ rises c + misses c`

Bei k=350011, N=148900559397923426, g=7499, m=0 reicht Fenster 27 allein nicht. Mit um 15251194969974 reduzierter Höhengrenze bewiesen.

Lean prüft `B051_barrier` und `B051_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*350011+39900 : ℕ) ≤ 10816890*(27+1+(148900559397923426-1)/15251194969974+(27+15)*7499+17*0) ∧ (148900559397923426 : ℕ)+14150441433364*350000 ≤ 148744904542156422+14150441433364*350011 ∧ ¬ (7500 : ℕ) ≤ 7499+0`

## B052 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 524090423457*350000 ≤ 5000697372932586 + 524090423457*w.k → 8100 ≤ rises c + misses c`

Bei k=350011, N=5006462367590613, g=8099, m=0 reicht Fenster 24 allein nicht. Mit um 564859072962 reduzierter Höhengrenze bewiesen.

Lean prüft `B052_barrier` und `B052_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*350011+39900 : ℕ) ≤ 10816890*(24+1+(5006462367590613-1)/564859072962+(24+15)*8099+17*0) ∧ (5006462367590613 : ℕ)+524090423457*350000 ≤ 5000697372932586+524090423457*350011 ∧ ¬ (8100 : ℕ) ≤ 8099+0`

## B053 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 58232269273*350000 ≤ 643500008342154 + 58232269273*w.k → 8500 ≤ rises c + misses c`

Bei k=350011, N=644140563304157, g=8499, m=0 reicht Fenster 22 allein nicht. Mit um 62762119218 reduzierter Höhengrenze bewiesen.

Lean prüft `B053_barrier` und `B053_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*350011+39900 : ℕ) ≤ 10816890*(22+1+(644140563304157-1)/62762119218+(22+15)*8499+17*0) ∧ (644140563304157 : ℕ)+58232269273*350000 ≤ 643500008342154+58232269273*350011 ∧ ¬ (8500 : ℕ) ≤ 8499+0`

## B054 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 19410756424*350000 ≤ 204039649577718 + 19410756424*w.k → 8750 ≤ rises c + misses c`

Bei k=350011, N=204253167898382, g=8749, m=0 reicht Fenster 21 allein nicht. Mit um 20920706406 reduzierter Höhengrenze bewiesen.

Lean prüft `B054_barrier` und `B054_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*350011+39900 : ℕ) ≤ 10816890*(21+1+(204253167898382-1)/20920706406+(21+15)*8749+17*0) ∧ (204253167898382 : ℕ)+19410756424*350000 ≤ 204039649577718+19410756424*350011 ∧ ¬ (8750 : ℕ) ≤ 8749+0`

## B055 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 10315671804922550*400000 ≤ 123911460028522607670 + 10315671804922550*w.k → 7500 ≤ rises c + misses c`

Bei k=400001, N=123921775700327530220, g=7499, m=0 reicht Fenster 33 allein nicht. Mit um 11118121133111046 reduzierter Höhengrenze bewiesen.

Lean prüft `B055_barrier` und `B055_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*400001+39900 : ℕ) ≤ 10816890*(33+1+(123921775700327530220-1)/11118121133111046+(33+15)*7499+17*0) ∧ (123921775700327530220 : ℕ)+10315671804922550*400000 ≤ 123911460028522607670+10315671804922550*400001 ∧ ¬ (7500 : ℕ) ≤ 7499+0`

## B056 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 382061918700835*400000 ≤ 2736293145537885210 + 382061918700835*w.k → 8100 ≤ rises c + misses c`

Bei k=400001, N=2736675207456586045, g=8099, m=0 reicht Fenster 30 allein nicht. Mit um 411782264189298 reduzierter Höhengrenze bewiesen.

Lean prüft `B056_barrier` und `B056_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*400001+39900 : ℕ) ≤ 10816890*(30+1+(2736675207456586045-1)/411782264189298+(30+15)*8099+17*0) ∧ (2736675207456586045 : ℕ)+382061918700835*400000 ≤ 2736293145537885210+382061918700835*400001 ∧ ¬ (8100 : ℕ) ≤ 8099+0`

## B057 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 42451324300092*400000 ≤ 258278986816509690 + 42451324300092*w.k → 8500 ≤ rises c + misses c`

Bei k=400001, N=258321438140809782, g=8499, m=0 reicht Fenster 28 allein nicht. Mit um 45753584909922 reduzierter Höhengrenze bewiesen.

Lean prüft `B057_barrier` und `B057_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*400001+39900 : ℕ) ≤ 10816890*(28+1+(258321438140809782-1)/45753584909922+(28+15)*8499+17*0) ∧ (258321438140809782 : ℕ)+42451324300092*400000 ≤ 258278986816509690+42451324300092*400001 ∧ ¬ (8500 : ℕ) ≤ 8499+0`

## B058 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 4716813811121*400000 ≤ 63012853884275910 + 4716813811121*w.k → 8750 ≤ rises c + misses c`

Bei k=400001, N=63017570698087031, g=8749, m=0 reicht Fenster 26 allein nicht. Mit um 5083731656658 reduzierter Höhengrenze bewiesen.

Lean prüft `B058_barrier` und `B058_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*400001+39900 : ℕ) ≤ 10816890*(26+1+(63017570698087031-1)/5083731656658+(26+15)*8749+17*0) ∧ (63017570698087031 : ℕ)+4716813811121*400000 ≤ 63012853884275910+4716813811121*400001 ∧ ¬ (8750 : ℕ) ≤ 8749+0`

## B059 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 1827390313226614997552*500000 ≤ 42201372242176475773882374 + 1827390313226614997552*w.k → 7500 ≤ rises c + misses c`

Bei k=500008, N=42215991364682288693862790, g=7499, m=0 reicht Fenster 44 allein nicht. Mit um 1969541804367222465762 reduzierter Höhengrenze bewiesen.

Lean prüft `B059_barrier` und `B059_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*500008+39900 : ℕ) ≤ 10816890*(44+1+(42215991364682288693862790-1)/1969541804367222465762+(44+15)*7499+17*0) ∧ (42215991364682288693862790 : ℕ)+1827390313226614997552*500000 ≤ 42201372242176475773882374+1827390313226614997552*500008 ∧ ¬ (7500 : ℕ) ≤ 7499+0`

## B060 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 67681122712096851761*500000 ≤ 753313267174085422367562 + 67681122712096851761*w.k → 8100 ≤ rises c + misses c`

Bei k=500008, N=753854716155782197181650, g=8099, m=0 reicht Fenster 41 allein nicht. Mit um 72945992754341572806 reduzierter Höhengrenze bewiesen.

Lean prüft `B060_barrier` und `B060_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*500008+39900 : ℕ) ≤ 10816890*(41+1+(753854716155782197181650-1)/72945992754341572806+(41+15)*8099+17*0) ∧ (753854716155782197181650 : ℕ)+67681122712096851761*500000 ≤ 753313267174085422367562+67681122712096851761*500008 ∧ ¬ (8100 : ℕ) ≤ 8099+0`

## B061 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 7520124745788539084*500000 ≤ 39933878477848992135018 + 7520124745788539084*w.k → 8500 ≤ rises c + misses c`

Bei k=500008, N=39994039475815300447690, g=8499, m=0 reicht Fenster 39 allein nicht. Mit um 8105110306037952534 reduzierter Höhengrenze bewiesen.

Lean prüft `B061_barrier` und `B061_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*500008+39900 : ℕ) ≤ 10816890*(39+1+(39994039475815300447690-1)/8105110306037952534+(39+15)*8499+17*0) ∧ (39994039475815300447690 : ℕ)+7520124745788539084*500000 ≤ 39933878477848992135018+7520124745788539084*500008 ∧ ¬ (8500 : ℕ) ≤ 8499+0`

## B062 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 835569416198726564*500000 ≤ 8039368855777866919002 + 835569416198726564*w.k → 8750 ≤ rises c + misses c`

Bei k=500008, N=8046053411107456731514, g=8749, m=0 reicht Fenster 37 allein nicht. Mit um 900567811781994726 reduzierter Höhengrenze bewiesen.

Lean prüft `B062_barrier` und `B062_restricted`.

Geprüfte Grenze des Beweisversuchs

`(10036182*500008+39900 : ℕ) ≤ 10816890*(37+1+(8046053411107456731514-1)/900567811781994726+(37+15)*8749+17*0) ∧ (8046053411107456731514 : ℕ)+835569416198726564*500000 ≤ 8039368855777866919002+835569416198726564*500008 ∧ ¬ (8750 : ℕ) ≤ 8749+0`

## P087 · FORMAL WIDERLEGT

`∀ x y : ℕ, 2^31*y=3^20*x+14777792201 → 3087852615 ≤ x`

Ohne ungerades Ende genügt x=940368967, y=1526839966. Die Paritätsbedingung wieder aufnehmen.

Lean prüft `P087_refuted`.

## P088 · FORMAL WIDERLEGT

`∀ x y : ℕ, 2^33*y=3^21*x+45511372859 → 9835540391 ≤ x`

Ohne ungerades Ende genügt x=1245605799, y=1516830718. Die Paritätsbedingung wieder aufnehmen.

Lean prüft `P088_refuted`.

## P089 · FORMAL WIDERLEGT

`∀ x y : ℕ, 2^34*y=3^22*x+140829085873 → 31310376871 ≤ x`

Ohne ungerades Ende genügt x=14130507687, y=25811040784. Die Paritätsbedingung wieder aufnehmen.

Lean prüft `P089_refuted`.

## P090 · FORMAL WIDERLEGT

`∀ x y : ℕ, 2^36*y=3^23*x+461277415219 → 93282165831 ≤ x`

Ohne ungerades Ende genügt x=24562689095, y=33649988944. Die Paritätsbedingung wieder aufnehmen.

Lean prüft `P090_refuted`.

## P091 · FORMAL WIDERLEGT

`∀ x y : ℕ, 2^38*y=3^24*x+1353361118777 → 477986975655 ≤ x`

Ohne ungerades Ende genügt x=203109068711, y=208689016772. Die Paritätsbedingung wieder aufnehmen.

Lean prüft `P091_refuted`.

## P092 · FORMAL WIDERLEGT

`∀ x y : ℕ, 2^39*y=3^25*x+4287908736683 → 761647647655 ≤ x`

Ohne ungerades Ende genügt x=211891833767, y=326569601728. Die Paritätsbedingung wieder aufnehmen.

Lean prüft `P092_refuted`.

## W093 · ZU SCHWACH

`∀ x y : ℕ, Odd y → 2^33*y=3^21*x+45537124703 → 1375626075 ≤ x`

Scharfe lokale Schranke 1375626075 liegt im Budget. Präfix verlängern.

Lean prüft `W093` und `witness21`.

## W094 · ZU SCHWACH

`∀ x y : ℕ, Odd y → 2^34*y=3^22*x+145201308701 → 18555495259 ≤ x`

Scharfe lokale Schranke 18555495259 liegt im Budget. Präfix verlängern.

Lean prüft `W094` und `witness22`.

## W095 · ZU SCHWACH

`∀ x y : ℕ, Odd y → 2^36*y=3^23*x+452783795287 → 18555495259 ≤ x`

Scharfe lokale Schranke 18555495259 liegt im Budget. Präfix verlängern.

Lean prüft `W095` und `witness23`.

## W096 · ZU SCHWACH

`∀ x y : ℕ, Odd y → 2^38*y=3^24*x+1427070862597 → 18555495259 ≤ x`

Scharfe lokale Schranke 18555495259 liegt im Budget. Präfix verlängern.

Lean prüft `W096` und `witness24`.

## O097 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → 8751 ≤ rises c + misses c`

Die Lastungleichung für b=13 erlaubt abstrakt g=8750, m=0. Weitere Kopplung nötig. Kein Zykluszeuge.

Lean prüft `O097_barrier`.

Geprüfte Grenze des Beweisversuchs

`(10036182*269872+39900 : ℕ) ≤ 10816890*(5401+(13+15)*8750+17*0) ∧ ¬ (8751 : ℕ) ≤ 8750+0`

## O098 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 34359738368 → 8559 ≤ rises c + misses c`

Die Lastungleichung für b=13 erlaubt abstrakt g=8558, m=0. Weitere Kopplung nötig. Kein Zykluszeuge.

Lean prüft `O098_barrier`.

Geprüfte Grenze des Beweisversuchs

`(10036182*269872+39900 : ℕ) ≤ 10816890*(10789+(13+15)*8558+17*0) ∧ ¬ (8559 : ℕ) ≤ 8558+0`

## O099 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 68719476736 → 8388 ≤ rises c + misses c`

Die Lastungleichung für b=14 erlaubt abstrakt g=8387, m=0. Weitere Kopplung nötig. Kein Zykluszeuge.

Lean prüft `O099_barrier`.

Geprüfte Grenze des Beweisversuchs

`(10036182*269872+39900 : ℕ) ≤ 10816890*(7198+(14+15)*8387+17*0) ∧ ¬ (8388 : ℕ) ≤ 8387+0`

## O100 · OFFEN

`∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 137438953472 → 8188 ≤ rises c + misses c`

Die Lastungleichung für b=15 erlaubt abstrakt g=8187, m=0. Weitere Kopplung nötig. Kein Zykluszeuge.

Lean prüft `O100_barrier`.

Geprüfte Grenze des Beweisversuchs

`(10036182*269872+39900 : ℕ) ≤ 10816890*(4805+(15+15)*8187+17*0) ∧ ¬ (8188 : ℕ) ≤ 8187+0`
