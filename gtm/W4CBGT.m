W4CBGT(STRING,CODDOC,NUMBER) ; [ 01.08.18 16:50 ] [ 30.11.11 14:35 ] [ 19.01.11 18:07 ] 
 ;-------------------------------------------------------
 ;OUT : DAT2,DAT21,MZMN,MZMOLD,MASMK,SUMCH,SUMCHO,SUMCHM
 ;      DAT0,LKH1,PRATIM,CAV,SUMTZ1,ITRA,ITRA1
 ;      ^MBG
 ;--------------------------------------------------------
 N (JB,%ARG,%REM,STRING,CODDOC,NUMBER,VTS,CAV,MZMN,MASMK,SUMCH,SUMCHO,SUMCHB,SUMTZ1,PRATIM,ITRA)
 S KLF=$G(@$$^W4GL("KLF")@(STRING,CODDOC,NUMBER))
 S KLFV=$$^W4GL("KLF")_"(STRING,CODDOC_""V"",NUMBER)"
 S KLFP=$G(@$$^W4GL("KLF")@(STRING,CODDOC_"P",NUMBER))
 ;
 I CODDOC="HMK" D
 .S KLF=$G(@$$^W4GL("KLF")@(STRING,CODDOC,NUMBER,"CB"))
 .S KLFV=$$^W4GL("KLF")_"(STRING,CODDOC,NUMBER,""CBV"")"
 .S KLFP=$G(@$$^W4GL("KLF")@(STRING,CODDOC,NUMBER,"CBP"))
 ;
 S DAT2=$P(KLF,"\",4)
 S DAT21=$$^%L1DC(DAT2,1)
 S (MZMN,MZMOLD)=$P(KLF,"\",2)
 S MASMK=$P(KLF,"\",9)
 S SUMCH=$P(KLF,"\",6)
 S SUMCHB=$P(KLF,"\",8)
 S SUMCHO=SUMCH-SUMCHB
 S DAT0=$$^%L1DC($$^%L1DC($H,1),2)
 S LKH1=$$LKH^W4L(STRING)
 S PRATIM=KLFP
 ;
 I CODDOC="CB" D KLOST
 ;
 D
 .N II F II="VTS","VTS1","SUGI","SUGA","PN","PN1","PC","PC1","CAV" K @II
 .;
 .I $D(@KLFV)=1 D
 ..S CAV=0 D ^W4GTVCH(@KLFV,"V")
 ..I $E(VTS)="$" S VTS=$E(VTS,2,6) Q:VTS=""
 ..D CAV
 .I $D(@KLFV)>9 D
 ..N N S N="" F  S N=$O(@KLFV@(N)) Q:N=""  D
 ...D ^W4GTVCH($G(@KLFV@(N)),"V")
 ...I $E(VTS)="$" S VTS=$E(VTS,2,6) Q:VTS=""
 ...D CAV
 ...F II="VTS","VTS1","SUGI","SUGA","PN","PN1","PC","PC1","CAV" D
 ....S @II@(N)=$G(@II)
 ;
 S SUMTZ1=$J(+KLF,2,2)
 ;
 I CODDOC="CB" D
 .I $G(%ARG("ITRA")) S ITRA=$J(ITRA1-SUMTZ1,2,2)
 .K @$$^W4MAIN("MBG")
 .N I F I=1:1 Q:'$D(@$$^W4GL("KLF")@(STRING,CODDOC,NUMBER,I))  D
 ..S @$$^W4MAIN("MBG")@(I)=$G(@$$^W4GL("KLF")@(STRING,CODDOC,NUMBER,I))
 Q
 ;
 ;
KLOST ;
 I '$G(%ARG("ITRA")) Q
 K KLOST,KLOSTP
 S KLOSTP("CD")=CODDOC,KLOSTP("N")=NUMBER
 I $G(@$$^W4PRM@("ITRAHZ")) G KLOST1
 S ITRA1=$$CBH^W4KLOST(STRING,$$^%L1DC(DAT21,3))
 Q
 ;
KLOST1 D ^W4KLOST
 Q
 ;
 ;
CAV ; VTS,SUG21,PN,P1,PC,CAV --> VTS1,SUGI,SUGA,PN1,P11,PC1
 ;---------------------------------------------------------
 I $E(VTS)="$" S VTS=$E(VTS,2,6)
 S VTS1=$S(VTS="V1":"hxk`xyi",VTS="V2":"dfie",VTS="V3":"qxpiic",VTS="V4":"AM.EXP",1:"")
 S SUGI=$S(SUG21=1:" daeg",SUG21=2:"lehia",SUG21=3:"zekf",SUG21=5:"zvle`n",1:"     ")
 S SUGA=$S(SUG1=1:"  libx",SUG1=2:"30 qelt",SUG1=3:"hicxw`xyi",SUG1=4:"minelyz",SUG1=5:" cgein",1:"      ")
 S PN1=PN,P11=$J(P1*.01,2,2),PC1=$J(PC*.01,2,2),CAV=$J(CAV,2,2)
 S:'PN1 PN1=1 S:'PC1&'P11 P11=CAV
 Q
 
 
 
 
 
 
 
 
 
