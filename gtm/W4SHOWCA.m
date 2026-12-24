W4SHOWCA(GLOB) ;     [ 26.12.08 15:04 ] [ 26.10.05 14:39 ] [ 02.06.02  3:08 PM ]
 N (JB,%REM,GLOB)
TV S SRW=0,NP=0 I GLOB["OUTL" S SRW=1,NP=6
 ;
 K @$$^W4MAIN("TEMP")
 ;
 S (SHHB,SHHK,SIHB,SIHK,SVHB,SVHK,SDHB,SDHK,SAHB,SAHK,SJHB,SJHK,SLHB,SLHK)=0
 S (SHZB,SHZK,SIZB,SIZK,SVZB,SVZK,SDZB,SDZK,SAZB,SAZK,SJZB,SJZK,SLZB,SLZK)=0
 ;
 I GLOB["TRANL" D
 .S ASM=$P($G(@GLOB),"^",10)
 .S KVZ=$P($G(@GLOB),"^",8)
 .S ZMAN=$P($G(@GLOB),"^",11)
 ;
 S N="",I=0 F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLOB@(N,N1)) Q:N1=""  D
 ..S A=$G(^(N1))
 ..D SID(A)
 ..D CARD(A)
 ..D HEV(A)
 ..D SUM(A)
 ..D KOHAV(A)
 ..D TS(A)
 ..D SUM1(A)
 ..D SUM2(A)
 ..D ISKA(A)
 ..D SUGA(A)
 ..
 ..I ISKA<50 D
 ...S SHHB=SHHB+SUM,SHHK=SHHK+KOHAV
 ...I HEV=1 S SIHB=SIHB+SUM,SIHK=SIHK+KOHAV
 ...I HEV=2 S SVHB=SVHB+SUM,SVHK=SVHK+KOHAV
 ...I HEV=3 S SDHB=SDHB+SUM,SDHK=SDHK+KOHAV
 ...I HEV=4 S SAHB=SAHB+SUM,SAHK=SAHK+KOHAV
 ...I HEV=5 S SJHB=SJHB+SUM,SJHK=SJHK+KOHAV
 ...I HEV=6 S SLHB=SLHB+SUM,SLHK=SLHK+KOHAV
 ..
 ..I ISKA>50 D
 ...S SHZB=SHZB+SUM,SHZK=SHZK+KOHAV
 ...I HEV=1 S SIZB=SIZB+SUM,SIZK=SIZK+KOHAV
 ...I HEV=2 S SVZB=SVZB+SUM,SVZK=SVZK+KOHAV
 ...I HEV=3 S SDZB=SDZB+SUM,SDZK=SDZK+KOHAV
 ...I HEV=4 S SAZB=SAZB+SUM,SAZK=SAZK+KOHAV
 ...I HEV=5 S SJZB=SJZB+SUM,SJZK=SJZK+KOHAV
 ...I HEV=6 S SLZB=SLZB+SUM,SLZK=SLZK+KOHAV
 ..
 ..D MB(A)
 ..
 ..S I=I+1,@$$^W4MAIN("TEMP")@(I)=SID_"\"_CARD_"\"_HEV1_"\"_SUM_"\"_KOHAV_"\"_ISKA1_"\"_SUGA_"\"_TS_"\"_(SUM1*.01)_"\"_(SUM2*.01)_"\"_MB1
 ;
 S @$$^W4MAIN("TEMP")@("H")=SHHB_"^"_SHHK_"^"_SIHB_"^"_SIHK_"^"_SVHB_"^"_SVHK_"^"_SDHB_"^"_SDHK_"^"_SAHB_"^"_SAHK_"^"_SJHB_"^"_SJHK_"^"_SLHB_"^"_SLHK
 S @$$^W4MAIN("TEMP")@("Z")=SHZB_"^"_SHZK_"^"_SIZB_"^"_SIZK_"^"_SVZB_"^"_SVZK_"^"_SDZB_"^"_SDZK_"^"_SAZB_"^"_SAZK_"^"_SJZB_"^"_SJZK_"^"_SLZB_"^"_SLZK
 Q
 ;
SID(A) ;
 S SID=$E(A,1,6)
 Q
 ;
 ;
CARD(A) ;
 ;
 ;;I SRW S CARD=$$EA(A,5,19) Q
 I SRW S CARD=$$EA(A,8,16) Q
 ;
 N MG S CARD=$P($E(A,32,50),"="),MG=$E(A,32,68)
 I (($E(MG,1,2)="12")!($E(MG,1,2)="20")!($E(MG,1,2)="31")),$E(MG,18)="=" D
 .S CARD=$E(MG,37)_$E(MG,20,27)
 S CARD=$E(CARD,$L(CARD)-15,255)
 Q
 ;
 ;
HEV(A) ;
 I SRW S HEV=$E(A,NP+60) G HEV1
 ;
 S HEV=$E(A,69)
HEV1 S HEV1=$S(HEV=1:"yi",HEV=2:"ie",HEV=3:"ic",HEV=4:"n`",HEV=5:"JC",HEV=6:"nl",1:"")
 Q
 ;
 ;
SUM(A) ;
 I SRW S SUM=$J($TR($$EA(A,36,8)," ","")*.01,2,2) Q
 ;
 S SUM=$J($TR($E(A,12,19)," ","")*.01,2,2)
 Q
 ;
 ;
KOHAV(A) ;
 I SRW S KOHAV=$J($TR($$EA(A,52,8)," ",""),2,2) Q
 ;
 S KOHAV=$J($TR($E(A,20,27)," ","")*.01,2,2)
 Q
 ;
 ;
TS(A) ;
 I SRW S TS=+$TR($$EA(A,94,2)," ","") Q
 ;
 S TS=+$TR($E(A,114,116)," ","") S:'TS TS=""
 Q
 ;
 ;
SUM1(A) ;
 I SRW S SUM1=+$TR($$EA(A,78,8)," ","") S:'SUM1 SUM1="" Q
 ;
 S SUM1=+$TR($E(A,98,105)," ","") S:'SUM1 SUM1=""
 Q
 ;
 ;
SUM2(A) ;
 I SRW S SUM2=+$TR($$EA(A,86,8)," ","") S:'SUM2 SUM2="" Q
 ;
 S SUM2=+$TR($E(A,106,113)," ","") S:'SUM2 SUM2=""
 Q
 ;
 ;
ISKA(A) ;
 I SRW S ISKA=$$EA(A,61,2) G ISKA1
 ;
 S ISKA=$E(A,7,8)
ISKA1 S ISKA1=$S(ISKA="00":"meqg",ISKA="01":"bx eg",ISKA="02":"yn eg",ISKA="03":"ln eg",ISKA="51":"bx kf",ISKA="52":"hia",ISKA=53:"yn kf",1:"")
 S ISKA1=$S($E(A,9,10)="50":"lh",$E(A,9,10)="51":"ag",1:"")_" "_ISKA1
 Q
 ;
SUGA(A)
 I SRW S SUGA=$$EA(A,63,1) Q
 ;
 S SUGA=$E(A,29)
 Q
 ;
 ;
MB(A) ;
 I SRW S MB=$$EA(A,65,1)
 ;
 S MB=$E(A,28)
MB1 S MB1=$S(MB=1:"y",MB=2:"c",MB=4:"cv",MB=5:"nv",1:"  ")
 Q
 ;
 ;
VW(GLOB) ;
 N (JB,%REM,GLOB) D ^%L1C
 D TV
 K ^TEMP($P)
 M ^TEMP($P,"S")=@$$^W4MAIN("TEMP")
 S %SCRN="SHVA"
 S %SC("MIUN")=""
 D ^%L1SC
 S %SCRN="SHVA1" D A^%L1SC
 S %GET="99 - qitcdl" D N^%L1GET
 I %S=99 S %SCRN="SHVA" D ^%L1SCPC S %SCRN="SHVA1",%L1SCPC(1)="",%L1SCPC("NODT")="" D ^%L1SCPC
 K @$$^W4MAIN("TEMP")
 Q
 ;
EA(TXT,N,D)
 Q $E(TXT,NP+N,NP+N+D-1)
