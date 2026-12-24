W4HSVFK ;------------------ HAFKADOT -----------------------          [ 17.11.25 11:01 ] [ 16.09.25 11:01 ] [ 11.03.19 10:31 ] 
 ; --- INPUT - DAT
 ;----------------------------------------------------------
 ;^CHBANK(NUM,$$^%L1DC(LPR,2),BANK,SNIF,CHEK)=
 ;  TSH_"\"_DATZ_"\"_HESH_"\\"_TZ_"\"_KUP_"\"_MSHM_"\"_NSID
 ;----------------------------------------------------------
 ;
 I '$G(@$$^W4PL@("HSV","HFKT")) G JASHIR
 ;
 N I
 S NUM=0 F I=1:1 Q:'$D(@$$^W4GL("CHBANK")@(I))  D
 .I DAT=$$^%L1DC($P(^(I),"\",3),2) D HFK(I)
 ;
 G CAJAD
 ;---------------------
 ;
 ;
JASHIR ;
 N KPH S KPH=$G(@$$^W4PL@("HSV","KPH"))
 ;
 I '$G(@$$^W4PL@("MATB")) D
 .K SUM D SUM^W4HSV("F")
 .I KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("KUPA"),0,0,DT,0,DAT1,DAT1,"dcwtd onefn")
 .I 'KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("F"),0,0,DT,0,DAT1,DAT1,"dcwtd onefn")
 .
 .K SUM D SUM^W4HSV("FD")
 .I KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("KUPA"),0,0,DT,0,DAT1,DAT1,"lyz dcwtd onefn")
 .I 'KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("F"),0,0,DT,0,DAT1,DAT1,"lyz dcwtd onefn")
 ;
 I $G(@$$^W4PL@("MATB")) D
 .S SUMMTB=0 N HFK S HFK=""
 .N N S N="" F  S N=$O(@$$^W4GL("P1SUGM")@(N)) Q:N=""  Q:N'?1N.N  D
 ..D SUMMTB^W4HSV(N,$P($G(@$$^W4GL("P1SUGM")@(N)),"\",2))
 .
 .K SUM D SUM^W4HSV("F") S SUM=SUM-SUMMTB N II
 .I KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("KUPA"),0,0,DT,0,DAT1,DAT1,"dcwtd onefn")
 .I 'KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("F"),0,0,DT,0,DAT1,DAT1,"dcwtd onefn")
 .
 .K SUM D SUM^W4HSV("FD")
 .I KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("KUPA"),0,0,DT,0,DAT1,DAT1,"lyz dcwtd onefn")
 .I 'KPH D ZAP(TN("HFMZ"),SUM,HSB("BANK"),0,0,SUM,HSB("F"),0,0,DT,0,DAT1,DAT1,"lyz dcwtd onefn")
 ;
 ;
 K SUM
 D SUM("GO"),SUM("GDO")
 I KPH D ZAP(TN("HFCH"),SUM,HSB("BANK"),0,0,SUM,HSB("KUPA"),0,0,DT,0,DAT1,DAT1,"dcwtd wiy")
 I 'KPH D ZAP(TN("HFCH"),SUM,HSB("BANK"),0,0,SUM,HSB("G"),0,0,DT,0,DAT1,DAT1,"dcwtd wiy")
 ;
 K SUM D SUM("GM"),SUM("GDM")
 I $D(HSB("GM")),SUM D
 .I KPH D ZAP(TN("HFCH"),SUM,HSB("BANK"),0,0,SUM,HSB("KUPA"),0,0,DT,0,DAT1,DAT1,"dcwtd onefn wiy")
 .I 'KPH D ZAP(TN("HFCH"),SUM,HSB("BANK"),0,0,SUM,HSB("GM"),0,0,DT,0,DAT1,DAT1,"dcwtd onefn wiy")
 ;
