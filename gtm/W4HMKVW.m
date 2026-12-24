W4HMKVW ; [ 07.01.17 09:51 ] [ 06.01.17 18:18 ] [ 20.04.12 19:08 ] 
 N (JB,%ARG,%REM)
 N NOM S NOM=+$G(%ARG("NOM"))
 I 'NOM S ER="INVALIDINVOICENUMBER" G MSGER
 S KLIN=$$^W4GL("KLIN")
 S W4HSBYVW="",ER=""
 S CODDOC="HMK"
 I '$D(@KLIN@(CODDOC,NOM)) S ER="INVOICENOTEXIST" G MSGER
 ;
 S LK0=$G(^(NOM)) I LK0["+" Q
 S LKH=$$LK^W4LHB(LK0)
 I LKH="" S ER="INVOICENOTEXIST" G MSGER
 S STRING=LKH
 ;
 ;
 I $$HMK=1 D  I $L(ER) G MSGER ;-- YADANI
 .S %ARG("VD")="HMK"
 .D GLHB
 .S A=$G(@GLHB@(NOM,"HB"))
 .I A="" S ER="INVOICENOTEXIST"
 .S DAT=$$^%L1DC($P(A,"\",4),1)
 .D ^W4KOTHSB(NOM,LKH,DAT,$$VD^W4HSBYAD)
 .D GETHSB^W4HSBYVW("HMK",NOM)
 ;
 I $$HMK=2 D  I $L(ER) G MSGER ; --- MEFURETET
 .S NOMDOC=$P(LK0,"W",2) I 'NOMDOC S ER="INVOICENOTEXIST" Q
 .S %ARG("VD")="HMKI"
 .D GLHB
 .S A=$G(@GLHB@(NOMDOC))
 .I A="" S ER="INVOICENOTEXIST"
 .S DAT=$$^%L1DC($P(A,"\",4),1)
 .D ^W4KOTHSB(NOM,LKH,DAT,"HMK")
 ;
 D DAF1
 ;
 S %ARG("NOM")=+NOM_"HMK"
 S %ARG("LKH")=LKH
 D ^W4LCBCR
 ;
 Q
 ;
MSGER ;
 W "<script>",!
 W "MsgA('"_ER_"');",!
 W " Back()",!
 W "</script>",!
 Q
 ;
 ;
TD W "<td width=""30%"">"
 Q
 ;
DAF1 ;
 I $$HMK=1 D DAF1^W4HSBYAD(NOM)
 ;
 I $$HMK=2 D
 .N NOM,DOC S NOM=NOMDOC,DOC="HMK"
 .D DAF1^W4DOCVW
 Q
 ;
 ;
GLHB I $$HMK=1 D GLHB^W4HSBYAD Q
 I $$HMK=2 S GLHB=$$^W4GL("W4DOC")
 Q
 ;
GETHSB(NOM,LKH,DAT) ;
 N I,J,A,KLIN
 K CMNT,BFTAX,AFTAX,SHUM,BFMAM,MAM
 S (SHUM,BFMAM,MAM)=0
 S STRING=LKH
 S KLIN=$$^W4GL("KLIN")
 D GLHB
 F I=1:1 Q:'$D(@GLHB@(NOM,"HB",I))  D
 .S B=$G(^(I))
 .S CMNT(I)=$P(B,"\",2)
 .S BFTAX(I)=$P(B,"\"),BFMAM=BFMAM+BFTAX(I)
 .S AFTAX(I)=$P(B,"\",3),SHUM=SHUM+AFTAX(I)
 ;
 S MAM=SHUM-BFMAM
 Q
 ;
 ;
TBLCOPY ;
 W "<br>"
 N WD,WD1 S WD=55,WD1=30
 I $D(W4DOC) S WD=42,WD1=38
 W "<table width="""_WD_"%"" id=""tblcopy"" border=""0"" style=""visibility:hidden"" dir="""_$$^%W1DIR_""" width=""35%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td width="""_WD1_"%"">"_$$^%W1DICT("INVOICE2DATE")_"</td>",!
   ;
   W "<td>"
     W $$^W4SELDAT($$^%L1DC($H,1))
   W "</td>"
   ;
   I '$D(W4DOC) D
   .W "<td width=""27%"" >"
   .  W $$^%W1DICT("COPYSUMTOO")
   .  W "<input type=""checkbox"" id=""copysum"" >"
   .W "</td>"
   ;
   W "<td>"
     D ROUNDBUT^%W1JS("Do",$$^%W1DICT("DO"),"DoCopy('"_NOM_"')","color:green",",,,100")
   W "</td>"
  W "</tr>"
 W "</table>",!
 Q  ;
 ;
HMK(STAM) ;
 I $G(LK0)["W" Q 2
 Q 1
 
 
