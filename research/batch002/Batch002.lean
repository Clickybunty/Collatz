import General002
import Batch001
namespace Collatz.Batch002
open Batch001
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000
theorem R001 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 16279421764493 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 16279421764493 737824103419 [(1,1106736155129),(2,830052116347),(1,1245078174521),(2,933808630891),(1,1400712946337),(2,1050534709753),(2,787901032315),(1,1181851548473),(2,886388661355),(1,1329582992033),(2,997187244025),(2,747890433019),(1,1121835649529),(2,841376737147),(1,1262065105721),(2,946548829291),(1,1419823243937),(2,1064867432953),(2,798650574715),(1,1197975862073),(2,898481896555),(1,1347722844833),(2,1010792133625),(2,758094100219),(1,1137141150329),(2,852855862747),(1,1279283794121),(2,959462845591),(1,1439194268387),(1,2158791402581),(8,25298336749)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R001

theorem R002 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 15981882828941 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 15981882828941 349702029051 [(1,524553043577),(2,393414782683),(1,590122174025),(2,442591630519),(1,663887445779),(1,995831168669),(3,373436688251),(1,560155032377),(2,420116274283),(1,630174411425),(2,472630808569),(2,354473106427),(1,531709659641),(2,398782244731),(1,598173367097),(2,448630025323),(1,672945037985),(2,504708778489),(2,378531583867),(1,567797375801),(2,425848031851),(1,638772047777),(2,479079035833),(2,359309276875),(1,538963915313),(2,404222936485),(4,75791800591)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R002

theorem R003 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 15931529413517 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 15931529413517 913917762555 [(1,1370876643833),(2,1028157482875),(1,1542236224313),(2,1156677168235),(1,1735015752353),(2,1301261814265),(2,975946360699),(1,1463919541049),(2,1097939655787),(1,1646909483681),(2,1235182112761),(2,926386584571),(1,1389579876857),(2,1042184907643),(1,1563277361465),(2,1172458021099),(1,1758687031649),(2,1319015273737),(2,989261455303),(1,1483892182955),(1,2225838274433),(2,1669378705825),(2,1252034029369),(2,939025522027),(1,1408538283041),(2,1056403712281),(2,792302784211)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R003

theorem R004 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 12098688175361 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 12098688175361 702453019303 [(1,1053679528955),(1,1580519293433),(2,1185389470075),(1,1778084205113),(2,1333563153835),(1,2000344730753),(2,1500258548065),(2,1125193911049),(2,843895433287),(1,1265843149931),(1,1898764724897),(2,1424073543673),(2,1068055157755),(1,1602082736633),(2,1201562052475),(1,1802343078713),(2,1351757309035),(1,2027635963553),(2,1520726972665),(2,1140545229499),(1,1710817844249),(2,1283113383187),(1,1924670074781),(3,721751278043),(1,1082626917065),(2,811970187799),(1,1217955281699),(1,1826932922549),(5,171274961489)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R004

theorem R005 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 14151050349869 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 14151050349869 202252780379 [(1,303379170569),(2,227534377927),(1,341301566891),(1,511952350337),(2,383964262753),(2,287973197065),(2,215979897799),(1,323969846699),(1,485954770049),(2,364466077537),(2,273349558153),(2,205012168615),(1,307518252923),(1,461277379385),(2,345958034539),(1,518937051809),(2,389202788857),(2,291902091643),(1,437853137465),(2,328389853099),(1,492584779649),(2,369438584737),(2,277078938553),(2,207809203915),(1,311713805873),(2,233785354405),(4,43834753951)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R005

theorem R006 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 14523358286381 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 14523358286381 344866981467 [(1,517300472201),(2,387975354151),(1,581963031227),(1,872944546841),(2,654708410131),(1,982062615197),(3,368273480699),(1,552410221049),(2,414307665787),(1,621461498681),(2,466096124011),(1,699144186017),(2,524358139513),(2,393268604635),(1,589902906953),(2,442427180215),(1,663640770323),(1,995461155485),(3,373297933307),(1,559946899961),(2,419960174971),(1,629940262457),(2,472455196843),(1,708682795265),(2,531512096449),(2,398634072337),(2,298975554253)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R006

theorem R007 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 13548134658305 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 13548134658305 198109294247 [(1,297163941371),(1,445745912057),(2,334309434043),(1,501464151065),(2,376098113299),(1,564147169949),(3,211555188731),(1,317332783097),(2,237999587323),(1,356999380985),(2,267749535739),(1,401624303609),(2,301218227707),(1,451827341561),(2,338870506171),(1,508305759257),(2,381229319443),(1,571843979165),(3,214441492187),(1,321662238281),(2,241246678711),(1,361870018067),(1,542805027101),(3,203551885163),(1,305327827745),(2,228995870809),(2,171746903107)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R007

theorem R008 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 13887166255661 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 13887166255661 890864698971 [(1,1336297048457),(2,1002222786343),(1,1503334179515),(1,2255001269273),(2,1691250951955),(1,2536876427933),(3,951328660475),(1,1426992990713),(2,1070244743035),(1,1605367114553),(2,1204025335915),(1,1806038003873),(2,1354528502905),(2,1015896377179),(1,1523844565769),(2,1142883424327),(1,1714325136491),(1,2571487704737),(2,1928615778553),(2,1446461833915),(1,2169692750873),(2,1627269563155),(1,2440904344733),(3,915339129275),(1,1373008693913),(2,1029756520435),(1,1544634780653),(3,579238042745)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R008

theorem R009 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 15137336632205 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 15137336632205 741540199419 [(1,1112310299129),(2,834232724347),(1,1251349086521),(2,938511814891),(1,1407767722337),(2,1055825791753),(2,791869343815),(1,1187804015723),(1,1781706023585),(2,1336279517689),(2,1002209638267),(1,1503314457401),(2,1127485843051),(1,1691228764577),(2,1268421573433),(2,951316180075),(1,1426974270113),(2,1070230702585),(2,802673026939),(1,1204009540409),(2,903007155307),(1,1354510732961),(2,1015883049721),(2,761912287291),(1,1142868430937),(2,857151323203),(1,1285726984805),(4,241073809651)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R009

theorem R010 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 14578424619617 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 14578424619617 734764385351 [(1,1102146578027),(1,1653219867041),(2,1239914900281),(2,929936175211),(1,1394904262817),(2,1046178197113),(2,784633647835),(1,1176950471753),(2,882712853815),(1,1324069280723),(1,1986103921085),(3,744788970407),(1,1117183455611),(1,1675775183417),(2,1256831387563),(1,1885247081345),(2,1413935311009),(2,1060451483257),(2,795338612443),(1,1193007918665),(2,894755938999),(1,1342133908499),(1,2013200862749),(3,754950323531),(1,1132425485297),(2,849319113973),(5,79623666935)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R010

theorem R011 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 15594460922765 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 15594460922765 354455346171 [(1,531683019257),(2,398762264443),(1,598143396665),(2,448607547499),(1,672911321249),(2,504683490937),(2,378512618203),(1,567768927305),(2,425826695479),(1,638740043219),(1,958110064829),(3,359291274311),(1,538936911467),(1,808405367201),(2,606304025401),(2,454728019051),(1,682092028577),(2,511569021433),(2,383676766075),(1,575515149113),(2,431636361835),(1,647454542753),(2,485590907065),(2,364193180299),(1,546289770449),(2,409717327837),(3,153643997939)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R011

theorem R012 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 14200890926945 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 14200890926945 152936908615 [(1,229405362923),(1,344108044385),(2,258081033289),(2,193560774967),(1,290341162451),(1,435511743677),(3,163316903879),(1,244975355819),(1,367463033729),(2,275597275297),(2,206697956473),(2,155023467355),(1,232535201033),(2,174401400775),(1,261602101163),(1,392403151745),(2,294302363809),(2,220726772857),(2,165545079643),(1,248317619465),(2,186238214599),(1,279357321899),(1,419035982849),(2,314276987137),(2,235707740353),(2,176780805265),(2,132585603949)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R012

theorem R013 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 13344400967681 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 13344400967681 627853324199 [(1,941779986299),(1,1412669979449),(2,1059502484587),(1,1589253726881),(2,1191940295161),(2,893955221371),(1,1340932832057),(2,1005699624043),(1,1508549436065),(2,1131412077049),(2,848559057787),(1,1272838586681),(2,954628940011),(1,1431943410017),(2,1073957557513),(2,805468168135),(1,1208202252203),(1,1812303378305),(2,1359227533729),(2,1019420650297),(2,764565487723),(1,1146848231585),(2,860136173689),(2,645102130267),(1,967653195401),(2,725739896551),(1,1088609844827),(1,1632914767241),(2,1224686075431),(1,1837029113147),(1,2755543669721),(2,2066657752291),(1,3099986628437),(9,18163984151)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R013

theorem R014 : ∀ w : Word, w.k=190537 → S w.a w.k=301994 → Ceiling w → S w.a 26=41 → B w.a 26 ≡ 12976905572609 [MOD 2^42] → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d off
  exact recover w k s ceil 26 41 12976905572609 418238107303 [(1,627357160955),(1,941035741433),(2,705776806075),(1,1058665209113),(2,793998906835),(1,1190998360253),(3,446624385095),(1,669936577643),(1,1004904866465),(2,753678649849),(2,565258987387),(1,847888481081),(2,635916360811),(1,953874541217),(2,715405905913),(2,536554429435),(1,804831644153),(2,603623733115),(1,905435599673),(2,679076699755),(1,1018615049633),(2,763961287225),(2,572970965419),(1,859456448129),(2,644592336097),(2,483444252073),(2,362583189055)] d off (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
#print axioms R014

theorem A015 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 27=42 → B w.a 27 ≡ 41380640066083 [MOD 2^43] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 27 42 41380640066083 4980781452103 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 4980781452103 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A015

theorem A016 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 27=42 → B w.a 27 ≡ 42575048560039 [MOD 2^43] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 27 42 42575048560039 3925288878843 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 3925288878843 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A016

theorem A017 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 28=44 → B w.a 28 ≡ 139517949671689 [MOD 2^45] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 28 44 139517949671689 4668200578727 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 4668200578727 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A017

theorem A018 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 28=44 → B w.a 28 ≡ 133299353294185 [MOD 2^45] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 28 44 133299353294185 10492717425735 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 10492717425735 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A018

theorem A019 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 29=45 → B w.a 29 ≡ 416406463415323 [MOD 2^46] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 29 45 416406463415323 60127607573415 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 60127607573415 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A019

theorem A020 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 29=45 → B w.a 29 ≡ 432041179521083 [MOD 2^46] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 29 45 432041179521083 38158223393863 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 38158223393863 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A020

theorem A021 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 30=47 → B w.a 30 ≡ 1343810389139357 [MOD 2^48] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 30 47 1343810389139357 44730291215355 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 44730291215355 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A021

theorem A022 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 30=47 → B w.a 30 ≡ 1217705029144733 [MOD 2^48] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 30 47 1217705029144733 75144499766011 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 75144499766011 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A022

theorem A023 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 31=49 → B w.a 31 ≡ 3890704204080371 [MOD 2^50] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 31 49 3890704204080371 697189293476775 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 697189293476775 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A023

theorem A024 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 31=49 → B w.a 31 ≡ 3724664419202323 [MOD 2^50] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 31 49 3724664419202323 64811364092743 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 64811364092743 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A024

theorem A025 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 32=50 → B w.a 32 ≡ 11238177593603461 [MOD 2^51] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 32 50 11238177593603461 880853307097851 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 880853307097851 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A025

theorem A026 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 32=50 → B w.a 32 ≡ 12439210864427557 [MOD 2^51] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 32 50 12439210864427557 1008818354685531 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 1008818354685531 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A026

theorem A027 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 33=52 → B w.a 33 ≡ 37160814114497419 [MOD 2^53] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 33 52 37160814114497419 3624624971640487 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 3624624971640487 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A027

theorem A028 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 33=52 → B w.a 33 ≡ 36794091916592011 [MOD 2^53] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 33 52 36794091916592011 5380386372914855 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 5380386372914855 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A028

theorem A029 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 34=53 → B w.a 34 ≡ 116483442658599341 [MOD 2^54] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 34 53 116483442658599341 6103808947520251 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 6103808947520251 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A029

theorem A030 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 34=53 → B w.a 34 ≡ 115309224307726337 [MOD 2^54] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 34 53 115309224307726337 17205317206656071 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 17205317206656071 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A030

theorem A031 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 35=55 → B w.a 35 ≡ 372175388987507207 [MOD 2^56] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 35 55 372175388987507207 44819190220807163 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 44819190220807163 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A031

theorem A032 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 35=55 → B w.a 35 ≡ 369731416217425667 [MOD 2^56] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 35 55 369731416217425667 13250383318673223 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 13250383318673223 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A032

theorem A033 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 36=57 → B w.a 36 ≡ 1172482805730561461 [MOD 2^58] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 36 57 1172482805730561461 251361899276445275 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 251361899276445275 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A033

theorem A034 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 36=57 → B w.a 36 ≡ 1101516290839919797 [MOD 2^58] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 36 57 1101516290839919797 139230232750516059 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 139230232750516059 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A034

theorem A035 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 37=58 → B w.a 37 ≡ 3256306679037580027 [MOD 2^59] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 37 58 3256306679037580027 444889972669452967 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 444889972669452967 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A035

theorem A036 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 37=58 → B w.a 37 ≡ 3288327682660433659 [MOD 2^59] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 37 58 3288327682660433659 576134874701557415 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 576134874701557415 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A036

theorem A037 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 38=60 → B w.a 38 ≡ 11048467785601244401 [MOD 2^61] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 38 60 11048467785601244401 1981562694588894887 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 1981562694588894887 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A037

theorem A038 : ∀ w : Word, (0 < w.d ∧ B w.a w.k < w.d*(984572842736+1)) → S w.a 38=60 → B w.a 38 ≡ 10225976138411379025 [MOD 2^61] → ¬ w.d ∣ B w.a w.k := by
  intro w budget dep off
  refine exclude w 38 60 10225976138411379025 722311586040212295 984572842736 budget dep off (by decide +kernel) ?_
  intro x _ _ upper h
  exact (by decide : ¬ 722311586040212295 ≤ 984572842736) ((lower h (by decide)).trans upper)
#print axioms A038

def B039 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → c.x 0 + 239638968*269872 ≤ 2688439913334 + 239638968*w.k → 7500 ≤ rises c + misses c
#check B039
theorem B039_barrier : (10036182*269873+39900 : ℕ) ≤ 10816890*(17+1+(2688679552302-1)/258280326+(17+15)*7499+17*0) ∧ (2688679552302 : ℕ)+239638968*269872 ≤ 2688439913334+239638968*269873 ∧ ¬ (7500 : ℕ) ≤ 7499+0 := by
  fail_if_success
    have attempt : B039 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 17
      have v := Nat.div_mul_le_self (c.x 0-1) 258280326
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B039_barrier

theorem B039_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → c.x 0 + 239638968*269872 ≤ 2688181633008 + 239638968*w.k → 7500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 17
    have v := Nat.div_mul_le_self (c.x 0-1) 258280326
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B039_restricted

def B040 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → c.x 0 + 26626552*269872 ≤ 212622103926 + 26626552*w.k → 8100 ≤ rises c + misses c
#check B040
theorem B040_barrier : (10036182*269873+39900 : ℕ) ≤ 10816890*(15+1+(212648730478-1)/28697814+(15+15)*8099+17*0) ∧ (212648730478 : ℕ)+26626552*269872 ≤ 212622103926+26626552*269873 ∧ ¬ (8100 : ℕ) ≤ 8099+0 := by
  fail_if_success
    have attempt : B040 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 15
      have v := Nat.div_mul_le_self (c.x 0-1) 28697814
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B040_barrier

theorem B040_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → c.x 0 + 26626552*269872 ≤ 212593406112 + 26626552*w.k → 8100 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 15
    have v := Nat.div_mul_le_self (c.x 0-1) 28697814
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B040_restricted

def B041 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*269872 ≤ 39567908214 + 2958505*w.k → 8500 ≤ rises c + misses c
#check B041
theorem B041_barrier : (10036182*269873+39900 : ℕ) ≤ 10816890*(13+1+(39570866719-1)/3188646+(13+15)*8499+17*0) ∧ (39570866719 : ℕ)+2958505*269872 ≤ 39567908214+2958505*269873 ∧ ¬ (8500 : ℕ) ≤ 8499+0 := by
  fail_if_success
    have attempt : B041 := by
      intro w c mn k big top
      skip
      have h := load c mn big 13
      have v := Nat.div_mul_le_self (c.x 0-1) 3188646
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B041_barrier

theorem B041_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*269872 ≤ 39564719568 + 2958505*w.k → 8500 ≤ rises c + misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  have v := Nat.div_mul_le_self (c.x 0-1) 3188646
  have pos := c.large 0
  norm_num at h
  omega
#print axioms B041_restricted

def B042 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*269872 ≤ 17247386214 + 2958505*w.k → 8750 ≤ rises c + misses c
#check B042
theorem B042_barrier : (10036182*269873+39900 : ℕ) ≤ 10816890*(13+1+(17250344719-1)/3188646+(13+15)*8749+17*0) ∧ (17250344719 : ℕ)+2958505*269872 ≤ 17247386214+2958505*269873 ∧ ¬ (8750 : ℕ) ≤ 8749+0 := by
  fail_if_success
    have attempt : B042 := by
      intro w c mn k big top
      skip
      have h := load c mn big 13
      have v := Nat.div_mul_le_self (c.x 0-1) 3188646
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B042_barrier

theorem B042_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*269872 ≤ 17244197568 + 2958505*w.k → 8750 ≤ rises c + misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  have v := Nat.div_mul_le_self (c.x 0-1) 3188646
  have pos := c.large 0
  norm_num at h
  omega
#print axioms B042_restricted

def B043 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → c.x 0 + 718916904*275000 ≤ 5939930937348 + 718916904*w.k → 7500 ≤ rises c + misses c
#check B043
theorem B043_barrier : (10036182*275013+39900 : ℕ) ≤ 10816890*(18+1+(5949276857100-1)/774840978+(18+15)*7499+17*0) ∧ (5949276857100 : ℕ)+718916904*275000 ≤ 5939930937348+718916904*275013 ∧ ¬ (7500 : ℕ) ≤ 7499+0 := by
  fail_if_success
    have attempt : B043 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 18
      have v := Nat.div_mul_le_self (c.x 0-1) 774840978
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B043_barrier

theorem B043_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → c.x 0 + 718916904*275000 ≤ 5939156096370 + 718916904*w.k → 7500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 18
    have v := Nat.div_mul_le_self (c.x 0-1) 774840978
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B043_restricted

def B044 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → c.x 0 + 79879656*275000 ≤ 350055935172 + 79879656*w.k → 8100 ≤ rises c + misses c
#check B044
theorem B044_barrier : (10036182*275013+39900 : ℕ) ≤ 10816890*(16+1+(351094370700-1)/86093442+(16+15)*8099+17*0) ∧ (351094370700 : ℕ)+79879656*275000 ≤ 350055935172+79879656*275013 ∧ ¬ (8100 : ℕ) ≤ 8099+0 := by
  fail_if_success
    have attempt : B044 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 16
      have v := Nat.div_mul_le_self (c.x 0-1) 86093442
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B044_barrier

theorem B044_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → c.x 0 + 79879656*275000 ≤ 349969841730 + 79879656*w.k → 8100 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 16
    have v := Nat.div_mul_le_self (c.x 0-1) 86093442
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B044_restricted

def B045 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 8875517*275000 ≤ 82898418708 + 8875517*w.k → 8500 ≤ rises c + misses c
#check B045
theorem B045_barrier : (10036182*275013+39900 : ℕ) ≤ 10816890*(14+1+(83013800429-1)/9565938+(14+15)*8499+17*0) ∧ (83013800429 : ℕ)+8875517*275000 ≤ 82898418708+8875517*275013 ∧ ¬ (8500 : ℕ) ≤ 8499+0 := by
  fail_if_success
    have attempt : B045 := by
      intro w c mn k big top
      skip
      have h := load c mn big 14
      have v := Nat.div_mul_le_self (c.x 0-1) 9565938
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B045_barrier

theorem B045_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 8875517*275000 ≤ 82888852770 + 8875517*w.k → 8500 ≤ rises c + misses c := by
  intro w c mn k big top
  have h := load c mn big 14
  have v := Nat.div_mul_le_self (c.x 0-1) 9565938
  have pos := c.large 0
  norm_num at h
  omega
#print axioms B045_restricted

def B046 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*275000 ≤ 32415775236 + 2958505*w.k → 8750 ≤ rises c + misses c
#check B046
theorem B046_barrier : (10036182*275013+39900 : ℕ) ≤ 10816890*(13+1+(32454235801-1)/3188646+(13+15)*8749+17*0) ∧ (32454235801 : ℕ)+2958505*275000 ≤ 32415775236+2958505*275013 ∧ ¬ (8750 : ℕ) ≤ 8749+0 := by
  fail_if_success
    have attempt : B046 := by
      intro w c mn k big top
      skip
      have h := load c mn big 13
      have v := Nat.div_mul_le_self (c.x 0-1) 3188646
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B046_barrier

theorem B046_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 275000 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 + 2958505*275000 ≤ 32412586590 + 2958505*w.k → 8750 ≤ rises c + misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  have v := Nat.div_mul_le_self (c.x 0-1) 3188646
  have pos := c.large 0
  norm_num at h
  omega
#print axioms B046_restricted

def B047 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 19410756424*300000 ≤ 174938946966972 + 19410756424*w.k → 7500 ≤ rises c + misses c
#check B047
theorem B047_barrier : (10036182*300008+39900 : ℕ) ≤ 10816890*(21+1+(175094233018364-1)/20920706406+(21+15)*7499+17*0) ∧ (175094233018364 : ℕ)+19410756424*300000 ≤ 174938946966972+19410756424*300008 ∧ ¬ (7500 : ℕ) ≤ 7499+0 := by
  fail_if_success
    have attempt : B047 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 21
      have v := Nat.div_mul_le_self (c.x 0-1) 20920706406
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B047_barrier

theorem B047_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 19410756424*300000 ≤ 174918026260566 + 19410756424*w.k → 7500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 21
    have v := Nat.div_mul_le_self (c.x 0-1) 20920706406
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B047_restricted

def B048 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 718916904*300000 ≤ 8571290898636 + 718916904*w.k → 8100 ≤ rises c + misses c
#check B048
theorem B048_barrier : (10036182*300008+39900 : ℕ) ≤ 10816890*(18+1+(8577042233868-1)/774840978+(18+15)*8099+17*0) ∧ (8577042233868 : ℕ)+718916904*300000 ≤ 8571290898636+718916904*300008 ∧ ¬ (8100 : ℕ) ≤ 8099+0 := by
  fail_if_success
    have attempt : B048 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 18
      have v := Nat.div_mul_le_self (c.x 0-1) 774840978
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B048_barrier

theorem B048_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 718916904*300000 ≤ 8570516057658 + 718916904*w.k → 8100 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 18
    have v := Nat.div_mul_le_self (c.x 0-1) 774840978
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B048_restricted

def B049 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 239638968*300000 ≤ 1643179434012 + 239638968*w.k → 8500 ≤ rises c + misses c
#check B049
theorem B049_barrier : (10036182*300008+39900 : ℕ) ≤ 10816890*(17+1+(1645096545756-1)/258280326+(17+15)*8499+17*0) ∧ (1645096545756 : ℕ)+239638968*300000 ≤ 1643179434012+239638968*300008 ∧ ¬ (8500 : ℕ) ≤ 8499+0 := by
  fail_if_success
    have attempt : B049 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 17
      have v := Nat.div_mul_le_self (c.x 0-1) 258280326
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B049_barrier

theorem B049_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 239638968*300000 ≤ 1642921153686 + 239638968*w.k → 8500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 17
    have v := Nat.div_mul_le_self (c.x 0-1) 258280326
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B049_restricted

def B050 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 79879656*300000 ≤ 612296559504 + 79879656*w.k → 8750 ≤ rises c + misses c
#check B050
theorem B050_barrier : (10036182*300008+39900 : ℕ) ≤ 10816890*(16+1+(612935596752-1)/86093442+(16+15)*8749+17*0) ∧ (612935596752 : ℕ)+79879656*300000 ≤ 612296559504+79879656*300008 ∧ ¬ (8750 : ℕ) ≤ 8749+0 := by
  fail_if_success
    have attempt : B050 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 16
      have v := Nat.div_mul_le_self (c.x 0-1) 86093442
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B050_barrier

theorem B050_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 300000 ≤ w.k → c.x 0 + 79879656*300000 ≤ 612210466062 + 79879656*w.k → 8750 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 16
    have v := Nat.div_mul_le_self (c.x 0-1) 86093442
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B050_restricted

def B051 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 14150441433364*350000 ≤ 148744904542156422 + 14150441433364*w.k → 7500 ≤ rises c + misses c
#check B051
theorem B051_barrier : (10036182*350011+39900 : ℕ) ≤ 10816890*(27+1+(148900559397923426-1)/15251194969974+(27+15)*7499+17*0) ∧ (148900559397923426 : ℕ)+14150441433364*350000 ≤ 148744904542156422+14150441433364*350011 ∧ ¬ (7500 : ℕ) ≤ 7499+0 := by
  fail_if_success
    have attempt : B051 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 27
      have v := Nat.div_mul_le_self (c.x 0-1) 15251194969974
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B051_barrier

theorem B051_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 14150441433364*350000 ≤ 148729653347186448 + 14150441433364*w.k → 7500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 27
    have v := Nat.div_mul_le_self (c.x 0-1) 15251194969974
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B051_restricted

def B052 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 524090423457*350000 ≤ 5000697372932586 + 524090423457*w.k → 8100 ≤ rises c + misses c
#check B052
theorem B052_barrier : (10036182*350011+39900 : ℕ) ≤ 10816890*(24+1+(5006462367590613-1)/564859072962+(24+15)*8099+17*0) ∧ (5006462367590613 : ℕ)+524090423457*350000 ≤ 5000697372932586+524090423457*350011 ∧ ¬ (8100 : ℕ) ≤ 8099+0 := by
  fail_if_success
    have attempt : B052 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 24
      have v := Nat.div_mul_le_self (c.x 0-1) 564859072962
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B052_barrier

theorem B052_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 524090423457*350000 ≤ 5000132513859624 + 524090423457*w.k → 8100 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 24
    have v := Nat.div_mul_le_self (c.x 0-1) 564859072962
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B052_restricted

def B053 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 58232269273*350000 ≤ 643500008342154 + 58232269273*w.k → 8500 ≤ rises c + misses c
#check B053
theorem B053_barrier : (10036182*350011+39900 : ℕ) ≤ 10816890*(22+1+(644140563304157-1)/62762119218+(22+15)*8499+17*0) ∧ (644140563304157 : ℕ)+58232269273*350000 ≤ 643500008342154+58232269273*350011 ∧ ¬ (8500 : ℕ) ≤ 8499+0 := by
  fail_if_success
    have attempt : B053 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 22
      have v := Nat.div_mul_le_self (c.x 0-1) 62762119218
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B053_barrier

theorem B053_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 58232269273*350000 ≤ 643437246222936 + 58232269273*w.k → 8500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 22
    have v := Nat.div_mul_le_self (c.x 0-1) 62762119218
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B053_restricted

def B054 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 19410756424*350000 ≤ 204039649577718 + 19410756424*w.k → 8750 ≤ rises c + misses c
#check B054
theorem B054_barrier : (10036182*350011+39900 : ℕ) ≤ 10816890*(21+1+(204253167898382-1)/20920706406+(21+15)*8749+17*0) ∧ (204253167898382 : ℕ)+19410756424*350000 ≤ 204039649577718+19410756424*350011 ∧ ¬ (8750 : ℕ) ≤ 8749+0 := by
  fail_if_success
    have attempt : B054 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 21
      have v := Nat.div_mul_le_self (c.x 0-1) 20920706406
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B054_barrier

theorem B054_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 350000 ≤ w.k → c.x 0 + 19410756424*350000 ≤ 204018728871312 + 19410756424*w.k → 8750 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 21
    have v := Nat.div_mul_le_self (c.x 0-1) 20920706406
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B054_restricted

def B055 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 10315671804922550*400000 ≤ 123911460028522607670 + 10315671804922550*w.k → 7500 ≤ rises c + misses c
#check B055
theorem B055_barrier : (10036182*400001+39900 : ℕ) ≤ 10816890*(33+1+(123921775700327530220-1)/11118121133111046+(33+15)*7499+17*0) ∧ (123921775700327530220 : ℕ)+10315671804922550*400000 ≤ 123911460028522607670+10315671804922550*400001 ∧ ¬ (7500 : ℕ) ≤ 7499+0 := by
  fail_if_success
    have attempt : B055 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 33
      have v := Nat.div_mul_le_self (c.x 0-1) 11118121133111046
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B055_barrier

theorem B055_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 10315671804922550*400000 ≤ 123900341907389496624 + 10315671804922550*w.k → 7500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 33
    have v := Nat.div_mul_le_self (c.x 0-1) 11118121133111046
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B055_restricted

def B056 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 382061918700835*400000 ≤ 2736293145537885210 + 382061918700835*w.k → 8100 ≤ rises c + misses c
#check B056
theorem B056_barrier : (10036182*400001+39900 : ℕ) ≤ 10816890*(30+1+(2736675207456586045-1)/411782264189298+(30+15)*8099+17*0) ∧ (2736675207456586045 : ℕ)+382061918700835*400000 ≤ 2736293145537885210+382061918700835*400001 ∧ ¬ (8100 : ℕ) ≤ 8099+0 := by
  fail_if_success
    have attempt : B056 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 30
      have v := Nat.div_mul_le_self (c.x 0-1) 411782264189298
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B056_barrier

theorem B056_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 382061918700835*400000 ≤ 2735881363273695912 + 382061918700835*w.k → 8100 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 30
    have v := Nat.div_mul_le_self (c.x 0-1) 411782264189298
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B056_restricted

def B057 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 42451324300092*400000 ≤ 258278986816509690 + 42451324300092*w.k → 8500 ≤ rises c + misses c
#check B057
theorem B057_barrier : (10036182*400001+39900 : ℕ) ≤ 10816890*(28+1+(258321438140809782-1)/45753584909922+(28+15)*8499+17*0) ∧ (258321438140809782 : ℕ)+42451324300092*400000 ≤ 258278986816509690+42451324300092*400001 ∧ ¬ (8500 : ℕ) ≤ 8499+0 := by
  fail_if_success
    have attempt : B057 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 28
      have v := Nat.div_mul_le_self (c.x 0-1) 45753584909922
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B057_barrier

theorem B057_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 42451324300092*400000 ≤ 258233233231599768 + 42451324300092*w.k → 8500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 28
    have v := Nat.div_mul_le_self (c.x 0-1) 45753584909922
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B057_restricted

def B058 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 4716813811121*400000 ≤ 63012853884275910 + 4716813811121*w.k → 8750 ≤ rises c + misses c
#check B058
theorem B058_barrier : (10036182*400001+39900 : ℕ) ≤ 10816890*(26+1+(63017570698087031-1)/5083731656658+(26+15)*8749+17*0) ∧ (63017570698087031 : ℕ)+4716813811121*400000 ≤ 63012853884275910+4716813811121*400001 ∧ ¬ (8750 : ℕ) ≤ 8749+0 := by
  fail_if_success
    have attempt : B058 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 26
      have v := Nat.div_mul_le_self (c.x 0-1) 5083731656658
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B058_barrier

theorem B058_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 400000 ≤ w.k → c.x 0 + 4716813811121*400000 ≤ 63007770152619252 + 4716813811121*w.k → 8750 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 26
    have v := Nat.div_mul_le_self (c.x 0-1) 5083731656658
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B058_restricted

def B059 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 1827390313226614997552*500000 ≤ 42201372242176475773882374 + 1827390313226614997552*w.k → 7500 ≤ rises c + misses c
#check B059
theorem B059_barrier : (10036182*500008+39900 : ℕ) ≤ 10816890*(44+1+(42215991364682288693862790-1)/1969541804367222465762+(44+15)*7499+17*0) ∧ (42215991364682288693862790 : ℕ)+1827390313226614997552*500000 ≤ 42201372242176475773882374+1827390313226614997552*500008 ∧ ¬ (7500 : ℕ) ≤ 7499+0 := by
  fail_if_success
    have attempt : B059 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 44
      have v := Nat.div_mul_le_self (c.x 0-1) 1969541804367222465762
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B059_barrier

theorem B059_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 1827390313226614997552*500000 ≤ 42199402700372108551416612 + 1827390313226614997552*w.k → 7500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 44
    have v := Nat.div_mul_le_self (c.x 0-1) 1969541804367222465762
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B059_restricted

def B060 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 67681122712096851761*500000 ≤ 753313267174085422367562 + 67681122712096851761*w.k → 8100 ≤ rises c + misses c
#check B060
theorem B060_barrier : (10036182*500008+39900 : ℕ) ≤ 10816890*(41+1+(753854716155782197181650-1)/72945992754341572806+(41+15)*8099+17*0) ∧ (753854716155782197181650 : ℕ)+67681122712096851761*500000 ≤ 753313267174085422367562+67681122712096851761*500008 ∧ ¬ (8100 : ℕ) ≤ 8099+0 := by
  fail_if_success
    have attempt : B060 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 41
      have v := Nat.div_mul_le_self (c.x 0-1) 72945992754341572806
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B060_barrier

theorem B060_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 67681122712096851761*500000 ≤ 753240321181331080794756 + 67681122712096851761*w.k → 8100 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 41
    have v := Nat.div_mul_le_self (c.x 0-1) 72945992754341572806
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B060_restricted

def B061 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 7520124745788539084*500000 ≤ 39933878477848992135018 + 7520124745788539084*w.k → 8500 ≤ rises c + misses c
#check B061
theorem B061_barrier : (10036182*500008+39900 : ℕ) ≤ 10816890*(39+1+(39994039475815300447690-1)/8105110306037952534+(39+15)*8499+17*0) ∧ (39994039475815300447690 : ℕ)+7520124745788539084*500000 ≤ 39933878477848992135018+7520124745788539084*500008 ∧ ¬ (8500 : ℕ) ≤ 8499+0 := by
  fail_if_success
    have attempt : B061 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 39
      have v := Nat.div_mul_le_self (c.x 0-1) 8105110306037952534
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B061_barrier

theorem B061_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 7520124745788539084*500000 ≤ 39925773367542954182484 + 7520124745788539084*w.k → 8500 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 39
    have v := Nat.div_mul_le_self (c.x 0-1) 8105110306037952534
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B061_restricted

def B062 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 835569416198726564*500000 ≤ 8039368855777866919002 + 835569416198726564*w.k → 8750 ≤ rises c + misses c
#check B062
theorem B062_barrier : (10036182*500008+39900 : ℕ) ≤ 10816890*(37+1+(8046053411107456731514-1)/900567811781994726+(37+15)*8749+17*0) ∧ (8046053411107456731514 : ℕ)+835569416198726564*500000 ≤ 8039368855777866919002+835569416198726564*500008 ∧ ¬ (8750 : ℕ) ≤ 8749+0 := by
  fail_if_success
    have attempt : B062 := by
      intro w c mn k top
      by_cases big : 4000000 ≤ c.x 0
      case neg => have u := coarse c mn 5; norm_num at u; omega
      have h := load c mn big 37
      have v := Nat.div_mul_le_self (c.x 0-1) 900567811781994726
      norm_num at h
      by_contra! hlt
      have pos : c.x 0-1+1 = c.x 0 := by have := c.large 0; omega
      linarith only [h, v, hlt, top, k, pos]
  decide +kernel
#print axioms B062_barrier

theorem B062_restricted : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 500000 ≤ w.k → c.x 0 + 835569416198726564*500000 ≤ 8038468287966084924276 + 835569416198726564*w.k → 8750 ≤ rises c + misses c := by
  intro w c mn k top
  by_cases big : 4000000 ≤ c.x 0
  · have h := load c mn big 37
    have v := Nat.div_mul_le_self (c.x 0-1) 900567811781994726
    have pos := c.large 0
    norm_num at h
    omega
  · have h := coarse c mn 5; norm_num at h; omega
#print axioms B062_restricted

theorem F063 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → ∀ t : ℕ, 486*(6+32*t)+c.x 0 ≤ 486*w.k → t < rises c + misses c := by
  intro w c mn t cap
  have h := coarse c mn 5
  norm_num at h
  have pos := c.large 0
  omega
#print axioms F063

theorem F064 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → ∀ t : ℕ, 1458*(7+33*t)+c.x 0 ≤ 1458*w.k → t < rises c + misses c := by
  intro w c mn t cap
  have h := coarse c mn 6
  norm_num at h
  have pos := c.large 0
  omega
#print axioms F064

theorem F065 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → ∀ t : ℕ, 4374*(8+34*t)+c.x 0 ≤ 4374*w.k → t < rises c + misses c := by
  intro w c mn t cap
  have h := coarse c mn 7
  norm_num at h
  have pos := c.large 0
  omega
#print axioms F065

theorem F066 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → ∀ t : ℕ, 13122*(9+35*t)+c.x 0 ≤ 13122*w.k → t < rises c + misses c := by
  intro w c mn t cap
  have h := coarse c mn 8
  norm_num at h
  have pos := c.large 0
  omega
#print axioms F066

theorem F067 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → ∀ t : ℕ, 39366*(10+36*t)+c.x 0 ≤ 39366*w.k → t < rises c + misses c := by
  intro w c mn t cap
  have h := coarse c mn 9
  norm_num at h
  have pos := c.large 0
  omega
#print axioms F067

theorem F068 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → ∀ t : ℕ, 118098*(11+37*t)+c.x 0 ≤ 118098*w.k → t < rises c + misses c := by
  intro w c mn t cap
  have h := coarse c mn 10
  norm_num at h
  have pos := c.large 0
  omega
#print axioms F068

theorem M069 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 22=34 → B w.a 22 ≡ 84489202393 [MOD 2^35] → 8844 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 22 34 84489202393 12350201663 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M069

theorem M070 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 23=34 → B w.a 23 ≡ 193143658259 [MOD 2^35] → 8772 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 23 34 193143658259 15269912743 13 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M070

theorem M071 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 24=34 → B w.a 24 ≡ 504641205317 [MOD 2^35] → 8822 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 24 34 504641205317 12970904603 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M071

theorem M072 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 25=35 → B w.a 25 ≡ 950344970915 [MOD 2^36] → 8755 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 25 35 950344970915 16759646207 13 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M072

theorem M073 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 26=35 → B w.a 26 ≡ 8362500884473 [MOD 2^36] → 8916 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 26 35 8362500884473 10275664495 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M073

theorem M074 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 27=42 → B w.a 27 ≡ 23221530246107 [MOD 2^43] → 8786 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 27 42 23221530246107 14010244511 13 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M074

theorem M075 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 22=33 → B w.a 22 ≡ 93549038905 [MOD 2^34] → 8783 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 22 33 93549038905 14259330527 13 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M075

theorem M076 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 23=34 → B w.a 23 ≡ 179902913747 [MOD 2^35] → 8871 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 23 34 179902913747 11573241703 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M076

theorem M077 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 24=35 → B w.a 24 ≡ 712659050617 [MOD 2^36] → 8899 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 24 35 712659050617 10745159015 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M077

theorem M078 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 25=37 → B w.a 25 ≡ 2452336531987 [MOD 2^38] → 8766 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 25 37 2452336531987 15776712239 13 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M078

theorem M079 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 26=34 → B w.a 26 ≡ 4577548576097 [MOD 2^35] → 8886 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 26 34 4577548576097 11133761863 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M079

theorem M080 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 27=42 → B w.a 27 ≡ 32473249575815 [MOD 2^43] → 8879 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 27 42 32473249575815 11325513563 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M080

theorem M081 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 22=34 → B w.a 22 ≡ 79644964637 [MOD 2^35] → 8788 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 22 34 79644964637 13942511707 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M081

theorem M082 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 23=34 → B w.a 23 ≡ 234461010707 [MOD 2^35] → 8935 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 23 34 234461010707 9713783975 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M082

theorem M083 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 24=38 → B w.a 24 ≡ 410953649377 [MOD 2^39] → 8888 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 24 38 410953649377 11063995391 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M083

theorem M084 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 25=39 → B w.a 25 ≡ 2917395235043 [MOD 2^40] → 8911 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 25 39 2917395235043 10422324031 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M084

theorem M085 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 26=38 → B w.a 26 ≡ 4507859528557 [MOD 2^39] → 8784 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 26 38 4507859528557 14133804827 13 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M085

theorem M086 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → S w.a 27=40 → B w.a 27 ≡ 17031983149243 [MOD 2^41] → 8861 ≤ rises c + misses c := by
  intro w c mn k big top dep off
  have h := coupled c mn big 27 40 17031983149243 11842714879 12 dep off (by decide +kernel) (by decide) (top.trans_lt (by decide))
  norm_num at h
  omega
#print axioms M086

theorem P087_refuted : ¬ (∀ x y : ℕ, 2^31*y=3^20*x+14777792201 → 3087852615 ≤ x) := by
  intro h
  exact (by decide : ¬ 3087852615 ≤ 940368967) (h 940368967 1526839966 (by decide +kernel))
#print axioms P087_refuted

theorem P088_refuted : ¬ (∀ x y : ℕ, 2^33*y=3^21*x+45511372859 → 9835540391 ≤ x) := by
  intro h
  exact (by decide : ¬ 9835540391 ≤ 1245605799) (h 1245605799 1516830718 (by decide +kernel))
#print axioms P088_refuted

theorem P089_refuted : ¬ (∀ x y : ℕ, 2^34*y=3^22*x+140829085873 → 31310376871 ≤ x) := by
  intro h
  exact (by decide : ¬ 31310376871 ≤ 14130507687) (h 14130507687 25811040784 (by decide +kernel))
#print axioms P089_refuted

theorem P090_refuted : ¬ (∀ x y : ℕ, 2^36*y=3^23*x+461277415219 → 93282165831 ≤ x) := by
  intro h
  exact (by decide : ¬ 93282165831 ≤ 24562689095) (h 24562689095 33649988944 (by decide +kernel))
#print axioms P090_refuted

theorem P091_refuted : ¬ (∀ x y : ℕ, 2^38*y=3^24*x+1353361118777 → 477986975655 ≤ x) := by
  intro h
  exact (by decide : ¬ 477986975655 ≤ 203109068711) (h 203109068711 208689016772 (by decide +kernel))
#print axioms P091_refuted

theorem P092_refuted : ¬ (∀ x y : ℕ, 2^39*y=3^25*x+4287908736683 → 761647647655 ≤ x) := by
  intro h
  exact (by decide : ¬ 761647647655 ≤ 211891833767) (h 211891833767 326569601728 (by decide +kernel))
#print axioms P092_refuted

theorem W093 : ∀ x y : ℕ, Odd y → 2^33*y=3^21*x+45537124703 → 1375626075 ≤ x := by
  intro x y odd eq
  have h := transport 21 33 x y 45537124703 45537124703 1375626075 odd eq (Nat.ModEq.refl _) (by decide +kernel)
  exact lower h (by decide)
#print axioms W093

theorem witness21 : Odd (1675162309 : ℕ) ∧ 2^33*(1675162309 : ℕ)=3^21*1375626075+45537124703 ∧ (1375626075 : ℕ) ≤ 984572842736 := by
  exact ⟨⟨837581154, by decide⟩,by decide +kernel,by decide⟩
#print axioms witness21

theorem W094 : ∀ x y : ℕ, Odd y → 2^34*y=3^22*x+145201308701 → 18555495259 ≤ x := by
  intro x y odd eq
  have h := transport 22 34 x y 145201308701 145201308701 18555495259 odd eq (Nat.ModEq.refl _) (by decide +kernel)
  exact lower h (by decide)
#print axioms W094

theorem witness22 : Odd (33893803073 : ℕ) ∧ 2^34*(33893803073 : ℕ)=3^22*18555495259+145201308701 ∧ (18555495259 : ℕ) ≤ 984572842736 := by
  exact ⟨⟨16946901536, by decide⟩,by decide +kernel,by decide⟩
#print axioms witness22

theorem W095 : ∀ x y : ℕ, Odd y → 2^36*y=3^23*x+452783795287 → 18555495259 ≤ x := by
  intro x y odd eq
  have h := transport 23 36 x y 452783795287 452783795287 18555495259 odd eq (Nat.ModEq.refl _) (by decide +kernel)
  exact lower h (by decide)
#print axioms W095

theorem witness23 : Odd (25420352305 : ℕ) ∧ 2^36*(25420352305 : ℕ)=3^23*18555495259+452783795287 ∧ (18555495259 : ℕ) ≤ 984572842736 := by
  exact ⟨⟨12710176152, by decide⟩,by decide +kernel,by decide⟩
#print axioms witness23

theorem W096 : ∀ x y : ℕ, Odd y → 2^38*y=3^24*x+1427070862597 → 18555495259 ≤ x := by
  intro x y odd eq
  have h := transport 24 38 x y 1427070862597 1427070862597 18555495259 odd eq (Nat.ModEq.refl _) (by decide +kernel)
  exact lower h (by decide)
#print axioms W096

theorem witness24 : Odd (19065264229 : ℕ) ∧ 2^38*(19065264229 : ℕ)=3^24*18555495259+1427070862597 ∧ (18555495259 : ℕ) ≤ 984572842736 := by
  exact ⟨⟨9532632114, by decide⟩,by decide +kernel,by decide⟩
#print axioms witness24

def O097 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → 8751 ≤ rises c + misses c
#check O097
theorem O097_barrier : (10036182*269872+39900 : ℕ) ≤ 10816890*(5401+(13+15)*8750+17*0) ∧ ¬ (8751 : ℕ) ≤ 8750+0 := by
  fail_if_success
    have attempt : O097 := by
      intro w c mn k big top
      have h := load c mn big 13
      norm_num at h
      omega
  decide +kernel
#print axioms O097_barrier

def O098 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 34359738368 → 8559 ≤ rises c + misses c
#check O098
theorem O098_barrier : (10036182*269872+39900 : ℕ) ≤ 10816890*(10789+(13+15)*8558+17*0) ∧ ¬ (8559 : ℕ) ≤ 8558+0 := by
  fail_if_success
    have attempt : O098 := by
      intro w c mn k big top
      have h := load c mn big 13
      norm_num at h
      omega
  decide +kernel
#print axioms O098_barrier

def O099 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 68719476736 → 8388 ≤ rises c + misses c
#check O099
theorem O099_barrier : (10036182*269872+39900 : ℕ) ≤ 10816890*(7198+(14+15)*8387+17*0) ∧ ¬ (8388 : ℕ) ≤ 8387+0 := by
  fail_if_success
    have attempt : O099 := by
      intro w c mn k big top
      have h := load c mn big 14
      norm_num at h
      omega
  decide +kernel
#print axioms O099_barrier

def O100 : Prop := ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 137438953472 → 8188 ≤ rises c + misses c
#check O100
theorem O100_barrier : (10036182*269872+39900 : ℕ) ≤ 10816890*(4805+(15+15)*8187+17*0) ∧ ¬ (8188 : ℕ) ≤ 8187+0 := by
  fail_if_success
    have attempt : O100 := by
      intro w c mn k big top
      have h := load c mn big 15
      norm_num at h
      omega
  decide +kernel
#print axioms O100_barrier

theorem old_A001 : Batch001.A001 := by
  intro w k s ceil d e
  apply R001 w k s ceil d
  rw [e]
#print axioms old_A001

theorem old_A004 : Batch001.A004 := by
  intro w k s ceil d e
  apply R002 w k s ceil d
  rw [e]
#print axioms old_A004

theorem old_A013 : Batch001.A013 := by
  intro w k s ceil d e
  apply R003 w k s ceil d
  rw [e]
#print axioms old_A013

theorem old_A028 : Batch001.A028 := by
  intro w k s ceil d e
  apply R004 w k s ceil d
  rw [e]
#print axioms old_A028

theorem old_A031 : Batch001.A031 := by
  intro w k s ceil d e
  apply R005 w k s ceil d
  rw [e]
#print axioms old_A031

theorem old_A033 : Batch001.A033 := by
  intro w k s ceil d e
  apply R006 w k s ceil d
  rw [e]
#print axioms old_A033

theorem old_A035 : Batch001.A035 := by
  intro w k s ceil d e
  apply R007 w k s ceil d
  rw [e]
#print axioms old_A035

theorem old_A038 : Batch001.A038 := by
  intro w k s ceil d e
  apply R008 w k s ceil d
  rw [e]
#print axioms old_A038

theorem old_A039 : Batch001.A039 := by
  intro w k s ceil d e
  apply R009 w k s ceil d
  rw [e]
#print axioms old_A039

theorem old_A040 : Batch001.A040 := by
  intro w k s ceil d e
  apply R010 w k s ceil d
  rw [e]
#print axioms old_A040

theorem old_A050 : Batch001.A050 := by
  intro w k s ceil d e
  apply R011 w k s ceil d
  rw [e]
#print axioms old_A050

theorem old_A053 : Batch001.A053 := by
  intro w k s ceil d e
  apply R012 w k s ceil d
  rw [e]
#print axioms old_A053

theorem old_A055 : Batch001.A055 := by
  intro w k s ceil d e
  apply R013 w k s ceil d
  rw [e]
#print axioms old_A055

theorem old_A056 : Batch001.A056 := by
  intro w k s ceil d e
  apply R014 w k s ceil d
  rw [e]
#print axioms old_A056

end Collatz.Batch002