CAJAD ;--------------------------- CA JAD HAFKADA ----------
 N DAT11 S DAT11=$$DAT11("I",DAT1)
 K SUM D SUM("I"),SUM("ID")
 I HSB("I")'="",HSB("IK")'="" D ZAP(TN("HFIJ"),SUM,HSB("I"),0,0,SUM,HSB("IK"),0,0,DT,0,DAT1,DAT11,"dcwtd 'ci hxk`yi")
 ;
 S DAT11=$$DAT11("J",DAT1)
 K SUM D SUM("J"),SUM("JD")
 I HSB("J")'="",HSB("JK")'="" D ZAP(TN("HFVJ"),SUM,HSB("J"),0,0,SUM,HSB("JK"),0,0,DT,0,DAT1,DAT11,"dcwtd 'ci l`k dfie")
 ;
 S DAT11=$$DAT11("K",DAT1)
 K SUM D SUM("K"),SUM("KD")
 I HSB("K")'="",HSB("KK")'="" D ZAP(TN("HFDJ"),SUM,HSB("K"),0,0,SUM,HSB("KK"),0,0,DT,0,DAT1,DAT11,"dcwtd 'ci qxpiic")
 ;
 S DAT11=$$DAT11("L",DAT1)
 K SUM D SUM("L"),SUM("LD")
 I HSB("L")'="",HSB("LK")'="" D ZAP(TN("HFAEJ"),SUM,HSB("L"),0,0,SUM,HSB("LK"),0,0,DT,0,DAT1,DAT11,"dcwtd 'ci AM.EXP.")
 ;
SHVA ;----------------------- SHVA HAFKADA -----------
 N DAT11 S DAT11=$$DAT11("I",DAT1)
 K SUM D SUM("V1"),SUM("V1D")
 I HSB("I")'="",HSB("IK")'="" D ZAP(TN("HFIA"),SUM,HSB("I"),0,0,SUM,HSB("IK"),0,0,DT,0,DAT1,DAT11,"dcwtd `ay hxk`xyi")
 ;
 S DAT11=$$DAT11("J",DAT1)
 K SUM D SUM("V2"),SUM("V2D")
 I HSB("J")'="",HSB("JK")'="" D ZAP(TN("HFVA"),SUM,HSB("J"),0,0,SUM,HSB("JK"),0,0,DT,0,DAT1,DAT11,"dcwtd `ay l`k dfie")
 ;
 S DAT11=$$DAT11("K",DAT1)
 K SUM D SUM("V3"),SUM("V3D")
 I HSB("K")'="",HSB("KK")'="" D ZAP(TN("HFDA"),SUM,HSB("K"),0,0,SUM,HSB("KK"),0,0,DT,0,DAT1,DAT11,"dcwtd `ay qxpiic")
 ;
 S DAT11=$$DAT11("L",DAT1)
 K SUM D SUM("V4"),SUM("V4D")
 I HSB("L")'="",HSB("LK")'="" D ZAP(TN("HFAEA"),SUM,HSB("L"),0,0,SUM,HSB("LK"),0,0,DT,0,DAT1,DAT11,"dcwtd `ay AM.EXP.")
 ;
 S DAT11=$$DAT11("M",DAT1)
 K SUM D SUM("V5"),SUM("V5D")
 I HSB("M")'="",HSB("MK")'="" D ZAP(TN("HFJCA"),SUM,HSB("M"),0,0,SUM,HSB("MK"),0,0,DT,0,DAT1,DAT11,"dcwtd `ay JCB")
 ;
 S DAT11=$$DAT11("N",DAT1)
 K SUM D SUM("V6"),SUM("V6D")
 I HSB("N")'="",HSB("NK")'="" D ZAP(TN("HFALA"),SUM,HSB("N"),0,0,SUM,HSB("NK"),0,0,DT,0,DAT1,DAT11,"dcwtd `ay ine`l")
 ;
 S DAT11=$$DAT11("O",DAT1)
 K SUM D SUM("V7"),SUM("V7D")
 I HSB("O")'="",HSB("OK")'="" D ZAP(TN("HFKK"),SUM,HSB("O"),0,0,SUM,HSB("OK"),0,0,DT,0,DAT1,DAT11,"dcwtd `ay mewcx`w")
 ;
 S DAT11=$$DAT11("Q",DAT1)
 K SUM D SUM("V9"),SUM("V9D")
 I HSB("Q")'="",HSB("QK")'="" D ZAP(TN("HFFI"),SUM,HSB("Q"),0,0,SUM,HSB("QK"),0,0,DT,0,DAT1,DAT11,"dcwtd `ay ihipt")
 Q
 ;
 ;
SUM(II) ;
 N N S:'$D(SUM) SUM=0
 S N="" F  S N=$O(@GLBL@(II,N)) Q:N=""  S SUM=SUM+$G(^(N))
 S SUM1=$J($G(SUM)*100/(100+GMAM),2,2),SUM2=SUM-SUM1
 Q
 ;
ZAP(TN,SH1,H1,SH2,H2,SZ1,Z1,SZ2,Z2,TD2,TD1,DAT1,DAT2,TXT) ;*** LEV 05/12/15 TD1,TD2 --> TD2,TD1
 D ZAP^W4HSV(TN,SH1,H1,SH2,H2,SZ1,Z1,SZ2,Z2,TD2,TD1,DAT1,DAT2,TXT)
 Q
 ;
 ;
HFK(NUM) ;
 N DATHF,SUM1,LPR,BANK,SNIF,CHECK,SUMCH
 N CHBANK S CHBANK=$$^W4GL("CHBANK")
 S DATHF=$TR($P(@CHBANK@(NUM),"\",3),"./",""),SUMCH=0
 ;
 S SUM1=$P(^(NUM),"\",4) ;-- MEZUMAN HAFKADA
 D ZAP(TN("HFMZ"),SUM1,HSB("BANK"),0,0,SUM1,HSB("F"),0,0,DT,NUM,DATHF,DATHF,"dcwtd onefn")
 ;
 S LPR="" F  S LPR=$O(@CHBANK@(NUM,LPR)) Q:LPR=""  D  ; ----------- CHECKS
 .S BANK="" F  S BANK=$O(@CHBANK@(NUM,LPR,BANK)) Q:BANK=""  D
 ..S SNIF="" F  S SNIF=$O(@CHBANK@(NUM,LPR,BANK,SNIF)) Q:SNIF=""  D
 ...S CHECK="" F  S CHECK=$O(@CHBANK@(NUM,LPR,BANK,SNIF,CHECK)) Q:CHECK=""  D
 ....N A,SUM1,DATP,BSN,DATZ
 ....S A=^(CHECK) I A D
 .....S SUM1=A
 .....S DATP=$TR($$^%L1DC(LPR,1),".","")
 .....S DATZ=$TR($$^%L1DC($P(A,"\",2),1),".","")
 .....I $$^%L1DC(DATP,3)>$$^%L1DC(DATHF,3) D  ;--- CHECK DACHUJ
 ......S BSN=$TR($J($E(BANK,1,2),2)," ",0)_$TR($J($E(SNIF,1,3),3)," ",0)
 ......D ZAP(TN("HFCH"),SUM1,HSB("BANK"),0,0,SUM1,HSB("G"),0,0,CHECK,BSN,DATZ,DATP,"dcwtd wiy")
 .....I $$^%L1DC(DATP,3)'>$$^%L1DC(DATHF,3) D  ;--- CHECK MEZUMAN
 ......S SUMCH=SUMCH+SUM1
 ;
 D ZAP(TN("HFCH"),SUMCH,HSB("BANK"),0,0,SUMCH,HSB("G"),0,0,DT,NUM,DATHF,DATHF,"dcwtd onefn wiy")
 Q
 ;
 ;
DAT11(SUG,DAT1) ;
 N DAT11
 S DAT1=$TR(DAT1,".","")
 S DAT1=$TR(DAT1,"/","")
 D  Q DAT11
 .S DAT11=$S($E(DAT1,1,2)<16:"02",1:$S(SUG="K":15,1:"08"))
 .S DAT11=DAT11_$TR($J($S($E(DAT1,3,4)<12:$E(DAT1,3,4)+1,1:1),2)," ",0)
 .S DAT11=DAT11_$TR($J($S($E(DAT1,3,4)<12:$E(DAT1,5,6),1:$E(DAT1,5,6)+1),2)," ",0)
 Q
 
 
 
 
 
