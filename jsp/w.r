%RO Routine Output Utility
GT.M 17-JUN-2007 14:55:38
%L1FRM
%L1FRM ;                                                                                                                       [ 12.06.07 07:22 ] [ 06.05.07 07:30 ] [ 20.04.07 18:42 ]
PRS(%TXT,%MKT,%RZD) ;
 N %I,%NM F %I=1:1:$L(%MKT,%RZD) S %NM=$P(%MKT,%RZD,%I) I %NM'?.P S @%NM=$P(%TXT,%RZD,%I)
 Q
SET1(%MKT,%VRB,%RZD) ;
 N %I,%NM F %I=1:1:$L(%MKT,%RZD) S %NM=$P(%MKT,%RZD,%I) I %NM'?.P,$D(@%NM) S $P(@%VRB,%RZD,%I)=@%NM
 Q
SET(%VR1,%STR1,%RZD1,%VR2,%STR2,%RZD2) ;
 N %I,%NM,%L1FRM
 F %I=1:1:$L(%STR1,%RZD1) D
 .S %NM=$P(%STR1,%RZD1,%I) I %NM'?.P S %L1FRM("SET",%NM)=$P($G(%VR1),%RZD1,%I)
 F %I=1:1:$L(%STR2,%RZD2) D
 .S %NM=$P(%STR2,%RZD2,%I) I %NM'?.P,$D(%L1FRM("SET",%NM)) D
 ..S $P(@%VR2,%RZD2,%I)=%L1FRM("SET",%NM)
 Q
HBR(TXT,LN) ;
 I $G(%ENGLISH),TXT'?.P.N1"."1N.N S TXT=$E(TXT,1,LN)_$J("",LN-$L(TXT)) Q TXT
 S TXT=$J($E(TXT,$L(TXT)-LN+1,$L(TXT)),LN) Q TXT
ENG(TXT,LN) ;
 S TXT=$E(TXT,1,LN)_$J("",LN-$L(TXT)) Q TXT
NULL(TXT) ; --------- DELETE LEADING ZEROES
 N I F I=1:1:$L(TXT)+1 Q:$E(TXT,I)'=0
 S TXT=$E(TXT,I,255) Q TXT
CENTR(TXT,LN) ;
 N RV S RV=LN-$L(TXT)\2+$L(TXT)
 S TXT=$J(TXT,RV)_$J("",LN-RV) Q TXT
CENTRB(TXT,LN) ;---- CENTER FOR BIG LETEERS
 Q $J("",LN-($L(TXT)*2)\4)_TXT
SPR(TXT) ;      ---- CLEAR RIGHT SPACE
 N I F I=$L(TXT):-1:1 Q:$E(TXT,I)'=" "
 S TXT=$E(TXT,1,I) Q TXT
SPL(TXT) ;      ---- CLEAR LEFT SPACE
 N I F I=1:1:$L(TXT) Q:$E(TXT,I)'=" "
 S TXT=$E(TXT,I,$L(TXT)) Q TXT
SPA(TXT) ;      ---- CLEAR RIGHT & LEFT SPACE
 S TXT=$$SPL(TXT) S TXT=$$SPR(TXT) Q TXT
SPC(TXT) ;     TXT --> T X T
 N I,TXT1 S TXT1="" F I=1:1:$L(TXT) S TXT1=TXT1_$E(TXT,I)_" "
 S TXT=TXT1 Q TXT
SP1(TXT) ;TXT   TXT -> TXT TXT
 N I,TXT1,FL S TXT1="",FL=1 F I=1:1:$L(TXT) D
 .S FL=$S($E(TXT,I)=" ":FL-1,1:2) S:FL<0 FL=0
 .I FL S TXT1=TXT1_$E(TXT,I)
 Q TXT1
L(ST,%D1,%D2) ;-- LENGTH OF LINE (B+N), %D1'=%D2
 N L,N,%I,ST1 S L=0
 I %D1=%D2 D  Q L
 .F %I=1:1:$L(ST,%D1)  S L=L+($L($P(ST,%D1,%I))*$S(%I#2:1,1:2))
 S L=$L($P(ST,%D1)),%I=2,N=""
L1 S ST1=$P(ST,%D1,%I) I $L(ST1)=0 Q L
 S ST1=$P(ST1,%D2)
 S L=L+($L(ST1)*2)+$L($P($P(ST,%D2,%I),%D1))
 S %I=%I+1 G L1
RPL(TXT,%S1,%S2) ;  --- %S1 --> %S2
 N TXT1,I S TXT1="" I %S1="" Q TXT
 F I=1:1:$L(TXT,%S1) S TXT1=TXT1_$P(TXT,%S1,I)_$S($P(TXT,%S1,I,255)[%S1:%S2,1:"")
 Q TXT1
RPLA(%TXT,%ARR,%DLM1,%DLM2) ; %TXT[(DLM1+SUBSTR+DLM2) -->- %ARR(<SUBSTR>)
 N TXT1,TXT2,TXT3,I,IND S TXT1=%TXT,I=1 I %TXT="" Q TXT1
 I %TXT'[%DLM1!(%TXT'[%DLM2)!($D(@%ARR)<10) Q TXT1
 S TXT1=$P(%TXT,%DLM1)
RPLA1 S IND=$P($P(%TXT,%DLM1,I+1),%DLM2),TXT3=$P($P(%TXT,%DLM2,I+1),%DLM1)
 I IND'="",$D(@%ARR@(IND)) S TXT1=TXT1_@%ARR@(IND)_TXT3
 E  S TXT1=TXT1_%DLM1_IND I $L(%TXT,%DLM2)>I S TXT1=TXT1_%DLM2_TXT3
 S I=I+1 I $L(%TXT,%DLM1)'>I Q TXT1
 G RPLA1
CLWEB(TXT) ;
 N TXT1 S TXT1=$$RPL^%L1FRM(TXT," ","%20")
 S TXT1=$$RPL(TXT1,"""","%22")
 S TXT1=$$RPL(TXT1,"\","%5C")
 S TXT1=$$RPL(TXT1,"/","%2F")
 S TXT1=$$RPL(TXT1,"~","%7E")
 S TXT1=$$RPL(TXT1,"'","%27")
 Q TXT1
ESC(TXT,ESCY) ;
 N TXT1,I,X S I=1,TXT1="",X=1,TXT=TXT_" "
ESC1 F I=I:1:$L(TXT) Q:$E(TXT,I)'=" "
 I I=$L(TXT) Q TXT1
 S TXT1=TXT1_$C(27,91)_ESCY_";"_I_"H"
 S X=I
 F I=I:1:$L(TXT) Q:$E(TXT,I)=" "
 D ESC2 I I=$L(TXT) Q TXT1
 S X=I G ESC1
ESC2 S TXT1=TXT1_$E(TXT,X,I-($E(TXT,I)=" "))
 Q
H2U(TXT) ;
 I $$^%W1LNG'="H" Q TXT
 N I,J,OU,HB,HB1,EN,W,WW,WRD,A,IW,IWW,SC,H,OU,H2U S OU=""
 S HB=0,HB1=0,W="",IW=0,SC=0
 F J=96:1:122 S H2U($C(J))="&#"_(J+1392)_";"
 ;
 F J=1:1:$L(TXT) D
 .S A=$E(TXT,J) I $D(H2U(A)) S HB1=1
 S OU="" I HB1 F J=1:1:$L(TXT) D
 .S A=$E(TXT,J)
 .I ":;,-"[A,J<$L(TXT) D  Q
 ..S OU=OU_$$ASP(TXT,J,A)
 .I A="/",J>1,J<$L(TXT),$E(TXT,J-1)'?1N,$E(TXT,J+1)'?1N.N D  Q
 ..S OU=OU_$$ASP(TXT,J,A)
 .
 .I "{[("[A,J<$L(TXT) D  S OU=OU_$$ASP(TXT,J,A) S SC=SC+1 Q
 ..I $G(H(SC)) D
 ...I A="{" S A="}" Q
 ...I A="[" S A="]" Q
 ...I A="(" S A=")" Q
 .I "}])"[A D  S OU=OU_$$ASP(TXT,J,A) S:SC>0 SC=SC-1 Q
 ..I $G(H(SC)) D
 ...I A="}" S A="{" Q
 ...I A="]" S A="[" Q
 ...I A=")" S A="(" Q
 .
 .S OU=OU_A
 .I $D(H2U(A)) S H(SC)=1
 I HB1 S TXT=OU,OU=""
 ;
 F J=1:1:$L(TXT) D
 .S A=$E(TXT,J)
 .I $D(H2U(A)) D  S HB=1 Q
 ..S W=H2U(A)_W
 .I A="""" D  Q
 ..I HB S W="&#34;"_W Q
 ..S W=W_"&#34;"
 .I A=" " D  Q
 ..S IW=IW+1,WRD(IW)=W,W="",WRD(IW,"HB")=HB,WRD("HB","A")=A,HB=0
 .S W=W_A
 I W'="" S IW=IW+1,WRD(IW)=W,WRD(IW,"HB")=HB
 ;
 S WW="",HB=0,IWW=0
 ;
 F I=2:1:IW D
 .I '$G(WRD(I,"HB")),WRD(I)'?1U.U S WRD(I,"HB")=WRD(I-1,"HB")
 ;
 F I=1:1:IW D
 .I WRD(I,"HB") D:'HB  S WW(IWW)=WRD(I)_" "_WW(IWW) Q
 ..S IWW=IWW+1,WW(IWW)="",HB=1
 .I 'WRD(I,"HB") D:HB!(I=1)  S WW(IWW)=WW(IWW)_WRD(I)_" " Q
 ..S IWW=IWW+1,WW(IWW)="",HB=0
 ;
 F I=1:1:IWW S OU=OU_WW(I)_" "
 ;
 ;
 S OU=$$SPA^%L1FRM(OU)
 ;
 Q OU
ASP(TXT,J,A) ;
 Q $S($E(TXT,J-1)'=" "&(J>0):" ",1:"")_A_$S($E(TXT,J+1)'=" "&(J<$L(TXT)):" ",1:"")
 ;
WDOP(TXT,DL) ;
 Q $J(TXT,DL)
 ;;Q $$RPL^%L1FRM($J(TXT,DL)," ","%20")
INV(TXT) ;
 N TXT1,I S TXT1="" F I=1:1:$L(TXT) S TXT1=$E(TXT,I)_TXT1
 Q TXT1
INVD(TXT,D1,D2) ;
 N TXT1,I S TXT1="" F I=1:1:$L(TXT,D1) S TXT1=$P(TXT,D1,I)_D2_TXT1
 Q $E(TXT1,1,$L(TXT1)-1)
INVH(TXT) ;
 N I,J,HB,W,TXT1
 S TXT1=""
 N I F I=1:1:$L(TXT," ") D
 .S W=$P(TXT," ",I)
 .S HB=0 F J=1:1:$L(W) I $$INVHB($A($E(W,J))) S HB=1 Q
 .S TXT1=$S(HB:$$INV(W),1:W)_" "_TXT1
 Q $$SPA(TXT1)
INVHBW(TXT) ;
 N TXT1,TXT2,I,I1,A,B,TS0,TS1,TSS,HB,HB0
 S HB=0,HB0=0 S TXT0=""
 F I=1:1:$L(TXT) Q:$A($E(TXT,I))>95
 S TXT0=$E(TXT,1,I-1),TXT=$E(TXT,I,$L(TXT))
 S I=0,TXT1="",TXT2="" D ^%L1TS
INVHBW1 S I=I+1 I I>$L(TXT) D INVHBW2 G INVHBWE
 S A=$A($E(TXT,I))
 ;I $$INVEN(A) S HB0=HB,HB=0
 I '$$INVHB(A) S HB0=HB,HB=0
 I $$INVHB(A) S HB0=HB,HB=1
 I A>31&(A<48)!(A=58)!(A=124) D
 .F I1=I+1:1 Q:$E(TXT,I1)'=" "
 .;I $$INVEN($A($E(TXT,I1))) S HB=0 Q
 .I '$$INVHB($A($E(TXT,I1))) S HB=0 Q
 .I $$INVHB($A($E(TXT,I1))) S HB=1
 I HB0'=HB,HB,$L(TXT2) S TXT1=$C(A)_TXT2_TXT1 S TXT2="" G INVHBW1
 I HB0'=HB,'HB,$L(TXT2) S TXT1=$C(A)_TXT2_TXT1 S TXT2="" G INVHBW1
 I HB S TXT2=$C(A)_TXT2 G INVHBW1
 S TXT2=TXT2_$C(A) G INVHBW1
INVHBWE Q $TR(TXT1,TS0,TS1)
 ;
INVHBW2 N I2 S HB=0 F I2=1:1:$L(TXT2) I $$INVHB($A($E(TXT2,I2))) S HB=1 Q
 I $L(TXT2),'HB S TXT1=TXT0_TXT1_TXT2 S TXT2="" Q
 I $L(TXT2),HB S TXT1=TXT0_TXT2_TXT1 S TXT2=""
 Q
INVEN(A) ;
 I A>47&(A<58)!(A>64&(A<91))!(A=124) Q 1
 Q 0
INVHB(A) I A>95&(A<123) Q 1
 I A>127&(A<155) Q 1
 I A>223&(A<251) Q 1
 Q 0
INVEH(TXT) ;
 N A S A=$$SPL(TXT)
 Q A_$J("",$L(TXT)-$L(A))
CLST(ST,%B,%N) ;
 S %PRW1=0
 I '$D(%LIGHT1) D ^%L1C
 I '$D(TSS)!'$D(TS0) D ^%L1TS
 I ST[%CLI S ST=$$RPL^%L1FRM(ST,%CLI,%B),%PRW1=1
 I ST[($C(27,91,48,109)) S ST=$$RPL^%L1FRM(ST,$C(27,91,48,109),%N) S %PRW1=0
 I ST[$TR($C(27,91,48,109),TS0,TSS) S ST=$$RPL^%L1FRM(ST,$TR($C(27,91,48,109),TS0,TSS),%N) S %PRW1=0
 I ST[$TR(%CLI,TS0,TSS) S ST=$$RPL^%L1FRM(ST,$TR(%CLI,TS0,TSS),%B),%PRW1=1
 I ST[$TR($C(27,91,48,109),TS0,TSS) S ST=$$RPL^%L1FRM(ST,$TR($C(27,91,48,109),TS0,TSS),%N) S %PRW1=0
 I ST[%CL0,%CL0'="" S ST=$$RPL^%L1FRM(ST,%CL0,"")
 I ST[$TR(%CL0,TS0,TSS),%CL0'="" S ST=$$RPL^%L1FRM(ST,$TR(%CL0,TS0,TSS),"")
 I ST[%HBR S ST=$$RPL^%L1FRM(ST,%HBR,"")
 I ST[%ENG S ST=$$RPL^%L1FRM(ST,%ENG,"")
 I ST[%LIGHT1 S ST=$$RPL^%L1FRM(ST,%LIGHT1,"")
 I ST[$TR(%LIGHT1,TS0,TSS) S ST=$$RPL^%L1FRM(ST,$TR(%LIGHT1,TS0,TSS),"")
 I %PRW1 S ST=ST_%N S %PRW1=0
 Q ST
CLA(ST) ;--- >64,<122
 N ST1,%I S ST1="" F %I=1:1:$L(ST) I $A($E(ST,%I))'<32,$A($E(ST,%I))'>122 S ST1=ST1_$E(ST,%I)
 Q ST1
MC(%ST1,%D1,%ST2,%D2) ;-- PECHAT LEFI MACKET
 N %MP,%I,%ST3 S %ST3=" "
 F %I=1:1:$L(%ST1,%D1)  S %RV=$P(%ST1,%D1,%I) S %ST3=%ST3_$J(%RV,$L($P(%ST2,%D2,%I+1)))_" "
 Q $E(%ST3,1,$L(%ST3)-1)
MCH(%ST1,%D1,%ST2,%D2) ; -- PECHAT LEFI MACKET (AFUH)
 N %MP,%I,%ST3 S %ST3=" "
 F %I=1:1:$L(%ST1,%D1)  S %RV=$P(%ST1,%D1,$L(%ST1,%D1)-%I+1) S %ST3=%ST3_$$HBR^%L1FRM(%RV,$L($P(%ST2,%D2,%I+1)))_" "
 Q $E(%ST3,1,$L(%ST3)-1)
FNDARR(%REF,%VL,%PR) ;
 S %IND=""
 N %N,%OK S %N="",%OK=0 F  S %N=$O(@%REF@(%N)) Q:%N=""  D  Q:%OK
 .I '$G(%PR),@%REF@(%N)=%VL S %OK=1 Q
 .I '$G(%PR),@%REF@(%N)[%VL S %OK=1 Q
 I %OK S %IND=%N
 Q %OK_"\"_%IND
 ;
DLG(%FRAZA,%DLG) ;------------ %FRAZA --> %CHAST(1-%KSS) LEFI %DLG
 I '$G(%NR) S %NR=1
 N %I,%POZ K %CHAST(%NR)
 S %I=0 G DELGEND1:$L(%FRAZA)'>%DLG
DELGC F %POZ=$L(%FRAZA)-%DLG+1:1:$L(%FRAZA) G DLG1:",:;?!-  "[$E(%FRAZA,%POZ)
 S %I=%I+1,%CHAST(%NR,%I)="-"_$E(%FRAZA,$L(%FRAZA)-%DLG+2,$L(%FRAZA)),%FRAZA=$E(%FRAZA,1,$L(%FRAZA)-%DLG+1) G DELGEND1
DLG1 S %I=%I+1,%CHAST(%NR,%I)=$J($E(%FRAZA,%POZ,$L(%FRAZA)),%DLG)
 S %FRAZA=$E(%FRAZA,1,%POZ-1)
DELGEND1 G:$L(%FRAZA)>%DLG DELGC
 S %KSS=%I+1,%CHAST(%NR,%KSS)=$J(%FRAZA,%DLG)
 Q
 

%L1WEBHD
%L1WEBHD(KOT,PRM) ; [ 16.06.07 15:19 ] [ 15.06.07 08:38 ] [ 14.06.07 07:45 ]
 I $G(PRM)["S" W "Session ID="_$G(JB,"?")_"<br>",!
 W "<table class=""hd"" width=100% border=""1"">",!
 W "<tr><td>"_$S($G(PRM)["T":$$H2U^%L1FRM(KOT),1:$$^%W1DICT(KOT))_"</td></tr>",!
 W "</table>",!
 Q
STYLE(CLS,BC,FC,SZ,AL) ;
 I '$D(CLS) S CLS=""
 I '$D(BC) S BC="#000088"
 I '$D(FC) S FC="#FFFFFF"
 I '$D(SZ) S SZ="24pt"
 I '$D(AL) S AL="center"
 W "<style type=""text/css"">",!
 W $S(CLS="":"table {",1:"."_CLS_" {")
 W "   background-color:"_BC_";",!
 W "   color:"_FC_";",!
 W "   font-size:"_SZ_";",!
 W "   text-align:"_AL,!
 W "}"
 W "</style>"
 Q
 
 
 
 
 
 
 
 
 
 
 
 

%L1WEBJS
%L1WEBJS(FILE,TITLE,KOT) ; [ 28.04.07 16:10 ] [ 06.04.07 11:53 ] [ 05.04.07 21:53 ]
 S FFILE=$$FULL(FILE)
 I $$^%L1ZOS(10,FFILE)>0 U 0 W !!," FILE "_FFILE_" EXIST ! " H 1 Q
 O FFILE:(WRITE:NEWVERSION:REWIND)
 U FFILE
 W "<html>",!
 W "<head>",!
 W "<title>"_TITLE_"</title>",!
 W "<link rel=""stylesheet"" type=""text/css"" href=""jsp.css"" />",!
 W "</head>",!
 W "<body>",!
 W "<%@ taglib uri=""http://cav.co.il/taglibs/mumps"" prefix=""m"" %>",!
 W "<m:session namespace=""USER"">",!
 W "<%@ include file=""w1jbarg.jsp"" %>",!
 W "<m:if expr=""'$D(JB)"" >",!
 W "  <m:setSessionId expr='$$^%W1SsID(""W1TOT"")' />",!
 W "</m:if>",!
 W "<m:exec expr='D ^%L1WEBHD("""_$TR(KOT,"""","&#34;")_""",""H"")' />",!
 W "</m:session>",!
 W "</body>",!
 W "</html>",!
 C FFILE
 Q
PATHJSP(STAM) ;
 N PJSP S PJSP=$G(^P1PRM("JSP"))
 I $E(PJSP,$L(PJSP))'="/" S PJSP=PJSP_"/"
 Q PJSP
FULL(FILE) ;
 N FFILE
 S %PATHJSP=$$PATHJSP
 S FILE=$$FUNC^%LCASE(FILE)
 I FILE'["." S FILE=FILE_".jsp"
 S FFILE=%PATHJSP_FILE
 Q FFILE
 
 
 
 
 

%L1WEBMN
%L1WEBMN(PKG,MENU) ; [ 17.04.07 11:02 ] [ 12.04.07 13:23 ] [ 05.04.07 17:33 ]
 N (PKG,MENU,LNG,JB)
 N I,N,MN,IM
 S HBL=$G(^W1DICT) I HBL="" S HBL="H"
 S I=0 K MN,MP
 S N="" F  S N=$O(^WBMENU(PKG,MENU,N)) Q:N=""  D
 .I $D(^WBMENU(PKG,MENU,N,"US")) S @("US=^WBMENU(PKG,MENU,N,""US"")") Q:'US
 .S I=I+1,MN(I)=^WBMENU(PKG,MENU,N,"LNG",LNG)
 .S MA(I)=^WBMENU(PKG,MENU,N,"ADR") ;_"?JB="_$G(JB,"?")
 S IM=I
 ;
 D WMN(MN,MA,HBL)
 Q
 ;
WMN(MN,MA,HBL) ;
 N MN1,MA1
 M MN1=MN
 I '$D(HBL) S HBL=1
 N I,CLSMN,HREF,IM
 S IM=$O(MN(999),-1)
 S CLSMN=$S(HBL:"menuh",1:"menu")
 W "<p></p>",!
 W "<div align=""center"">",!
 W "<table class="""_CLSMN_""" width=""50%"""
 ;;I HBL W " DIR=""RTL"""
 W " >",!
 N I1 S I1=0
 F I=1:1:IM D
 .I HBL S MN1(I)=$$H2U^%L1FRM(MN(I))
 .S MN1(I)=$$SPA^%L1FRM(MN1(I))
 .N JSP,PRM S JSP=$P(MA(I),"?")
 .S PRM=$P(MA(I),"?",2,25)
 .S MA1(I)=$$FUNC^%LCASE(JSP) I PRM'="" S MA1(I)=MA1(I)_"?"_PRM
 .S HREF="<a href="""_MA1(I)_""" target=""_blank"">"
 .I $E(MN1(I))="~" W "<tr><td colspan=""2"" style=""background-color:000088; text-align:center; color:white""><p style=""border-style:ridge"">"_$E(MN1(I),2,255)_"</p></td></tr>",! Q
 .S I1=I1+1
 .W "<tr><td width=""90%"">"_HREF_MN1(I)_"</a></td><td>"_"."_I1_"</td>",!
 W "</table>",!
 W "</div>",!
 W "<p></p>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1ARG
%W1ARG ; [ 30.05.07 19:57 ] [ 27.05.07 18:34 ] [ 25.04.07 10:06 ]
 N %NN
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  I %NN?."%"1U.E D
 .I %NN?1U.U1"dd" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),1,2)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"mm" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),3,4)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"yy" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),5,6)=%ARG(%NN) K %ARG(%NN)
 ..S %ARG($E(%NN,1,$L(%NN)-2),"D")=""
 .I %NN?1U.U1"mn" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),3,4)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"hr" D  Q
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),1,2)=%ARG(%NN) K %ARG(%NN)
 ..S %ARG($E(%NN,1,$L(%NN)-2),"T")=""
 .
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  I %NN?."%"1U.E D
 .I $D(%ARG(%NN,"D")) S @%NN=$E(%ARG(%NN),1,2)_"."_$E(%ARG(%NN),3,4)_"."_$E(%ARG(%NN),5,6) Q
 .I $D(%ARG(%NN,"T")) S @%NN=$E(%ARG(%NN),1,2)_":"_$E(%ARG(%NN),3,4) Q
 .S @%NN=%ARG(%NN)
 Q
KILL ;
 N %NN
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  I %NN?."%"1U.E I %NN'="JB" K @%NN
 K %ARG
 Q
PCPRM(JB) ;
 N %NN
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  D
 .I %NN?1U.U1"dd" D
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),1,2)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"mm" D
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),3,4)=%ARG(%NN) K %ARG(%NN)
 .I %NN?1U.U1"yy" D
 ..S $E(%ARG($E(%NN,1,$L(%NN)-2)),5,6)=%ARG(%NN) K %ARG(%NN)
 ..S %ARG($E(%NN,1,$L(%NN)-2),"D")=""
 ;
 S %NN="" N DT F  S %NN=$O(%ARG(%NN)) Q:%NN=""  I $D(%ARG(%NN,"D")) D  S %ARG(%NN)=DT
 .S DT=%ARG(%NN)
 .I $E(%NN,1,2)="ME",DT="" Q
 .I $E(%NN,1,2)="AD",DT=99999 Q
 .S DT=$$^%L1DC(DT,3)
 ;
 S %NN="" F  S %NN=$O(%ARG(%NN)) Q:%NN=""  D
 .S ^W1PCPRM(JB,"VAL",%NN)=$G(%ARG(%NN))
 .S @%NN=%ARG(%NN)
 Q
 
 
 
 
 
 
 
 
 
 
 

%W1COOK
%W1COOK ; [ 10.04.07 14:01 ] [ 09.04.07 21:13 ] [
 W "<script type=""text/javascript"">",!
 W "function getCookie(c_name)",!
 W "{",!
 W " if (document.cookie.length>0)",!
 W "  {",!
 W "   c_start=document.cookie.indexOf(c_name + ""="")",!
 W "   if (c_start!=-1)",!
 W "    {",!
 W "     c_start=c_start + c_name.length+1",!
 W "     c_end=document.cookie.indexOf("";"",c_start)",!
 W "     if (c_end==-1) c_end=document.cookie.length",!
 W "       return unescape(document.cookie.substring(c_start,c_end))",!
 W "    }",!
 W "  }",!
 W "return """"",!
 W "}",!
 W !
 W "function setCookie(c_name,value,expiredays)",!
 W "{",!
 W " var exdate=new Date()",!
 W " exdate.setDate(exdate.getDate()+expiredays)",!
 W " document.cookie=c_name+ ""="" +escape(value)+",!
 W " ((expiredays==null) ? """" : "";expires=""+exdate.toGMTString())",!
 W "}",!
 W !
 W "function SessionID()",!
 W "{",!
 W "var SID",!
 W " SID=getCookie('ssid')",!
 W " if (SID=null && SID="""")",!
 W "    {",!
 W "      SessionID=5",!
 W "      setCookie('ssid',SID,1)",!
 W "    }",!
 W " return SID",!
 W "}",!
 W "</script>",!
Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1DAT
%W1DAT(COD,DT,TXT) ; [ 13.06.07 19:11 ] [ 12.06.07 15:08 ] [ 10.05.07 13:35 ]
 N WD,DD,MM,YY S WD=30
 I $G(DT)="" S DD="" S MM=$ZD($H,"MM"),YY=$ZD($H,"YY")
 I $G(DT)="-" S (DD,MM,YY)=""
 I $G(DT)?2N1"."2N1"."2N D
 .S DD=$P(DT,".",1)
 .S MM=$P(DT,".",2)
 .S YY=$P(DT,".",3)
 I $G(DT)?5N D
 .S DD=$ZD(DT,"DD")
 .S MM=$ZD(DT,"MM")
 .S YY=$ZD(DT,"YY")
 W "<div dir=""LTR"" align=""right"">",!
 W $S($$^%W1LNG'="H":$G(TXT),1:"")_"<input type=""text"" name="""_COD_"dd"" id="""_COD_"IDdd"" style=""width:"_WD_";text-align:center"" value="""_DD_""" onBlur=""VldDD('"_COD_"IDdd')""/>&nbsp;"
 W "<input type=""text"" name="""_COD_"mm"" id="""_COD_"IDmm"" style=""width:"_WD_";text-align:center"" value="""_MM_""" onBlur=""VldMM('"_COD_"IDmm')"" />&nbsp;"
 W "<input type=""text"" name="""_COD_"yy"" id="""_COD_"IDyy"" style=""width:"_WD_";text-align:center"" value="""_YY_""" onBlur=""VldYY('"_COD_"IDyy')"" />&nbsp;"_$S($$^%W1LNG="H":$G(TXT),1:"")
 W "</div>",!
 Q
TIME(COD,TM,TXT) ;
 N HR,MN S (HR,MN)=""
 I $G(TM) D
 .I TM'["," S TM=$P($H,",")_","_TM
 .S HR=$ZD(TM,"24")
 .S MN=$ZD(TM,"60")
 N WD S WD=30
 W $S($$^%W1LNG'="H":$G(TXT),1:"")_"<input type=""text"" name="""_COD_"hr"" style=""width:"_WD_";text-align:center"" value="""_HR_"""/>&nbsp;"
 ;;W $S($$^%W1LNG'="H":$G(TXT),1:"")_"<input type=""text"" name="""_COD_"hr"" size=2 value="""_HR_"""/>&nbsp;"
 W "<input type=""text"" name="""_COD_"mn"" style=""width:"_WD_";text-align:center"" value="""_MN_"""/>&nbsp;"_$S($$^%W1LNG="H":$G(TXT),1:"")
 ;;W "<input type=""text"" name="""_COD_"mn"" size=2 value="""_MN_"""/>&nbsp;"_$S($$^%W1LNG="H":$G(TXT),1:"")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1DICT
%W1DICT(KEY,PRM) ; [ 15.06.07 08:37 ] [ 03.05.07 16:57 ] [ 02.05.07 17:20 ]
 I $G(KEY)="" Q ""
 N LNG S LNG=$$^%W1LNG
 I '$D(^W1DICT(KEY)) Q ""
 N TXT S TXT=$G(^W1DICT(KEY,LNG))
 D CHPRM
 I LNG="H" S TXT=$$H2U^%L1FRM(TXT)
 Q TXT
CHPRM ;
 I $L($G(PRM)) D
 .N I F I=1:1:$L(PRM,";") D
 ..Q:TXT'[("$"_I)
 ..N VL S VL=$P(PRM,";",I)
 ..S TXT=$P(TXT,"$"_I)_VL_$P(TXT,"$"_I,2,255)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1DIR
%W1DIR(STAM) ; [ 06.05.07 08:12 ] [
 I $$^%W1LNG="H" Q "RTL"
 Q "LTR"

%W1JS
%W1JS ; [ 10.05.07 16:03 ] [ 05.05.07 17:06 ] [ 04.05.07 18:08 ]
 D ADDROW,PARSE,LEN
 Q
ADDROW ;
 W "function AddRowOrd(Tbl,Str,Dlm)",!
 W " {",!
 ;;W "   alert(""Tbl=""+Tbl+""  Str=""+Str+""  Dlm=""+Dlm)",!
 W "   var t=document.getElementById(Tbl)",!
 W "   var last=t.rows.length",!
 W "   var newrow=t.insertRow(last)",!
 W "   for (i=1;i<=LenDlm(Str,Dlm);i++)",!
 W "     {",!
 W "       x=newrow.insertCell(0)",!
 W "     }",!
 W "   for (i=0;i<LenDlm(Str,Dlm);i++)",!
 W "     {",!
 W "        var fld=Parse(Str,Dlm,i+1,i+1)",!
 W "        newrow.cells[i].innerHTML=fld",!
 W "     }",!
 W " }",!
 Q
PARSE ;
 W "function Parse(Str,Dlm,Start,Fin)",!
 W " {",!
 W "  var arr=new Array(80)",!
 W "  arr=Str.split(Dlm)",!
 W "  var st",!
 W "  var i",!
 W "  st=arr[Start-1]",!
 W "  for (i=Start;i<Fin;i++)",!
 W "    {",!
 W "       st=st+Dlm+arr[i] ",!
 W "    }",!
 W "  return st",!
 W " }",!
 Q
LEN ;
 W "function LenDlm(Str,Dlm)",!
 W " {",!
 W "  return Str.split(Dlm).length",!
 W " }",!
 Q
TBLSEL ;
 W "function CellSel(IDC,SEL)",!
 W "  {",!
 W "    var i,sel",!
 W "    sel=""<option>""+Parse(SEL,""~"",1,1)+""</option>""",!
 W "    for (i=2;i<=LenDlm(SEL,""~"");i++)",!
 W "      { sel=sel+""<option>""+Parse(SEL,""~"",i,i)+""</option>"" }",!
 W "    document.getElementById(IDC).innerHTML="
        W "'<select id=""SelMenu"" onchange=""SetCellSel()"">'+sel+'</select>'",!
 W "  }",!
 W "function SetCellSel()",!
 W "  {",!
 W "      var x=document.getElementById(""SelMenu"")",!
 W "      var y=document.getElementById(""td1"")",!
 W "      y.innerHTML=x.options[x.selectedIndex].text",!
 W "  }",!
 Q
DELROW ;
 W "function DelRow(Tbl,NRow)",!
 W " {",!
 W "   var t=document.getElementById(Tbl)",!
 W "   t.deleteRow(NRow)",!
 W " }",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1JSP
%W1JSP ; [ 20.04.07 13:35 ] [ 05.04.07 21:55 ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
MF X %chista
 R !!,"FILE :" S %LS=40 D ^%ZMSL Q:%S=""!(%TO="END")
 S FILE=%S
 S FFILE=$$FULL^%L1WEBJS(FILE)
 I $$^%L1ZOS(10,FFILE)>0 U 0 W !!," FILE "_FFILE_" EXIST ! " H 3 G MF
MT R !!,"TITLE:" S %LS=40,%S="" D ^%ZMSL G:%S=""!(%TO="END") MF  S TITLE=%S
 R !!,"CAPTION :"
 W ! S %LS=40,%S="",%XX=50,%YY=$Y X %POSIC S %INV="" D ^%L1ZMS G:%S=""!(%TO="END") MT  S HD=%S
 ;
 D ^%L1WEBJS(FILE,TITLE,HD)
 ;
 D ED(FILE)
 Q
ED(FILE) ;
 N FFILE,YES,%Q,%W1JSP
 S FFILE=$$FULL^%L1WEBJS(FILE)
 c FFILE
 o FFILE:(readonly:record=2048:rewind)
 S $ZT="g REOF"
 N I,X S I=0 K ^S000($P)
 f  u FFILE r X S I=I+1,^S000($P,I)=$TR(X,$C(9)," ")
REOF ;
 c FFILE
 S %W1JSP=""
 D ^%S2ERG
 K %Q  S %Q("Z")="SAVE" D N^%S1ASK I 'YES G END
 O FFILE:(WRITE:NEWVERSION:REWIND)
 U FFILE
 N I F I=1:1 Q:'$D(^S000($P,I))  W ^(I),!
 C FFILE
END K ^S000($P) Q
 ;
VW(FILE) ;
 K ^S111($J)
 N FFILE,YES,%Q
 S FFILE=$$FULL^%L1WEBJS(FILE)
 c FFILE
 o FFILE:(readonly:record=2048:rewind)
 S $ZT="g REOFVW"
 N I,X S I=0
 f  u FFILE r X S I=I+1,^S111($J,I)=$TR(X,$C(9)," ")
REOFVW c FFILE
 Q
 
 
 
 
 
 
 
 
 
 
 

%W1JSPID
%W1JSPID(%PKG) ; [ 09.04.07 14:57 ] [
 W "<m:if expr='$D(%ARG(""JB""))' >",!
 W "  <m:setSessionId expr='%ARG(""JB"")' />",!
 W "  <m:set varName=""JB"" varValue='%ARG(""JB"")' />",!
 W "</m:if>",!
 W "<m:if expr=""'$D(JB)"" >",!
 W "   <m:set varName=""JB"" varValue='$$^%W1SsID("""_%PKG_""")' />",!
 W "   <m:setSessionId expr='JB' />",!
 W "</m:if>",!
 W "<br>",!
 W "<m:out expr='""Session ID=""_JB' />",!
 Q
 
 
 
 
 
 
 
 

%W1KILL
%W1KILL ; [ 09.04.07 10:26 ] [
 K
 Q
KS(JB) ;
 I $G(JB)="" Q
 Q

%W1LNG
%W1LNG(STAM) ; [ 21.04.07 17:01 ] [
 N %LNG S %LNG=$G(^W1LNG,"H")
 Q %LNG
 

%W1MSG
%W1MSG ; [ 03.05.07 14:39 ] [
 ;;W "<script type=""text/javascript"">",!
 W "function MyMsg(MSG)",!
 W "{",!
 W "  myMsg=window.open('','_blank','width=300,height=160,top=240,directories=0,resizeble=0,scrollbars=0,toolbars=0,location=0')",!
 W "  var TXT=MSG",!
 W "  myMsg.document.write(""<body style='background-color:ffffff' >"")",!
 W "  myMsg.document.write(""<p></p>"")",!
 W "  myMsg.document.write(""<p>"")",!
 W "  myMsg.document.write(""<H2 style='text-align:center ; color:red '>"")",!
 W "  myMsg.document.write(TXT)",!
 W "  myMsg.document.write(""</H2>"")",!
 W "  myMsg.document.write(""</p>"")",!
 W "  myMsg.document.write(""</body>"")",!
 ;;S BTN="<input type='button' onclick='CloseWindow(this)' value='OK' />"
 ;;W "  myMsg.document.write("""_BTN_""")",!
 W "  myMsg.focus()",!
 W "  var t=setTimeout(""myMsg.close()"",5000)",!
 W "}",!
 ;
 W "function CloseWindow(Wnd)",!
 W "{",!
 W "  Wnd.close()",!
 W "}",!
 ;
 ;;W "</script>",!
Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1PC
%W1PC(%REPN) ;                                [ 20.04.07 19:30 ] [ 17.04.07 15:09 ] [ 09.04.07 14:16 ]
 ;INPUT :%REPN - REPORT CODE
 ;       %REPN(... - REPORT PARAMETERS
 ;
 ;       %L1PC("SHEIL") - PROG FOR SHEILTA
 ;       %L1PC("SHEIL1") - DOP. ZAPROSY
 ;
 ;       ^rep(%REPN,"MIUN","PROG") - PROGR. VMESTO PROC. MIUN ( -> ^TREPK(%L3MYDVN))
 ;       ^rep(%REPN,"SIX") - GORIZ. COMM. FOR SIKUMIM
 ;
 ; I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"M2")) X ^("M2") S OUTFL=@^rep(%REPN,0,A,"OUT") D SAVFL Q
 ; I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"FILE")) D  Q
 ; .N FILE S FILE=^rep(%REPN,0,A,"FILE") S OUTFL=$G(@FILE@(INFL)) D SAVFL
 ;-------------------------------------------------------------------
BG ;
 K (%REPN,%L1PC,MAS,JB,%ARG)
 I %REPN["m" S %REPN=$P(%REPN,"m")
 Q
ISQUERY(STAM) ;
 I $D(^rep(%REPN,"QUERY")),$O(^rep(%REPN,"QUERY",$O(^rep(%REPN,"QUERY",""))))'="" Q 1
 Q 0
QUERYMN ;
 K MN N N,I S I=0
 S N="" F  S N=$O(^rep(%REPN,"QUERY",N)) Q:N=""  D
 .S I=I+1,MN(I)=N,MA(I)="w1query.jsp?QUERY="_$$RPL^%L1FRM(N,"""","%22")
 D WMN^%L1WEBMN(.MN,.MA)
 Q
 ;
SETPRMQ(QUERY) ;
 S %REPN=^W1PCPRM(JB,"REPN")
 N I F I="MIUN","SIK0","CT","FLD0" D
 .S ^rep(%REPN,I)=$G(^rep(%REPN,"QUERY",QUERY,I))
 Q
 ;
V0 D ^%W1PCIN
 D SHEIL ; ----- VISV. SHEIL.
 D SAVE^%W1PCIN(JB)
 Q
 ;
Z I $D(%L1PC("SHEIL")) G S0
 ;
S D SHEIL1^%W1PCS K %L1GET ; ---- VERXN. SHEILTA
 ;
S0 S MM=0 F I=1:1:MAXMIUN I $G(MIUN(I))>MM,$G(MIUN(I))<MAXMIUN S MM=+$G(MIUN(I))
S1 F I=1:1:MAXMIUN I +$G(MIUN(I))=0 S MM=MM+1,MIUN(I)=MM G S1
 F IJK=1:1:MAXMIUN I MIUN(IJK)>MAXMIUN S %SAY=" icn lecb oein 'qn " X %XMSGN(1) G S
 F I=1:1:MAXMIUN F J=I+1:1:MAXMIUN I +MIUN(I),+MIUN(I)=+MIUN(J) S %SAY=" ! miinrt ywed oein xtqn eze` " X %XMSGN(1) G S
 ;
S3 D SHEIL31^%W1PCS I %BS G S ; --- NIJN. SHEILTA
 ;
S31 S SIKUM=""
S2 ;
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") D
 .S COD=$P(%L1PC("FLD"),"*",IJK) K @("ME"_COD),@("AD"_COD)
 ;
 S %SRKM=0 G:SIKUM M1
 ; ---------- HITUHIM NOSAFIM --------
 S %L1GET="" D SHEIL2 K %L1GET D SHEIL2
 I %BS D  K %L1PC("SHP"),%L1PC("COD") G V0
 .F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) K @("ME"_COD),@("AD"_COD)
 ;
M1 ;
  S J=0 F I=1:1:MAXMIUN D
  .S J=J+1
M2 .I $P($G(^rep(%REPN,"FLD0")),"*",J)="-" S J=J+1 G M2
 .N K F K="MIUN","SIK0","CT" D
 ..S:$P($G(^rep(%REPN,K)),"*",J)'=$S(K="SIK0":SIK(I),1:@K@(I)) FLMODIF=FLMODIF+1
 ..S $P(^rep(%REPN,K),"*",J)=$S(K="SIK0":SIK(I),1:@K@(I))
 ;
ZU K %L1PC("L1PCPRM")
 I $$^%L1MRK=1000,$$ADSL^%L1PORT D ^%W1PCSND G:'$G(%L1PCOK) BG I %L1PCOK=1 S %L1PC("L1PCPRM")=""
 ;
 S %GETIN=0
 ;
 I '$D(%L1PC("L1PCPRM")) D ^%W1PCP
 ;
 S KOTNUM=1
 I '$D(^TREPK(%L3MYDVN)) W *7 S %GET=".jyndl <ENTER> ywd .dbvdl mipezp oi`" D N^%L1GET G END
 ;
ALDSP S %L1PC("FILE")="TREPK"
 D ^%W1PC1
END K ^TREP($J),^TREPK(%L3MYDVN),^TREPK0(%L3MYDVN)
 K  ;
 Q
 ;
KAV S %STRING="" F JJ=1:1:3 S %STRING=%STRING_"-----------------------------------*"
 D SAVST S PRSUM=1
 Q
 ;
SHEIL D SHEIL^%W1PCS
 Q
LPT ;
  S %EROP=0 I $$^%L1DISP(USTR) Q
  S %DEV="USTR" D ^%L1LPT
  Q
SHEIL2 D SHEIL2^%W1PCS ;
 Q
SHEIL3 D SHEIL3^%W1PCS
 Q
SAVST S MONE=$O(^TREPK(%L3MYDVN,999999),-1)+1 S ^TREPK(%L3MYDVN,MONE)=%STRING
 S ^TREPK(%L3MYDVN)=MONE
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1PC1
%W1PC1 ; [ 20.04.07 18:45 ] [ 17.04.07 16:06 ] [ 16.04.07 19:22 ]
 W "<p></p>",!
 W "<p></p>",!
 W "<div align=""center"" >",!
 W "<table border=1 dir=""RTL"" >",!
 N I,J,A,PRTOT,PRHEAD
 D GETPRM
 S PRTOT=0,PRHEAD=0
 W "<tr>",!
 F I=1:1:$L(STO,"*") D
 .I $P(STO,"*",I)="" S FLD="&nbsp;"
 .E  S FLD=$$OUT(PRM($P(STO,"*",I)))
 .W "  <th>"_FLD_"</th>",!
 W "</tr>",!
 F I=1:1 Q:'$D(^W1PCPRM(JB,"GLOUT",I))  D
 .S A=$G(^(I))
 .I A?.P1"#"."#".P S PRHEAD=1 Q
 .I A?.P1"="."=".P S PRTOT=1 Q
 .W "<tr>",!
 .S TD="<td"
 .;;I PRTOT S TD=TD_" style=""background-color:FFEFD5; color:000000"""
 .;;I PRTOT S TD=TD_" style=""background-color:FAFAD2; color:000000"""
 .I PRTOT S TD=TD_" style=""background-color:E0FFFF; color:000000"""
 .F J=1:1:$L(STO,"*") D
 ..W "  "_TD_">"_$$OUT($P(A,"*",J))_"</td>",!
 .W "</tr>",! S PRTOT=0
 W "</table>",!
 W "</div>",!
 Q
 ;
OUT(FLD) ;
 I $G(FLD)="" Q "&nbsp;"
 N NM,DL,DLD,TP,I,J
 S NM=$G(PRM(FLD))
 S DL=$G(PRM(FLD,"DL"))
 S DLD=$G(PRM(FLD,"DLD"))
 S TP=$G(PRM(FLD,"TP"))
 ;
 I TP="D" Q $$^%L1DC(FLD,1)
 I FLD?1"-"."-".P Q "&nbsp;"
 I FLD?."+"."-".1N.N.".".N Q $$RPL^%L1FRM($S(DLD:$J(FLD,DL,DLD),1:$J(FLD,DLD))," ","%20")
 I FLD?1U.P.U Q FLD_$$WDOP^%L1FRM("",DL)
 Q $$WDOP^%L1FRM($$H2U^%L1FRM(FLD),DL)
 ;
GETPRM ;--> STO,PRM
 K PRM
 D GET^%W1PCIN(JB)
 N FLDA S FLDA=^W1PCPRM(JB,"FLD")
 N I,I1,M F I=1:1:$L(FLDA,"*") S FLD=$P(FLDA,"*",I) Q:$E(FLD)="x"  D
 .I $D(MIUN(I)) S M(MIUN(I))=FLD
 S I1=I
 S STO=""
 N N S N="" F  S N=$O(M(N)) Q:N=""  D
 .S STO=STO_M(N)_"*" I $D(^rep(%REPN,0,M(N),"OUT")) S STO=STO_^("OUT")_"*"
 S STO=STO_$P(FLDA,"*",I1,$L(FLDA,"*"))
 N FLD
 F I=1:1:$L(STO,"*") D
 .S FLD=$P(STO,"*",I) Q:FLD=""
 .S PRM=$G(^rep(%REPN,0,FLD))
 .N NM,DL,DLD,TP S NM=$P(PRM,";")
 .S DL=$P($P(PRM,";",2),",")
 .S DLD=$P(DL,",",2)
 .S TP="E" I DL["H" S TP="H"
 .I DL="D" S TP="D"
 .S DL=+DL
 .S PRM(FLD)=NM
 .S PRM(FLD,"DL")=DL
 .S PRM(FLD,"DLD")=DLD
 .S PRM(FLD,"TP")=TP
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1PCBEG
%W1PCBEG(JB) ; [ 18.04.07 08:12 ] [ 17.04.07 07:55 ] [ 15.04.07 17:53 ] [
 I '$D(^W1PCPRM(JB,"START")) Q 1
 Q 0
START(JB) S ^W1PCPRM(JB,"START")=$H
 Q
FIN(JB) N %QU S %QU=$G(^W1PCPRM(JB,"QUERY")) S:%QU="" %QU=1
 M ^W1PCARX(JB,%REPN,%QU)=^W1PCPRM(JB)
 K ^W1PCPRM(JB)
 M ^W1PCPRM(JB,"REPN")=%REPN
 Q
 
 

%W1PCIN
%W1PCIN ; [ 21.04.07 08:03 ] [ 20.04.07 19:47 ] [ 18.04.07 08:01 ]
 ; IN  : %REPN
 ; OUT : %L1PC("FLD")
 ;       %L1PC("MIUN")
 ;       %L1PC("SIK0")
 ;       %L1PC("SIK")
 ;       %L1PC("CT")
 ;
 ;       MIUN,SIK,CT,MAXMIUN
 ;       COLG,COLGM,GLOB1,GLOB2
 ;
 K (JB,%ARG,%L1PC,QUERY,%REPN)
 ;
 N %N,%I,%J,I
 I '$D(%REPN),$D(^W1PCPRM(JB,"REPN")) M %REPN=^W1PCPRM(JB,"REPN")
 S %N="" F  S %N=$O(%REPN(%N)) Q:%N=""  S @%N=%REPN(%N)
 ;
 ;---- CREATE %L1PC("FLD"),%L1PC("MIUN")
 ;----        %L1PC("SIK0"),%L1PC("CT"),%L1PC("SIK")
 ;
 S %L1PC("FLD")="",%L1PC("MIUN")="",%L1PC("SIK0")="",%L1PC("CT")=""
 S %L1PC("SIK")=""
 ;
 F %I=1:1:$L(^rep(%REPN,"FLD"),"*") D
 .N %FLD S %FLD=$P(^rep(%REPN,"FLD"),"*",%I) Q:%FLD=""
 .I $G(^rep(%REPN,0,%FLD,"SET")) S %L1PC("S0",%FLD)=""
 .I $P($G(^rep(%REPN,"FLD0")),"*",%I)'="-" D
 ..S %L1PC("FLD")=%L1PC("FLD")_%FLD_"*"
 ..S %L1PC("MIUN")=%L1PC("MIUN")_$P($G(^rep(%REPN,"MIUN")),"*",%I)_"*"
 ..S %L1PC("SIK0")=%L1PC("SIK0")_$P($G(^rep(%REPN,"SIK0")),"*",%I)_"*"
 ..S %L1PC("CT")=%L1PC("CT")_$P($G(^rep(%REPN,"CT")),"*",%I)_"*"
 .
 .I $P($G(^rep(%REPN,"FLD0")),"*",%I)="-" D
 ..N A S A=$P(^rep(%REPN,"FLD"),"*",%I) Q:A?.P
 ..I '$D(%L1PC("VAL",A))!'$D(@("ME"_A)) S @("ME"_A)=""
 ..I '$D(%L1PC("VAL",A))!'$D(@("AD"_A)) S @("AD"_A)=$TR($J("",+$P(^rep(%REPN,0,A),";",2))," ",9)
 ;
 S %L1PC("FLD")=$E(%L1PC("FLD"),1,$L(%L1PC("FLD"))-1)
 S %L1PC("MIUN")=$E(%L1PC("MIUN"),1,$L(%L1PC("MIUN"))-1)
 S %L1PC("SIK0")=$E(%L1PC("SIK0"),1,$L(%L1PC("SIK0"))-1)
 S %L1PC("CT")=$E(%L1PC("CT"),1,$L(%L1PC("CT"))-1)
 ;
 S %L1PC("SIK")="" S %J=0 F %I=1:1:$L(^rep(%REPN,"FLD"),"*") D
 .N A S A=$P(^("FLD"),"*",%I) I $E(A)="x",$P($G(^("FLD0")),"*",%I)'="-" D
 ..S %L1PC("SIK")=%L1PC("SIK")_$P(^rep(%REPN,"SIK"),"*",$E(A,2,3))_"*"
 S %L1PC("SIK")=$E(%L1PC("SIK"),1,$L(%L1PC("SIK"))-1)
 ;
 ;----------------------------------------------------------------------
 ;
 S ONLYSIK=0,MONE=0
 ;
 ;------------ MAXMIUN - SPISOK PRIZN.REKV, COLG - SPISOK KOL. REKV.
 ;
 F I=1:1:$L(%L1PC("FLD"),"*") S A=$P(%L1PC("FLD"),"*",I) Q:A["x"
 S MAXMIUN=I-(%L1PC("FLD")["*x")
 S COLG=$L(%L1PC("FLD"),"*")-MAXMIUN
 S COLGM=$L($P(^rep(%REPN,"FLD"),"*x1*",2),"*")+1
 ;
 S GLOB1=^rep(%REPN,"GLOB1"),GLOB2=^rep(%REPN,"GLOB2")
 D
 .N J F J="FLD","S0","MIUN","SIK0","SIK","CT" S ^W1PCPRM(JB,J)=$G(%L1PC(J))
 .F J="MAXMIUN","COLG","COLGM","GLOB1","GLOB2" S ^W1PCPRM(JB,J)=@J
 ;
 S %BS=0,FRST=1
V ;------------------------
 ; %L1PC("MIUN") -> MIUN() ; %L1PC("SIK0") --> SIK() ; %L1PC("CT") --> CT
 ;
 K MIUN,SIK,CT
 F I=1:1:MAXMIUN D
 .S MIUN(I)=$S($P(%L1PC("MIUN"),"*",I)>MAXMIUN:"",1:$P(%L1PC("MIUN"),"*",I))
 .S SIK(I)=$P(%L1PC("SIK0"),"*",I)
 .S CT(I)=$P(%L1PC("CT"),"*",I) ;-- KOTERET
 Q
 ;
SAVE(JB) ; ------------------------------------------------------------
 S:'$D(^W1PCPRM(JB))#2 ^W1PCPRM(JB)=$H
 M ^W1PCPRM(JB,"REPN")=%REPN
 D
 .N N S N="" F  S N=$O(%REPN(N)) Q:N=""  M ^W1PCPRM(JB,"VAL",N)=%REPN(N)
 ;
 N %J,%FLD,%MIUN,%CT,%SIK,%SIK0
 ;
 N %N S %N="" F  S %N=$O(MIUN(%N)) Q:%N=""  D
 .S ^W1PCPRM(JB,"MIUN",%N)=$G(MIUN(%N))
 ;
 S %N="" F  S %N=$O(CT(%N)) Q:%N=""  D
 .S ^W1PCPRM(JB,"CT",%N)=$G(CT(%N))
 ;
 S %N="" F  S %N=$O(SIK(%N)) Q:%N=""  D
 .S ^W1PCPRM(JB,"SIK",%N)=$G(SIK(%N))
 ;
 S %N="" F  S %N=$O(SIK0(%N)) Q:%N=""  D
 .S ^W1PCPRM(JB,"SIK0",%N)=$G(SIK0(%N))
 ;
 I $L($G(QUERY))>0 S ^W1PCPRM(JB,"QUERY")=$G(QUERY)
 ;-------------------------- END SAVE -----------------------------------
 Q
MEAD(%FLD) ;
 Q:$G(%FLD)=""
 I $G(@("ME"_%FLD))="" D
 .S @("ME"_%FLD)=$S($E(%FLD)="x":-99999999,1:"")
 .S ^W1PCPRM(JB,"VAL","ME"_%FLD)=@("ME"_%FLD)
 I $G(@("AD"_%FLD))="" D
 .S @("AD"_%FLD)=$TR($J("",+$P(^rep(%REPN,0,%FLD),";",2))," ",9)
 .S ^W1PCPRM(JB,"VAL","AD"_%FLD)=@("AD"_%FLD)
 Q
 ;
GET(JB) ;------------------- START GET ----------------------------------
 ; ^W1PCPRM -> %L1PC, MIUN, MAXMIUN ,SIK, SIK0 , CT ,
 M %REPN=^W1PCPRM(JB,"REPN")
 I $G(%REPN)="" S ^W1PCPRM(JB,"ER")="NOREPN" G GETE
 D ^%W1PCIN
 S %FLDMIN=$G(^W1PCPRM(JB,"FLDMIN"))
 ;
 I $D(^W1PCPRM(JB,"QUERY"))#2 D
 .S QUERY=^("QUERY")
 .I QUERY?1N.N D  Q:QUERY=""
 ..N N,I S N="" F I=1:1:QUERY S N=$O(^rep(%REPN,"QUERY",N)) Q:N=""
 ..I N'=""  S QUERY=N
 .Q:QUERY=""
 .Q:$D(^rep(%REPN,"QUERY",QUERY))<10
 .N I F I="MIUN","SIK0","CT","FLD0" S ^rep(%REPN,I)=$G(^rep(%REPN,"QUERY",QUERY,I))
 ;
 I $D(^W1PCPRM(JB,"SHEIL")) S %L1PC("SHEIL")=$G(^("SHEIL"))
 N N  ;
 I $D(^W1PCPRM(JB,"VAL"))>9 D
 .S N="" F  S N=$O(^W1PCPRM(JB,"VAL",N)) Q:N=""  D
 ..N A S A=$G(^W1PCPRM(JB,"VAL",N)) Q:N="QUERY"
 ..S @N=A
 ;
 F I=1:1:MAXMIUN D
 .S A=$P(%L1PC("FLD"),"*",I)
 .D MEAD(A)
 ;
 I $L($G(%FLDMIN)) F I=1:1:$L(%FLDMIN,"*") D
 .S A=$P(%FLDMIN,"*",I)
 .D MEAD(A)
GETE Q
 ;
REST(JB) ;
 S MAC="^W1PCARX(JB)"
 S %L1("EU")=3
 S %L1("BE",2)=4
 S %L1("BE",3)=6
 D ^%L1NU Q:FLAG'=""
 S %REPN=$$^%L1IND(MAC,2)
 S QUERY=$$^%L1IND(MAC,3)
 I %REPN=""!(QUERY="") S %SAY=" RESTORE ERROR ! " X %XMSGV(1) Q
 K ^W1PCPRM(JB)
 M ^W1PCPRM(JB)=^W1PCARX(JB,%REPN,QUERY)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1PCP
%W1PCP ; [ 20.04.07 19:50 ] [ 15.04.07 15:18 ] [ 12.04.07 17:49 ]
 ;
 ; IN : MIUN(IND)       (%L1PCIN) + SHEILTA ; IND LEFI %L1PC("FLD")
 ;      SIK (IND)       (---""--) + SHEILTA
 ;      CT  (IND)       (---""--) + SHEILTA
 ;
 ;      MAXMIUN      ;  (%L1PCIN)
 ;      ME... - AD...;  (%L1PCIN) + SHEILTA
 ;
 ;      %REPN
 ;      SIKUM
 ;
 ;      FLMODIF         (---""--)
 ;      %L1PC("FLD") ;  (%L1PCIN)
 ;      GLOB1        ;  (%L1PCIN)
 ;      GLOB2        ;  (%L1PCIN)
 ;      COLG         ;  (%L1PCIN)
 ;
 ; MIUN - SAVE PRIZN MIUN ; SIK0 - SAVE PRIZN SUMM ; CT - SAVE PRIZN KOT
 ;
 N A,I,J,N,SEDM,SEDSM,MCT,MCT2,COL0,COL01,OK
 ;
 D GET^%W1PCIN(JB)
 ;
 I '$D(%GLOU) S %GLOU="^W1PCPRM("_JB_",""GLOUT"")"
 I '$D(%GLWORK) S %GLWORK="^W1PCPRM("_JB_",""GLWORK"""
 ;
 K @%GLOU,@(%GLWORK_")") Q:'$G(MAXMIUN)
 ;
M1 K MIUN1 S J=0 F I=1:1:MAXMIUN D
  .S J=J+1 S MIUN1(+MIUN(I))=$G(MIUN(I))
M2 .I $P($G(^rep(%REPN,"FLD0")),"*",J)="-" S J=J+1 G M2
 ;
 I $G(SIKUM)=99 S ONLYSIK=1
 F I=1:1:MAXMIUN D
 .S A=$P(%L1PC("FLD"),"*",I)
 .S:$G(@("ME"_A))?.P @("ME"_A_"=0")
 .S:$G(@("AD"_A))?.P @("AD"_A_"=$TR($J("""",$P($G(^rep(%REPN,0,A)),"";"",2)),"" "",9)")
 ;
 I $L($G(%FLDMIN)) F I=1:1:$L(%FLDMIN,"*") D
 .S A=$P(%FLDMIN,"*",I)
 .S:$G(@("ME"_A))?.P @("ME"_A_"=0")
 .S:$G(@("AD"_A))?.P @("AD"_A_"=$TR($J("""",$P($G(^rep(%REPN,0,A)),"";"",2)),"" "",9)")
 ;
11 ;
 ; --------------- CHECK FOR DFLT ( MIUN - POSLEDN )
 S N="" F  S N=$O(SIK(N)) Q:N=""  I SIK(N),$G(MIUN(N)) S SIK(N)=MIUN(N)
 ;
 ; ------------------------- SEDM -  PERESORT SPISOK PR. REKV.
 ; ------------------------- SEDSM - PERESORT SPISOK PRIZ. SIK.
 S SEDM=%L1PC("FLD"),SEDSM=""
 ;
 F JJ=1:1:MAXMIUN D
 .S A=$P(%L1PC("FLD"),"*",JJ)
 .S $P(SEDM,"*",MIUN(JJ))=A
 .S $P(SEDSM,"*",MIUN(JJ))=$S(+SIK(JJ)=0:0,1:1)
 ;
 S N="" F  S N=$O(CT(N)) Q:N=""  D
 .I CT(N)=1 D  Q
 ..S N1="" F  S N1=$O(CT(N1)) Q:N1=""  I MIUN(N1)<MIUN(N) S CT(N1)=1
 .I CT(N)=2 D  Q
 ..S N1="" F  S N1=$O(CT(N1)) Q:N1=""  I MIUN(N1)<MIUN(N),CT(N1)'=1 S CT(N1)=2
 ;
 S MCT=0,MCT2=0 F I=1:1:MAXMIUN D
 .S:CT(I)=1 MCT=MCT+1 S:CT(I)=1!(CT(I)=2) MCT2=MCT2+1
 ;
 S J=0 F JJ=1:1:MCT S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S J=J+1 I $D(^rep(%REPN,0,A,"OUT")) S J=J+1
 ;
 S COL0=J ;---------- COL REKV V.SHAP
 ;
 S J=0 F JJ=1:1:MCT2 S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S J=J+1 I $D(^rep(%REPN,0,A,"OUT")) S J=J+1
 S COL01=J ;---------- COL. REKV V+NIJ SHAP
 ;
VVV D INIT Q:$D(%L1PCSND)
 D MIUN G:$G(OK)=9 END
VVV1 D FORM
END Q
 ;
 ;
MIUN N A,A1,IN,%IND,K,K1,K2,I,JJ1,GLO,GLOB,OK,ST ;
   ;---- INPUT: GLOB1 - START, GLOB2 - FINISH
   ;           ^rep(%REPN,"US" - PROGR. FOR FIELDS DEFINING
   ;
   ;------------------------------------------
   N A,A1,%NMB,%IND,%INDOLD,K1,K2,GLOB,I,JJ,JJ1,IN
   I $G(%GLOU)'["^W1PCPRM" S %SAY=" ... oeinl oznd `p` " X %XMSGN
   I $D(^rep(%REPN,"MIUN","PROG"))#2 D @^("PROG") Q:'$D(%L1PC("CONTINUE"))
   I $E(GLOB1,$L(GLOB1))=")" S GLOB1=$E(GLOB1,1,$L(GLOB1)-1)
   S %IND=$P($P(GLOB2,GLOB1,2),")")
   I $E(%IND)?1P S %IND=$E(%IND,2,255)
   S K1=$L(GLOB1,","),K2=$L(GLOB2,","),GLOB=GLOB1
   I GLOB1["(" S K1=K1+1
   S JJ1=0 F I=K1:1:$L(%IND,",")+K1-1 D
   .S JJ1=JJ1+1 S:$E($P(%IND,",",JJ1))'="""" IN(I)=$P(%IND,",",JJ1)
   S K=K1
LP  S %NMB=0
    I '$D(@("ME"_IN(K))@("SET")),+$G(@("ME"_IN(K)))=$G(@("ME"_IN(K)))!($G(@("ME"_IN(K)))=""),+$G(@("AD"_IN(K)))=$G(@("AD"_IN(K))) S %NMB=1
LP0 S @IN(K)=$S(%NMB:$G(@("ME"_IN(K))),1:"")
    I $G(@IN(K)),@IN(K)'=+@IN(K) S %NMB=0
    S IN=IN(K)
    I GLOB["(" S GLOBL=GLOB_","""")",GLOB=GLOB_","_IN_")"
    E  S GLOBL=GLOB_"("""")",GLOB=GLOB_"("_IN_")"
    I $O(@GLOBL,-1)'="",$O(@GLOBL,-1)'?."-"1N.N.".".N S %NMB=0
    I @IN(K)'="" S @IN(K)=$ZP(@GLOB)
LP1 ;
    S @IN(K)=$O(@GLOB) S OK=1
    I @IN(K)'="" D  G:'OK LP1
    .N A,%INDOLD S A=$G(@IN(K))
    .I $P($G(^rep(%REPN,0,IN(K))),";",2)["D" D
    ..I $TR(A,"/.","")'?5N.E Q
    ..I A["/"!(A[".") S A=$$^%L1DC(A,3) Q
    ..S A=$$^%L1DC(A,4)
    .I A'=+A S %NMB=0
    .N A1 S A1=A I IN(K)["PAR"!(IN(K)["PRT"),$E(A,1,2)="A-" S A1=$P(A,"-",2)
    .I $L(A1),$D(@("ME"_IN(K))@("SET"))>9,'$D(@("ME"_IN(K))@("SET",A1)) S OK=0 Q
    .I $L(A1),$D(@("ME"_IN(K))@("SET"))>9,$D(@("ME"_IN(K))@("SET",A1)) G LP2
    .I $G(@("ME"_IN(K)))'="" I A<@("ME"_IN(K)) S OK=0 Q
    .I $G(@("AD"_IN(K)))'="" I A>@("AD"_IN(K)) S OK=$S(%NMB:2,1:0) Q
LP2 .I $D(^rep(%REPN,"US",$L(GLOB,","))) D  Q:OK'=1
    ..N JJ F JJ=1:1:20 S @("x"_JJ)=""
    ..X ^rep(%REPN,"US",$L(GLOB,","))
    .I $L(GLOB,",")=$L(GLOB2,",") D  Q:OK'=1
    ..N %IND
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" I $D(@%IND)#2 S %INDOLD(II)=@%IND
    ..S GLO=%GLWORK_","
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" D
    ...N LL S LL=$P($G(^rep(%REPN,0,$P(SEDM,"*",II))),";",2)
    ...S:$G(@%IND)="" @%IND=" - " S @%IND=$TR(@%IND,",*""()"," X'[]")
    ...S @%IND=$E(@%IND,1,128)
    ...I $L($P(SEDM,"*",II)),LL["D",@%IND["/"!(@%IND[".") S @%IND=$$^%L1DC(@%IND,3)
    ...F JJ=1:1 Q:'$D(MIUN(JJ))  Q:+MIUN(JJ)=II
    ...I $D(MIUN(JJ)),MIUN(JJ)["!",$D(^rep(%REPN,0,$P(SEDM,"*",II),"FILE")),$E(^("FILE"))'="+" D
    ....N A,A1,A2 S A2=$G(^("FILE")) Q:A2=""
    ....S A=$G(@A2@(@$P(SEDM,"*",II)))
    ....I A2="^PAR" S A=$P(A,"**")
    ....S A=$TR($E(A,$L(A)-9,$L(A)),",*""()"," X'[]")
    ....S A1="" F JJ=1:1:10 S A1=$E(A,JJ)_A1
    ....S A1=A1_$J("",10-$L(A1))_$J(@$P(SEDM,"*",II),+LL)
    ....S @%IND=A1 S:@%IND="" @%IND="          "
    ...S GLO=GLO_%IND_","
    ..S GLO=$E(GLO,1,$L(GLO)-1)_")"
    ..S %SRKM=0 F JJ=1:1:COLGM I $G(@("MEx"_JJ))!$G(@("ADx"_JJ)) S %SRKM=1 Q
    ..S OK=1 I %SRKM D  ;---------- HITUHIM NOSAFIM
    ...F JJ=1:1:COLGM S A1=$G(@("x"_JJ)) I $D(@("MEx"_JJ)),$D(@("ADx"_JJ)),A1<@("MEx"_JJ)!(A1>@("ADx"_JJ)) S OK=0 Q
    ..Q:'OK
    ..S ST="" S:'$D(@GLO) @GLO=""
    ..F JJ=1:1:COLG D
    ...S A1=$G(@$P(%L1PC("FLD"),"*",MAXMIUN+JJ))
    ...S $P(@GLO,"*",JJ)=$S($P(%L1PC("SIK"),"*",JJ):$P($G(@GLO),"*",JJ)+A1,1:A1)
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" I $D(%INDOLD(II))#2 S @%IND=%INDOLD(II)
    ..K %INDOLD
    I @IN(K)=""!(OK=2) S K=$O(IN(K),-1) G:K<K1 EMIUN S GLOB=$P(GLOB,",",1,$L(GLOB,",")-1)_")" G LP1
    S K=$O(IN(K)) I K="" S K=$O(IN(K),-1) G LP1
    S GLOB=$E(GLOB,1,$L(GLOB)-1) G LP
EMIUN ;
  Q
  ;
  ;
FORM N I,IN,IND,K,K1,K2,LEVELBG,FIRSTS,GLOB,GLOBO,PRITOG,%STRING ;
   ;---- INPUT : @%GLWORK,SEDM - OTSORT. FILE
   ;     OUTPUT: @%GLOU,... - VIX.FORMA S SIKUMIMAMI
   ;     WORK  : IN(I) - MAS.REKV-IND IN GLOB ( GLOB(@IN(1),@IN(2),...)
   ;             K -  LEVEL COUNTER
   ;             K2 - MAX.COL. IND (PROST.STR)
   ;             K1 - MIN.COL. IND
   ;---------------------------------------------------
   I $G(%GLOU)'["^W1PCPRM" S %SAY=" g""ec zwtdl oznd `p` " X %XMSGN
   F I=1:1:$L(SEDM,"*") S IN(I)=$P(SEDM,"*",I)
   S K=1,K1=1,K2=MAXMIUN+1,GLOB=%GLWORK,FIRSTS=0 K INO S PRITOG=0
   ;;;;;;
   S GLOB=GLOB_","""")"
   S GLOB=$Q(@GLOB) Q:GLOB=""  Q:$P(GLOB,",",1,2)'=%GLWORK
   D IND(GLOB)
FRM1 F I=1:1:$L(IND,",") S INO(I)=$P(IND,",",I),@IN(I)=INO(I)
   D:FIRSTS STRSHP
   D:'ONLYSIK PROST
   S K=$L(IND,",") D SIK S FIRSTS=0
   S GLOB=$Q(@GLOB) G:GLOB="" FORME G:$P(GLOB,",",1,2)'=%GLWORK FORME
   D IND(GLOB)
   F I=1:1:$L(IND,",") I $P(IND,",",I)'=INO(I) D  Q
   .F K=$L(IND,","):-1:I D STRSIK
   .I I'>MCT S FIRSTS=1
   F I=1:1:$L(IND,",") S @IN(I)=$P(IND,",",I)
   G FRM1
FORME F K=$L(IND,","):-1:0 D STRSIK
   Q
   ;
IND(GLOB) S IND=$P($P(GLOB,"(",2),")")
  N IND1,IND2,I S IND1=""
  F I=$L(%GLWORK,",")+1:1:$L(IND,",") D
  .S IND2=$P(IND,",",I) S:$E(IND2)="""" IND2=$P(IND2,"""",2)
  .S IND1=IND1_IND2_","
  S IND=$E(IND1,1,$L(IND1)-1)
  Q
  ;
PROST ;
 Q:ONLYSIK  N %STRING,A,INFL,JJ,JJ1
 I PRITOG D  S PRITOG=0
 .N IND S IND=$O(@%GLOU@(99999),-1)
 .I IND,@%GLOU@(IND)'?1"#"."#" S %STRING="" D SAVST
PROST1 S %STRING=""
 F JJ=1:1:MAXMIUN S INFL=@IN(JJ),A=IN(JJ) D OUTFL
 S JJ1=0 S %STRING=%STRING_$G(@GLOB)
 D SAVST
 Q
 ;
SAVST S MONE=$O(@%GLOU@(999999),-1)+1
 S @%GLOU@(MONE)=%STRING
 S @%GLOU=MONE
 Q
 ;
SIK ; K - UR, LASTFN - STR. KODOV DLQ PECH, SUMFL - STR. SUM
 N ST,KK S ST=$G(@GLOB)
 F KK=0:1:K F JJ=1:1:COLG D
 .I $P(%L1PC("SIK"),"*",JJ) S SUM(KK,JJ)=$G(SUM(KK,JJ))+$P(ST,"*",JJ)
 F KK=1:1:K S INO(KK)=@IN(KK)
 Q
 ;
STRSHP ;
 N %STRING S %STRING="#############" D SAVST
 Q
 ;
 ;
STRSIK ;
 ;------------------- FORM ITOG STROKI DLQ PECHATI ( FROM "K" UR).
 Q:($P(SEDSM,"*",K)'[1)&(K>0)  ;-- NET PR. SIK
 N %STRING,INFL,A,I,J,JJ,JJ1,JJJ,IND
 S %STRING=""
STRSIKA ;
 S JJ1=0 F JJ=K+1:1:$L(SEDSM,"*") I $P(SEDSM,"*",JJ)>0 S JJ1=JJ1+1
 ;-- JJ1=0 -> POSL. ITOG
 I ONLYSIK,'JJ1,PRITOG D  S PRITOG=0 S %STRING="" ;PUST STR. POSLE ITOGA (ONLYSIK)
 .N IND S IND=$O(@%GLOU@(99999),-1) I IND,@%GLOU@(IND)'?1"#"."#" S %STRING="" D SAVST
 S %STRING=""
 I 'ONLYSIK!(ONLYSIK&JJ1) D  S PRITOG=1 ;-- PREDITOG. STR.
 .F SP=1:1:FLDNUM S %STRING=%STRING_"===========*"
 .S %STRING=$E(%STRING,1,$L(%STRING)-1)
 .D SAVST
 S %STRING="" ;------ ITOG. STR
 F JJ=1:1:K S INFL=INO(JJ),A=IN(JJ) D OUTFL
 F JJ=$L(%STRING,"*"):1:FLDNUM-COLG S OUTFL=$TR($J("",16)," ","-") D SAVFL
 I 'JJ1,ONLYSIK G ESS
 I $P(SEDM,"*",K)'="" D
 .S $P(%STRING,"*",FLDNUM-COLG-2)=$TR($J("",16)," ","-")
 .N A,D S A=$G(^rep(%REPN,0,$P(SEDM,"*",K))),D=$P(A,";",2)
 .S $P(%STRING,"*",FLDNUM-COLG-1)=$P(A,";")
 .S $P(%STRING,"*",FLDNUM-COLG)=$S(D["D"&($TR(INO(K),"./","")?5N.E):$$^%L1DC(INO(K),1),$G(MIUN1(K))["!":$$INV^%L1FRM(INO(K)),1:INO(K))
ESS ;
 I $D(^rep(%REPN,"SIX")) D ;-- PKUDA L SHURA SIKUMIM ( HORIZ )
 .N JJ,JJ1,ER F JJ=1:1:$L(^rep(%REPN,"FLD"),"*") Q:$E($P(^("FLD"),"*",JJ))="x"
 .S ER=0
 .F JJ1=JJ:1:$L(^rep(%REPN,"FLD"),"*") I $E($P($G(^("FLD0")),"*",JJ1))="-" S ER=1 Q
 .I 'ER,$D(^rep(%REPN,"SIX")) X ^("SIX") ;-- PKUDA L SHURA SIKUMIM ( HORIZ )
 S JJ1=0 F JJ=FLDNUM-COLG+1:1:FLDNUM S JJ1=JJ1+1 S %STRING=%STRING_$J($G(SUM(K,JJ1)),2,2)_"*"
 D SAVST F J=K:1:MAXMIUN K SUM(J)
 Q
 ;
 ;
OUTFL ;-- INFL --> OUTFL (FORM-E VIX. REKV IZ VX. V ZAVIS. OT ^rep(%REPN,0,A,..))
  ; ^rep(%REPN,0,A,"OUT")=<VRB>, -> INFL*F(INFL) ;; F(INFL)= X ^rep(%REPN,0,A,"M2") -> VRB
  ;-----------------------------------------------------------------------
  I INFL="" G OF1
  ;;I $L(INFL)>10,INFL'?1N.N S INFL=$E(INFL,11,20)
  N LL S LL=+$P($G(^rep(%REPN,0,A)),";",2),INFL=$$SPA^%L1FRM($E(INFL,$L(INFL)-LL+1,255))
  I $P($G(^rep(%REPN,0,A)),";",2)["D" D  Q
  .S OUTFL=INFL
  .I $TR(INFL,"/.","")?5N.E D
  ..I INFL'["."&(INFL'["/"),$L(INFL)=6 S OUTFL=$E(INFL,5,6)_"/"_$E(INFL,3,4)_"/"_$E(INFL,1,2)
  ..I INFL'["."&(INFL'["/"),$L(INFL)=8 S OUTFL=$E(INFL,7,8)_"/"_$E(INFL,3,4)_"/"_$E(INFL,1,2)
  ..I INFL'["."&(INFL'["/"),$L(INFL)=5 S OUTFL=$$^%L1DC(INFL,1)
  .D SAVFL
  ;
OF1 N DOT S DOT=$P($P($G(^rep(%REPN,0,A)),";",2),",",2)
  I DOT S OUTFL=$J(INFL,DOT,DOT)
  S OUTFL=INFL D SAVFL
  I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"M2")) X ^("M2") S OUTFL=$TR($G(@^rep(%REPN,0,A,"OUT")),"*""(),","X'[] ") D SAVFL Q
  I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"FILE")),$E(^("FILE"))'="+",INFL'="" D  Q
  .N FILE S FILE=^rep(%REPN,0,A,"FILE") S OUTFL=$TR($G(@FILE@(INFL)),"*""(),","X'[] ") D SAVFL
  Q
  ;
SAVFL S %STRING=%STRING_OUTFL_"*"
 Q
 ;
INIT ;
 S %L1PC("COD")=""
 F JJ=1:1 S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S %L1PC("COD")=%L1PC("COD")_A_"*"
 .I $D(^rep(%REPN,0,A,"OUT")) S %L1PC("COD")=%L1PC("COD")_^rep(%REPN,0,A,"OUT")_"*"
 S %L1PC("COD")=$E(%L1PC("COD"),1,$L(%L1PC("COD"))-1)
 S SEDFL=%L1PC("COD") ;---- SPISOK REKV DLQ PECH
 S FLDNUM=$L(%L1PC("COD"),"*") K SUM ; --- FLDNUM -- KOL REKV
 Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1PCS
%W1PCS ; [ 06.05.07 19:19 ] [ 21.04.07 14:01 ] [ 20.04.07 18:01 ]
 ; INPUT : MAXMIUN
SHEIL N %L1PCER ;
 S %LNG=$G(^W1DICT,"H")
 N IJK,COD,%RNG,TH,DL,TYP
 I '$D(MAXMIUN),$D(^W1PCPRM(JB,"MAXMIUN")) S MAXMIUN=^("MAXMIUN")
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
SHEIL1 N COD,IJK,TYP,%GETREST
 I $D(%L1PC("SHEIL")) X %L1PC("SHEIL") Q
 S TH(1)=$$^%W1DICT("DATA_NAME")
 S TH(2)=$$^%W1DICT("FROM")
 S TH(3)=$$^%W1DICT("TO")
 S TH(4)=$$^%W1DICT("SORT")
 S TH(5)=$$^%W1DICT("TOT")
 S TH(6)=$$^%W1DICT("HEADER")
 W "<p></p>",!
 W "<p></p>",!
 W "<p></p>",!
 ;
 N URL S URL="_self" ;;I '$D(^W1PCPRM(JB,"MIUN")) S URL="_parent"
 W "<div align=""center"">",!
 W "<form method=""get"" target="""_URL_""" >",!
 W "<table width=""80%"" border=1 dir=""RTL"" >",!
 N I W "<tr>" F I=1:1 Q:'$D(TH(I))  S TH=$$H2U^%L1FRM(TH(I)) D
 .I I>3 W "<th>"_TH_"</th>" Q
 .W "<th width=""20%"">"_TH_"</th>"
 W "</tr>",!
 ;
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK)  D
 .Q:$G(^rep(%REPN,0,COD,"SH"))=0  K %RNG
ZSH .S %RNG=^rep(%REPN,0,COD)
 .S DL=$P(%RNG,";",2)
 .S TYP=$TR($P(%RNG,";",2),"0123456789,","") S:TYP?.P TYP="E"
 .W "  <tr><td>"_$$H2U^%L1FRM($P(%RNG,";"))_"</td>",!
 .I TYP'="D" D
 ..W "  <td><input type=""text"" name=""ME"_COD_""" />&nbsp;</td>",!
 ..W "  <td><input type=""text"" name=""AD"_COD_""" />&nbsp;</td>",!
 .I TYP="D" D TDD(COD,"ME"),TDD(COD,"AD")
 .W "  <td style=""text-align:center"">"_$S($G(MIUN(IJK)):$G(MIUN(IJK)),1:"&nbsp;")_"</td>",!
 .W " <td style=""text-align:center"">"_$S($G(SIK(IJK)):$G(SIK(IJK)),1:"&nbsp;")_"</td>",!
 .W "  <td style=""text-align:center"">"_$S($G(CT(IJK)):$G(CT(IJK)),1:"&nbsp;")_"</td>",!
 .W "</tr>",!
 W "</table>",!
 W "<p></p>",!
 W "<p></p>",!
 D SHEIL3
 W "<p></p>",!
 W "<p></p>",!
 W "<input type=""submit"" value="""_$$^%W1DICT("SUBMIT")_""" />",!
 W "</form>",!
 W "</div>",!
 Q
TD(COD) ;
 W "<td align=""center""><input type=""text"" name=""ME"_COD_""" />&nbsp;</td>"
 W "<td align=""center""><input type=""text"" name=""AD"_COD_""" />&nbsp;</td>"
 Q
TDD(COD,PRE) ;
 D ^%W1DAT(PRE_COD)
 Q
 ;
SHEIL2 ;---------------- HITUHIM NOSAFIM
 I $D(%L1PC("SHEIL")) Q
 N JJ,OLDCOD S JJ=0
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
SHEIL21 N COD,IJK,TYP,%GETREST S %BS=0
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) I COD'?.P D
 .K %RNG
 .S IJK1=IJK-MAXMIUN+13
 .S %RNG=^rep(%REPN,0,COD) S DL=+$P(%RNG,";",2),TYP="E"
 .D S0
 .S %RNG("V")=COD ;S %RNG("DAT")=""
 .I $D(%L1PC("VAL",COD)) S %L1GET="V"
 .;;D RR^%L1RNG I $G(%L1GET)="V" K %L1GET
 Q
 ;
 .I TYP="D",@("ME"_COD)?6N S @("ME"_COD)=$$^%L1DC(@("ME"_COD),4)
 .I TYP="D",@("AD"_COD)?6N S @("AD"_COD)=$$^%L1DC(@("AD"_COD),4)
 .I @("ME"_COD)?.P S @("ME"_COD)=-99999999
 .I @("AD"_COD)?.P S @("AD"_COD)=99999999
 Q
 ;
SHEIL3 ; -- CODS WITH "-" -> ADDIT. TABLE
 N %L1PCER,A,DL3,TYP3,IJK,COD,Y1,Y2,CMIN,I ; --> %FLDMIN (-)
 S %FLDMIN=""
 N %I,COD
 F %I=1:1:$L(^rep(%REPN,"FLD"),"*") I $P($G(^rep(%REPN,"FLD0")),"*",%I)="-"  D
 .S COD=$P(^rep(%REPN,"FLD"),"*",%I)
 .Q:$G(^rep(%REPN,0,COD,"SH"))=0
 .I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)="" ;;99999999
 .S %FLDMIN=%FLDMIN_COD_"*"
 ;
 S %FLDMIN=$E(%FLDMIN,1,$L(%FLDMIN)-1)
 ;
 S ^W1PCPRM(JB,"FLDMIN")=%FLDMIN
 Q:%FLDMIN=""
 ;
SHEIL31 I $D(%L1PC("SHEIL")) Q
 ;
 W "<table width=""80%"" border=1 dir=""RTL"" >",!
 N CMIN,IJK
 S CMIN=$L(%FLDMIN,"*")
 F IJK=1:1:$L(%FLDMIN,"*") D
ZSH3 .S COD=$P(%FLDMIN,"*",IJK) Q:COD=""
 .I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
 .N %RNG,DL,TYP
 .S %RNG=^rep(%REPN,0,COD)
 .S DL=+$P(%RNG,";",2),TYP=$TR($P(%RNG,";",2),"0123456789,","")
 .S:TYP?.P TYP="E"
 .S DL3(IJK)=DL,TYP3(IJK)=TYP
 .D S0
 .;;I $D(^rep(%REPN,0,COD,"FILE")) S %RNG=%RNG_"++++++"_^rep(%REPN,0,COD,"FILE")
 .I $D(%L1PC("VAL",COD)),'$D(%L1GET) S %L1GET="V"
 .
 .W "<tr><td width=""20%"">"_$$H2U^%L1FRM($P(%RNG,";"))_"</td>"
 .I TYP'="D" D TD(COD)
 .I TYP="D" D TDD(COD,"ME"),TDD(COD,"AD")
 .W "<tr>",!
 W "</table>",!
 Q
 ;
KOT(STAM) Q $G(^W1PCPRM(JB,"QUERY"))  ;Q $G(QUERY)
 Q
S0 ;
 I ","_$P($P($G(GLOB2),"(",2),")")_","[(","_COD_",")!$D(%L1PC("S0",COD)) S %RNG("S0")=1
 Q
 ;
 F I=1:1:$L(%FLDMIN,"*") S A=$P(%FLDMIN,"*",I) I A'?.P D
 .I TYP="D",@("ME"_A)?6N S @("ME"_A)=$$^%L1DC(@("ME"_A),4)
 .I TYP="D",@("AD"_A)?6N S @("AD"_A)=$$^%L1DC(@("AD"_A),4)
 ;
 F I=1:1:$L(%FLDMIN,"*") S A=$P(%FLDMIN,"*",I) I A'?.P D
 .S:$G(@("ME"_A))?.P @("ME"_A_"=-99999999")
 .I $G(@("AD"_A))?.P S @("AD"_A)=$TR($J("",$P($G(^rep(%REPN,0,A)),";",2))," ",9)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1QUERY
%W1QUERY(QUERY) ; [ 18.04.07 07:27 ] [
SET Q:'$G(JB)
 Q:$G(QUERY)=""
 Q:QUERY?.P
 S ^W1PCPRM(JB,"QUERY")=QUERY
 Q

%W1SsID
%W1SsID(%PKG) ; [ 09.04.07 13:07 ] [
 N GLD S GLD=$$^%L1GLD
 L +^[GLD]W1SsID
 L +^[GLD]W1SsID1
 N SSID S SSID=$G(^[GLD]W1SsID,1000)+1
 I SSID'>$G(^[GLD]W1SsID1) S SSID=$G(^[GLD]W1SsID1)+1
 S ^[GLD]W1SsID=SSID
 S ^[GLD]W1SsID1=SSID
 S ^[GLD]W1SsID(SSID)=$G(%REM)_"*"_$G(%SSUSER)_"*"_$G(%PKG)_"*"_$H_"*"_$J
 L -^[GLD]W1SsID
 L -^[GLD]W1SsID1
 Q SSID
 
 

%W1TBLSL
%W1TBLSL ; [ 04.05.07 18:05 ] [
 W "function CellSel(IDC,SEL)",!
 W "  {",!
 W "    var i,sel",!
 W "    sel=""<option>""+Parse(SEL,""~"",1,1)+""</option>""",!
 W "    for (i=2;i<=LenDlm(SEL,""~"");i++)",!
 W "      { sel=sel+""<option>""+Parse(SEL,""~"",i,i)+""</option>"" }",!
 W "    document.getElementById(IDC).innerHTML="
        W "'<select id=""SelMenu"" onchange=""SetCellSel()"">'+sel+'</select>'",!
 W "  }",!
 W "function SetCellSel()",!
 W "  {",!
 W "      var x=document.getElementById(""SelMenu"")",!
 W "      var y=document.getElementById(""td1"")",!
 W "      y.innerHTML=x.options[x.selectedIndex].text",!
 W "  }",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W1TXTJS
%W1TXTJS(TXT) ; [ 09.06.07 13:49 ] [
 I $$^%W1LNG="E" Q TXT
 I $$^%W1LNG="H" N TXTH D  Q TXTH
 .N H2UJ D HB S TXTH=""
 .N J F J=1:1:$L(TXT) D
 ..N SMB S SMB=$E(TXT,J)
 ..S TXTH=TXTH_$S(J>1:",",1:"")_$$H2U(SMB)
 .S TXTH="String.fromCharCode("_TXTH_")"
 ;
HB ;
 N J F J=96:1:122 S H2UJ($C(J))=(J+1392)
 Q
H2U(SMB) ;
 I $D(H2UJ(SMB)) Q H2UJ(SMB)
 Q $A(SMB)
 
 
 
 
 
 

%W1VLDDT
%W1VLDDT ; [ 12.06.07 12:12 ] [
 W "function VldDD(DID)",!
 W " {",!
 W "   var dd=document.getElementById(DID)",!
 W "   if ( dd.value>31 ) {",!
 ;W "      dd.value=""""",!
 W "      dd.select()",!
 W "   }",!
 W " }",!
 W "function VldMM(MID)",!
 W " {",!
 W "   var mm=document.getElementById(MID)",!
 W "   if (mm.value>12 ) {",!
 ;W "      mm.value=""""",!
 W "      mm.select()",!
 W "   }",!
 W " }",!
 W "function VldYY(YY)",!
 W " {",!
 W " }",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

%W2MSG
%W2MSG ; [ 03.05.07 17:20 ] [
 W "function PopMsg(MSG)",!
 W "{",!
 W "var p=window.createPopup()",!
 W "var pbody=p.document.body",!
 W "pbody.style.backgroundColor=""ffffcc""",!
 W "pbody.style.border=""solid black 2px""",!
 W "pbody.innerHTML=""<br><h3 style='text-align:center'>""+MSG+""</h3>""",!
 W "p.show(200,120,400,60,document.body)",!
 W "}",!
 Q
 
 
 
 
 
 
 

%W3MSG
%W1MSG(MSG) ; [ 03.05.07 09:52 ] [
 W "<script type=""text/javascript"">",!
 W "function Msg(MSG)"
 W "{",!
 W "  myMsg=window.open('','_blank','width=300,height=200')",!
 W "  myMsg.document.write(""<H1>"_escape(MSG)_"</H1>"")",!
 W "  myMsg.focus()",!
 W "}"
 W "</script>",!
Q
 
 
 

H
^SCR("P1PRMCIB","1")
^SCR("P1PRMCIB","2")
                     # qeaiq zegewl zkxrnl mixhnxt #
^SCR("P1PRMCIB","3")
^SCR("P1PRMCIB","4")
                                                                      1]
^SCR("P1PRMCIB","5")
^SCR("P1PRMCIB","6")
            {05      :                             'qeaiq' gewl 'qn
^SCR("P1PRMCIB","7")
^SCR("P1PRMCIB","8")
                  {10:  (0-`l,1-ok) ipci qihxk cilwdl zexyt` yi m`d
^SCR("P1PRMCIB","9")
^SCR("P1PRMCIB","10")
                  {15:  (0-`l,1-ok)    qeaiq zegewl oecren miiw m`d
^SCR("P1PRMCIB","11")
^SCR("P1PRMCIB","12")
               {20   :                   oecren ixag iqihxkl zneciw
^SCR("P1PRMCIB","13")
^SCR("P1PRMCIB","14")
                {25  :                          oecren ixagl dgpd %
^SCR("P1PRMCIB","15")
^SCR("P1PRMCIB","16")
       [1
^SCR("P1PRMCIB","A","1")

P1HZ
P1HZ ;                [ 05.06.07 18:48 ] [ 04.06.07 03:54 ] [ 03.06.07 14:29 ]
 ;            ^P1HZ(HZM,"TM") - HEADER OF T.M.
 ;            ^P1HZ(HZM,"CB") - HEADER OF KABALA
 ;            ^P1TM(TM)=HZM   INV. GLOBAL
 ;            ^P1HB(HB)=HZM   INV. GLOBAL
 ;            ^P1H($H_$P($H,",",2))=HZM
 ;            ^P1HL(LKH,HZM)
 ;PROGRAMMS: ^P1HZHZ - HAZAGAT HAZMANA
 ;           ^P1HZTM - HAZAGAT TEUDAT MISHLOAH
 ;           ^P1T    - HAZAGAT HESBONIT
 ;           ^P1HZH  - SHEILTOT LEFI HAZMANOT, LAKOHOT, TAARIHIM
 ;           ^P1TSF  - HAZAGAT TOSAFOT
 ;           ^P1L    - INTERFEIS WITH FILE LAKOHOT
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,HSBZIC) U $P:(CENABLE:CTRAP=$C(3))
 D ^%L1C,^P1IN I P1DZ<$H K SG D  G:'$D(SG) BG S %SAY=" dnqiq yiwdl `p zepnfd mr dcear jyndl ++14,63,HH" X %XMSG I '$$^P1SSM(2) G END
 .I $H-P1DZ=1,$P($H,",",2)>($G(^P1PRM("SHAAZ"),6)*3600) S %SAY=" "_$$^%L1DC(P1DZ,1)_" jix`zl dtew xebql egkyz l` ++10,60,HH,,R" X %XMSG S SG="" Q
 .I $H-P1DZ>1 S %SAY=" "_$$^%L1DC(P1DZ,1)_" jix`zl dtew xebql `p ++10,60,HH,,R" X %XMSG S SG="" Q
 K ^zcmd($P)
 I $ZCMD'="" S P1MMMPRM=""
 S ZT=$ZT,BEGIN=1 D ^P1JOB
BG K (BEGIN,ZT,HZM,HZMOLD,PATH,PATHM,HSBZIC,NMB,MIR,MIR1,P1MMMPRM) D ^%L1C
 I $G(P1MMMPRM)="WAS" G END
 X %chista
 ;
 S OKMIR=0
 I $D(^P1PRM("REMOTE")) D  G:%BS BS G:OKMIR BG
 .S MAC="^P1IR" S %BS=0
 .S %L1("FIRST")=0
 .S %L1("BE")=4
 .S %L1("T1")="xird z` xegal `p"
 .S %L1("EU")=1
 .D ^%L1NU I FLAG'="" S %BS=1 Q
 .S MIR=@MAC
 .N ADDR S ADDR=$P($G(@MAC@(1)),"\",4) Q:'ADDR
 .S MIR("ADDR")=ADDR
 .D ^P1REMCON(MIR("ADDR"),MIR) S OKMIR=1 Q
 ;
 D KILLFLAG
 S ZT=$ZT,$ZT="ZG "_$ZL_":ER1^P1HZ",BEGIN=1 S ^P1PRM("HZM",$P)="P1HZ" D ^P1IN
 K ^zms($P) S (HZM,HZMOLD)="",^zms($P)="^P1WND1",^zms($P,"SCRN")="P1HZ"
 I $ZCMD'="" D ^P1REMDEV($ZCMD) S P1MMMPRM="" D
 .S (MIR,MIR1)=$G(%L1SC("P1HZ","IR"))
 S %SCRN=HZSCR S (%SCVA,%SCVG)=1 D A^%L1SC K %SCVA,%SCVG
 K ^THZ(%L3MYDVN),^THZ1(%L3MYDVN)
 I $G(HSBZIC),$D(^P1HZ(HSBZIC)) D
 .S NMB=$P(^P1HZ(HSBZIC),"\"),%L1SC(HZSCR,"NMB")=NMB
 .S MSD=$P(^P1HZ(HSBZIC,"HR2"),"\\",3),%L1SC(HZSCR,"MSD")=MSD
 .S DMSH=-$P(^P1HZ(HSBZIC),"\",9),%L1SC(HZSCR,"DMSH")=DMSH
 .S HNH=-$P(^P1HZ(HSBZIC),"\",8),%L1SC(HZSCR,"HNH")=HNH
BEG D ^P1TIME K DMSH,HNH,HNH2 D KILLFLAG
 S %S="" I $G(P1MMMPRM)="WAS" D  G:$G(%S)="" END
 .S %GET="<ESC> - z`vl ,1 - ("_$G(MIR1)_") wgexn sipqa x`ydl"
 .D N^%L1GET I '%S K ^zcmd($P)
 I $D(P1MMMPRM) S P1MMMPRM="WAS"
 K ^THZ(%L3MYDVN),^THZ1(%L3MYDVN)
 S (%FNAME,%FNAMEL)="NMB",FRST=0,%OLDTO=""
 S (IHZM,ICR,ICH,HRL,MKBL,MKBL1,HOVA,LKHN,LKHN1,CUSN)=""
 S HRAED="" D P1^%L1SCSAY("HRAED")
 D GETF^%L1SC
 ;;I %BS,$D(P1MMMPRM) G END
 I %BS,$D(P1MMMPRM) G BEG
 I %BS,$G(^P1PRM("REMOTE")) G BG
BS I %BS S %GETIN="",%GET="<ESC> - dpnfdl xefgl, 0 - z`vl , 2 - mipekzn , 1 - ynzynl mitih " D N^%L1GET D:%S=1!(%S=2)  G:%S BEG G:%S'=0 BG G END
 .D
 ..N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%S) D ^%L1C
 ..S IN=$S(%S=1:"MS",1:"MTK")
 ..S MAC="^L1TIP(IN)",%L1("EU")=2,%L1("BE")=3
 ..I IN="MS" S %L1("T1")=" ... ji` "
 ..S %L1("TXT1")="%NXS<>24"
 ..S %L1("DO","IN")=IN
 ..S %L1("DO")="D ^P1MTK(IN,INDEX)"
 ..D ^%L1NU
 .D A^%L1SC
 S HZMOLD=HZM
BEG1 S $ZT="ZG "_$ZL_":ER1^P1HZ" K PRH I $G(HZM),$D(^P1HZ(HZM))>10 D GET D VA^%L1SC,VG^%L1SC G:$G(%OLDTO)="PGUP"!($G(%OLDTO)="PGDW") BEG D  D KILLFLAG Q:$G(%BS)&($D(P1S)!$D(HSBZIC1)!$D(P1WND))  G:%BS!'$L($G(LAB)) BEG G @LAB
ZB .S %BS=0
 .S %GET="<F10> lhal,<F6> zexiy,<F5> oeayg,<F4> minelyz,<F3> n""z,<F2> bivdl"_$S('$G(^P1HZ(HZM,"S")):",<F1> "_$S($G(^P1HZ(HZM,"H")):"siqedl",1:"owzl "),1:"")
 .S %ZMSF="" D N^%L1GET K %GETIN
 .I $G(%TO)="PGUP"!($G(%TO)="PGDW") S %SC("VIEW")=%TO S %L1SCBEG=1 D VG^%L1SC K %L1SCBEG,%SC("VIEW") G ZB
 .I %TO?1"F"1N.N S %S=$E(%TO,2,3)#10,%TO=""
 .I %S=""!($G(%TO)="END") S %BS=1 Q
 .I %S=1,'$G(^P1HZ(HZM,"S")),'$G(^P1HZ(HZM,"H")) S %GETIN=2 S %GET=" 2 - okez , 1 - zxzek okcrl " D N^%L1GET K %GETIN G:%S=""!($G(%TO)="END") ZB S LAB="B"_%S Q
 .I %S=1,'$G(^P1HZ(HZM,"S")),$G(^P1HZ(HZM,"H")) S LAB="B2" Q
 .I %S=2 S (GLBV,GLBV1)="^P1HZ(HZM)",GLBV("VIEW")=1 D ^P1HZHZ K GLBV,GLBV1 S %SCRN=HZSCR D A^%L1SC G ZB S LAB="BEG" Q
 .I %S=3,$$^P1HZMH(HZM) S %GET=" ! xign zrvd gelyl oi` " D N^%L1GET Q
 .I %S=3 N P1TNOPR S:$G(^P1PRM("NOTM")) P1TNOPR="" D ^P1HZTM D A^%L1SC G ZB
 .N SMP S SMP=0 F I=1:1 Q:'$D(^THZ1(%L3MYDVN,I))  S SMP=SMP+^(I)
 .I %S=4,$$^P1HZMH(HZM) S %SAY=" ! xign zrvd mlyl oi` " X %XMSGV(1) G ZB
 .I %S=4 S LKHN="" S:$L(NMB)>3&'$G(^P1PRM("EZLA")) LKHN=NMB K P1HZTM D ^P1T S %SCRN=HZSCR D GET D:$D(ASRHLK)  X %chista D A^%L1SC G ZB
 ..S %SC("END")="F"_ASRHLK K ASRHLK D ^P1T S %SCRN=HZSCR D GET
 .I %S=5 S P1HZHB1=$S($G(^P1PRM("MM")):"M",1:1),SHM="HB1",ITS=3,IET="ETHB1" K P1HZTM,P1HZHB D P1^P1HZTM K P1HZHB1 D  G ZB
 ..S HSB="wted" N %FNAME S %FNAME="HSB" D V1^%L1SC
 ..D PUT^%L1SCREF("^THZ(%L3MYDVN,HZM)",HZSCR,1,"HSB")
 ..D PUT^%L1SCREF("^P1HZ(HZM)",HZSCR,1,"HSB")
 .I %S=6,$G(^P1HZ(HZM,"S")) S %SAY=" ! xebq oeayg " X %XMSGV(1) G ZB
 .I %S=6 S %FNAME="HNH,DMSH,HRA2",FRST=0,%SC("NOUT")="HRA2" D GETF^%L1SC D  G ZB
 ..S PUTHN="" D ^P1PUTHN
 .I %S=0 S P1HZ="" D BIT^P1HZOP K P1HZ G ZB
 .G ZB
B1 ; ----- IDKUN KOTERET
 I $G(IHZM)="l",HZM="ycg" S %SAY=" ! dfd gewln dpnfd lawl oi` " X %XMSGV(1) G BEG
 S $ZT="ZG "_$ZL_":ER1^P1HZ" I HZM="ycg" S %FNAME="DATK" D GETF^%L1SC
 D BDFLAG I $L($G(BDFLAG)) G @BDFLAG
 S %SC("OUT")="TRH",%TO="",%BS=0
 ;S %FNAME("END")=$S($G(^P1PRM("MM")):"MSD1",$$MZM^P1L(NMB):"MAZMIN",1:"SHAA")
 S %FNAME("END")=$S($G(^P1PRM("MM")):"MSD1",1:"MAZMIN")
 I '$$ASM^P1L(NMB) S %SC("OUT")=$G(%SC("OUT"))_",HZMLAK"
 I $G(KTV)'="",$L(NMB)>3 D  S %FNAMEL="HZMLAK",FRST=1 D GETF^%L1SC G:%TO="HOME" BG I %TO'="END" S %BS=0 D SETB1 G B2
 .I $D(^P1MVCLK(NMB)) S %GET="<ENTER> ugl {} "_^P1MVCLK(NMB)_" {}: ribn dfd gewll " D N^%L1GET
 .I $G(NMB) D KHZ S %FNAME="HZMLAK" ;;$S(KHZ:"HZMLAK",1:"BAIT")
 .S AZOR=$$AZOR^P1HZGT(NMB) D P1^%L1SCSAY("AZOR")
 I $G(KTV)'="",$L(NMB)'>3!(NMB=$G(^P1PRM("TAWMSL"))) D  I %TO'="END" S %BS=0 D SETB1 G B2
 .N L F L="ZMANK","TRH","SHAA" I '$G(@L) D
 ..N MS,PK S MS=^SCR(%SCRN,"P","NAME",L)
 ..S PK=$G(^SCR(%SCRN,"P",MS,"MUMPS1")) I PK'?.P X PK
 .S (%FNAME,%FNAMEL)="SHAA",FRST=1 D VA^%L1SC
B10 ;;S (%FNAME,%FNAMEL)="NAME" K %GETIN
 S (%FNAME,%FNAMEL)="PELE" K %GETIN
 S %TO="",%BS=0,%SC("OUT")="MIKUD,HZMLAK"
 ;S %FNAME("END")=$S($G(^P1PRM("MM")):"MSD1",$$MZM^P1L(NMB):"MAZMIN",1:"SHAA")
 S %FNAME("END")=$S($G(^P1PRM("MM")):"MSD1",1:"MAZMIN")
B11 S FRST=1,%TO="" D GETF^%L1SC
 I %BS,%FNAME="MSD",$G(^P1PRM("MM")) D  G:%BS B10
 .S %FNAME="TRH",FRST=1,%BS=0 D GETF^%L1SC
 I %BS G BEG
 D SETB1 G B2
SETB1 ;
 D PUTALL^%L1SCREF("^THZ(%L3MYDVN,HZM)",HZSCR,1)
 I HZM="ycg" S ^P1JRN(P1DZ,$ZP(^P1JRN(P1DZ,9999999))+1)=$G(^THZ(%L3MYDVN,"ycg"))
 Q
B2 ; ------ IDKUN TOHEN
 D BDFLAG I $L($G(BDFLAG)) G @BDFLAG
 D ^P1HZMHL ;  -- PICUJ LE LAKOHOT
 ;
 I $G(^P1PRM("MM")) D
 .N A,MS,%TO S A=$$MSD1^P1HIPHZM(HZM,"^THZ1(%L3MYDVN)") Q:MS=""
 .S (%MOLD,MSD)=MS,%TO="" D MSD
 S $ZT="ZG "_$ZL_":ER2^P1HZ"
 I $D(HSBZIC) S OLD=0,SHOLD=1,HZM="ycg",RZD="\",T=$G(^THZ(%L3MYDVN,HZM)) D HZML2(HZM,HSBZIC) S HSBZIC1=HSBZIC
 S %MBG("DEL")="I $P($G(^THZ1(%L3MYDVN,SH)),""\"")[""%"" N A S A=%MBG(""DEL"") K %MBG(""DEL"") D DELS^%L3MBG2(SH) S %MBG(""DEL"")=A D HNH^P1HZ"
B21 S $ZT="ZG "_$ZL_":ER2^P1HZ" S %SCRN=HZSCR S %SCVG="" I $G(^P1PRM("NEW"))!$D(F8) D  G B22
 .N CDNIN I $G(%SC("ENDS"))'?.P S CDNIN=%SC("ENDS") K %SC("ENDS")
 .D ^P1HZTF S HNHNV="" D HNH K HNHNV D A^%L1SC K %SC("ENDS","NOPS")
 I $D(FPSET) D  K FPSET
 .D ^P1PSET(FPSET)
 .S HNHNV="" D HNH K HNHNV D A^%L1SC K %SC("ENDS","NOPS")
B22 K %SCVG S %L1SCBEG=1 S:'$D(%SC("ENDS")) %SC("ENDS")=""
 S:$D(HSBZIC) %L3MBG="" S:$E($G(^START),1,7)="2520233" %SC("MOVE")=""
 D GETFG^%L1SC
 K %FNAME,%L1SCBEG,F8 K:$G(%SC("END"))="=" %SC("END") D
 .N IND S IND=$O(^THZ1(%L3MYDVN,99999),-1) I IND'="",^THZ1(%L3MYDVN,IND)?.P K ^(IND)
 I $G(%SC("END"))="F8" S F8="" G B21
 I $G(%SC("END"))["." S FPSET=$P(%SC("END"),".") K %SC("END") G B21
 K %SC("END")
 I $$NOPAR("") S %SAY=" ! dpnfda mihixt oi` " X %XMSGV(1) G BG
 S YES=0,OD=0 I $G(^P1PRM("MSLMHMIN")) D  I YES G B22
 .N A,T,I S T=0 F I=1:1 Q:'$D(^THZ1(%L3MYDVN,I))  D
 ..S A=$G(^(I))
 ..S T=T+$P(A,"\",7)
 .I T>0,T<$G(^P1PRM("MSLMHMIN")) D
 ..S OD=^P1PRM("MSLMHMIN")-T
ZOD ..S %Q("Z")="cer oinfdl . g""y "_$J(OD,2,2)_" cer x`yp . g""y "_$J($G(^P1PRM("MSLMHMIN")),2,2)_" `ed ilnipin mekq "
 ..D N^%S2ASK Q:YES
 ..I '$$^P1SSM(2) G ZOD
 D NEWHNH
 D HNH S %FNAME="HNH" D V^%L1SC
ZH ;;
 I $G(^P1PRM("ISCRY")) D PUT2
 I $L(NMB)>3,'$D(HSBZIC1),'$G(CODTS),$G(^P1PRM("MZMDF")) S CODTS=1,CODTS1=$G(^P1CODTS(CODTS)) G ZH1
 I $L(NMB)>3,$$ISCR^P1L(NMB),'$D(HSBZIC1),$G(CODTS)<2 S CODTS=$S($$TLUSH^P1L(NMB):1,$$^P1HZMH(HZM,"^THZ1("_%L3MYDVN_")"):1,1:4),CODTS1=$G(^P1CODTS(CODTS)) G ZH1
 I $L(NMB)>3,$D(HSBZIC1) S CODTS=$P(^P1HZ(HSBZIC1),"\",21) G ZH1
ZH1 U $P:(CENABLE:CTRAP=$C(3)) S $ZT="ZG "_$ZL_":ER1^P1HZ"
 S %FNAME="HNH",FRST=1,%FNAME("END")="SHUL"
 S %SC("OUT")="HNH,DMSH,HRA2" S:$G(MKBL) %SC("OUT")=%SC("OUT")_",MKBL"
 I NMB=$G(^P1PRM("TAWMSL")) S %SC("NOUT")="HRA2"
 D GETF^%L1SC I %BS G ZH
 S YES=1
 I YES D:$P($G(^THZ(%L3MYDVN,HZM)),"\",11)'<0 MVC D PUT S NOCAOK=0 D:HZMS'=""  D:NOCAOK GETTHZ1 G:NOCAOK ZH1 D KILLFLAG Q:$D(HSBZIC1)!$D(P1WND)!$D(P1S)  D ZHB5 G BG ;; G BEG
 .S HZM=HZMS,(GLBV,GLBV1)="^P1HZ(HZM)"
 .I $$^P1HZMH(HZM,"^THZ1("_%L3MYDVN_")") S $P(^P1HZ(HZM,"HR2"),"\\",6)=" !!!! ---------  x i g n  z r v d  -----------  !!!! "
 .I '$G(^P1PRM("MM")),'$G(^P1PRM("HZJAD")),'$$^P1HZMH(HZM,"^THZ1("_%L3MYDVN_")") D
 ..N P1HZMET,I,P1HZMET0 I $G(^P1PRM("HZMDBL")) S P1HZMET0=1
 ..S:$D(^THZ(%L3MYDVN,"NOPC")) P1HZOP="NOPC"
 ..D ^P1HZM S %SCRN=HZSCR I $G(P1HZOP)="NOPC" K P1HZOP Q
 ..I $G(^P1PRM("HZMDBL")) S P1HZMET=$G(P1HZMET0) D ^P1HZM
 .I $G(^P1PRM("HZJAD")) D
 ..S DT=$$^%L1DC($P($G(^P1HZ(HZMS)),"\",5),3)
 ..S TT=$P($G(^P1HZ(HZMS)),"\",6),TT=$P(TT,":")*60+$P(TT,":",2)
 ..S ^P1HH(DT_$TR($J(TT,5)," ",0),HZM)=""
 ..S ^P1HHI(HZM,DT_$TR($J(TT,5)," ",0))=""
 .S %SCRN=HZSCR
 .I $D(^P1MVCLK(NMB)) S %GET("IS")=^P1MVCLK(NMB)_": gewll aeg wegnl" D IS1^%L1GET K %GETIN I YES K ^P1MVCLK(NMB)
 .I $G(HSBZIC1) D
 ..N OK,N S OK=0
 ..S N=$H-2_"00000" F  S N=$O(^P1HM(N)) Q:N=""  I $D(^P1HM(N,HSBZIC1)) S OK=1 K ^P1HM(N,HSBZIC1) D ^%S2GLSV("^P1HM("""_N_""","""_HSBZIC1_""")",$$^P1FGIB,"K") Q
 ..I $D(^P1HZ(HSBZIC1,"TM")) D
 ...S IET="ETTM",ITS=1,SHM="TM",P1HZTM="",PSL=$P($G(^P1HZ(HSBZIC1,"TM")),"\"),TM=$G(^P1HZ)+1 S ^P1HZ(HZM,"TM")=PSL_"\\\\"_TM D ^P1MKR
 ..I 'OK D PLU1^P1HZM
 ..S ^P1DEL(HSBZIC1)=HZM,^P1DELI(HZM)=HSBZIC1
 .I $$TRHD(TRH)>P1DZ Q:CODTS<3
 .I '$G(HSBZIC1) D  G EY
 ..I CODTS=1!(CODTS=2),NMB=$G(^P1PRM("TAWMSL")) S %SC("END")="F"_CODTS D ^P1T D A^%L1SC Q
 ..I CODTS=3,FLAGSHVA=2 D  D GA^%L1SCREF(HZSCR,"^P1HZ(HZM)") D A^%L1SC S:'CA&ITRA NOCAOK=1 Q
 ...S %SC("END")="F3" D ^P1T
 ..I CODTS=4,$G(^P1PRM("EZLA")) D TEZLA I $P($G(^P1HZ(HZM)),"\",27) S %SC("END")="F4" D ^P1T D GA^%L1SCREF(HZSCR,"^P1HZ(HZM)") D A^%L1SC Q
 .I $D(HSBZIC1) D  D ^P1T
 ..N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%SC,HSBZIC1) D ^%L1C,^P1IN
 ..D GA^%L1SCREF(HZSCR,"^P1HZ(HSBZIC1)")
 ..I MZM S %SC("END")="F1" Q
 ..I CHK S %SC("END")="F2" Q
 ..I CA S %SC("END")="F3" Q
 ..I TL S %SC("END")="F5" Q
 ..I ASR S %SC("END")="F4" Q
EY .I $G(^P1PRM("HZMMSL")),'$G(^P1PRM("HZJAD")) D HZMMSL
 I $D(P1MMMPRM) G END
 G B1
END K ^zms($P,"SCRN") K ^P1PRM("HZM",$P)
END1 Q
 ;
ZHB5 ;
 Q:CODTS=3!(CODTS=4)  Q:$D(^P1HZ(HZM,"ETHB5"))  Q:$G(^P1PRM("MM"))
 Q:$G(^P1PRM("NOHB5"))
ZHB51 ;;S %GETIN=1,%GET="oeayg wlgl miwlg dnkl" D N^%L1GET Q:%TO="END"
 ;;N HL S HL=%S
 ;;I HL>1 S %GET="<F9> - xy`l ++24,30,HH#++2,E,I" D ^%L1GET S:%TO="F9" %S=99 G:%S'=99 ZHB51 S ^P1HZ(HZM,"HB5")=HL
 D PICUL^P1T(TSHL-SHULA-$$SUM5^P1T(HZM))
 I $G(P1HZHB5) S ^P1HZ(HZM,"ETHB5")=P1HZHB5 D MSP5^P1MKR
 Q
 ;---------------
GET Q:'HZM  D ^P1HZGT(HZM) Q
 Q
GETTHZ1 ;
 N I K ^THZ1(%L3MYDVN)
 F I=1:1 Q:'$D(^P1HZ(HZM,I))  K ^THZ(%L3MYDVN,HZM,I) S MAC1="^P1HZ(HZM,I)",MAC2="^THZ1(%L3MYDVN,I)" D ^%S1GC1
 Q
MVC I $D(^P1MVC)>9 D ^P1HZMVC D A^%L1SC
 Q
PUT S HZMS="" N HZMDZ
 I $$NOPAR(""),'$D(P1HZIMP) S %SAY=" ! dpnfda mihixt oi` " X %XMSGV(1) Q
 S HZMS=HZM
 I HZM D ^P1KHM(HZM) I $G(TRHOLD),$$^%L1DC(TRH,3)>$$^%L1DC(TRHOLD,3),$G(^P1HZ(HZM,"S"))<1 D
 .N P1DZOLD S P1DZOLD=$O(^P1HI(HZM,"")) I P1DZOLD K ^P1HI(HZM),^P1H(P1DZOLD,HZM)
 .S TRHDZ=$$TRHD(TRH)
 .D ^P1H(TRHDZ,HZM)
 ;
 I HZM="ycg" D ^P1NEWHZ
 ;
 N H I $D(^P1HZ(HZMS,"H")) S H=^("H")
 K ^P1HZ(HZMS) S ^P1HZ(HZMS)="" N IL S IL=$O(^THZ1(%L3MYDVN,99999),-1)
 F I=IL:-1:1 N PAR S PAR=$P($G(^(I)),"\") Q:PAR'?.P&(PAR'?1":"1N.N)  K ^(I)
 I I<IL D VG^%L1SC
 F I=1:1 Q:'$D(^THZ1(%L3MYDVN,I))  D
 .I $P(^(I),"\",5)'<0,$D(^THZ(%L3MYDVN,HZM,"BIT",I)) K ^(I) Q
 S MAC2="^P1HZ(HZMS)",MAC1="^THZ(%L3MYDVN,HZM)" D ^%S1GC1 K ^THZ(%L3MYDVN,HZM)
 N I,I1 S SMS=0,SMK=0
 F I=1:1 Q:'$D(^THZ1(%L3MYDVN,I))  S SMS=SMS+$P($G(^(I)),"\",7),SMK=SMK+$P($G(^(I)),"\",5) S MAC2="^P1HZ(HZMS,I)",MAC1="^THZ1(%L3MYDVN,I)" D ^%S1GC1
 I $D(H) S ^P1HZ(HZMS,"H")=H
 I $G(^P1PRM("MM")) D PUT^%L1SCREF("^P1HZ(HZMS,""HR2"")",HZSCR,4,"MSD")
 I $$^P1PPG=3 D ^P1SDPAR(HZMS)
 S ^THZ(%L3MYDVN,HZMS)=$G(^P1HZ(HZMS))
 D PUT2
 I $G(^P1HZ(HZMS,"FROM")) S ^P1HZ(^P1HZ(HZMS,"FROM"),"TO")=HZMS
 ;;D:SMS>0!(SMK>0)
 D:SMS!SMK
 .N D,DT,T,TT
 .D ZMANK^P1PC S THZ=$G(^P1PRM("TIMEHZ"))
 .S DT=$$^%L1DC($P($G(^P1HZ(HZMS)),"\",5),3)
 .S TT=$P($G(^P1HZ(HZMS)),"\",6),TT=$P(TT,":")*60+$P(TT,":",2)
 .I '$D(HSBZIC1),'$$^P1TAWMSL(HZMS) D
 ..N IND S IND=DT_$TR($J(TT,5)," ",0)
 ..S ^P1HM(IND,HZMS)="" D ^%S2GLSV("^P1HM("""_IND_""","""_HZMS_""")",$$^P1FGIB)
 .I $G(^P1PRM("MM"))!$G(^P1PRM("FAX")),'$D(P1HZIMP) D ^P1MSDFAX(HZMS)
 .I $G(P1HZIMP)="WEB" D ^P1MSDFAX(HZMS)
 .Q
 K ^P1HL(NMB,"ycg")
 D ^P1GIBHZ(HZMS)
 L  Q
PELE0 I '$G(PELE),$E(NMB,1,2)="05"!($E(NMB,1,2)="06") S PELE=NMB
 Q
PELE ;
 I $G(PELE),'$D(^LKH(NMB)) D  I $D(^LKH(PELE)) Q
 .N NMB S NMB=PELE D GETNMB^P1HZNM S PELE=NMB I $D(^LKH(PELE)) D VA^%L1SC
 ;
 I '$D(^LKH(NMB)),$G(PELE),'$D(^KLLKTH(PELE)) D
 .N PELE1 I PELE["-" S PELE1=$TR(PELE,"-","") I $D(^KLLKTH(PELE1)) G PELE11
 .I PELE'["-",'$E(PELE),$E(PELE,1,2)'="05" S PELE1=$E(PELE,1,2)_"-"_$E(PELE,3,20) I $D(^KLLKTH(PELE1)) G PELE11
 .I PELE'["-",'$E(PELE),$E(PELE,1,2)="05" S PELE1=$E(PELE,1,3)_"-"_$E(PELE,4,20) I $D(^KLLKTH(PELE1)) G PELE11
 .S PELE1=$E(PELE,2,255)
PELE11 .I $D(^KLLKTH(PELE1)) S PELE=PELE1
 ;
 I $G(PELE),'$D(^LKH(NMB)),$D(^KLLKTH(PELE)),$G(HZM)="ycg" D  Q
 .S MAC="^KLLKTH(PELE)",FLAG=""
 .S %L1("EU")=2,%L1("BE")=6
 .S %L1("TXT1")="$$LKH^P1L(%NXN)<>25H\/%NXN<>10"
 .D ^%L1NU Q:FLAG'=""
 .N NMB0 S NMB0=NMB D  S NMB=NMB0 S $P(^THZ(%L3MYDVN,HZM),"\")=NMB D VA^%L1SC
 ..N NMB S YES=0 S NMB=INDEX D GETNMB^P1HZNM I $L(NMB),$D(^LKH(NMB)) D
 ...K %Q S %Q("Z")=NMB_" -l "_NMB0_" -n gewl 'lh zepyl"
 ...D N^%S2ASK I YES S NMB0=NMB
 Q
HZML ;  -------- HAZMANA AHARONA ?
 N T,OLD,NEW,HZML S T=$G(^THZ(%L3MYDVN,HZM)) K ^THZ1OLD($P) S ZMANKOLD=ZMANK
 S MAC1="^THZ1(%L3MYDVN)",MAC2="^THZ1OLD($P)" D ^%S1GC1 S OLD=$ZP(^THZ1OLD($P,99999)) I OLD>0,^THZ1OLD($P,OLD)?.P S OLD=OLD-1
HZML1 S HZML=$ZP(^P1HL(NMB,"")) I 'HZML D NOKDM Q
 I HZML=HZM,HZM S HZML=$ZP(^P1HL(NMB,HZM)) I 'HZML D NOKDM Q
 I $P($G(^P1HZ(HZML)),"\",11)<0 F  S HZML=$ZP(^P1HL(NMB,HZML)) Q:HZML=""  Q:$P($G(^P1HZ(HZML)),"\",11)>0
 I 'HZML D NOKDM Q
 G HZML21
HZML2(HZM,HZML) ;
HZML21 D  D A^%L1SC
 .N HZMNEW S HZMNEW=HZM N HZM S HZM=HZML D GET I '$D(HSBZIC) D VA^%L1SC,VG^%L1SC
 .I '$D(HSBZIC) S %GET=" 99 - wizrdl " D N^%L1GET I %S'=99 K ^THZ1(%L3MYDVN) S MAC1="^THZ1OLD($P)",MAC2="^THZ1(%L3MYDVN)" D ^%S1GC1 K ^THZ(%L3MYDVN) G EHZML
 .D
 ..S NEW=$ZP(^THZ1(%L3MYDVN,99999))
 ..N I F I=1:1:NEW  S ^THZ1(%L3MYDVN,I+OLD)=$P(^THZ1(%L3MYDVN,I),"\@@")  D
 ...I $G(HSBZIC) N II F II=5:1:7 S $P(^(I),"\",II)=-$P(^(I),"\",II)
 ...N I1 S I1="" F  S I1=$O(^THZ1(%L3MYDVN,I,I1)) Q:I1=""  S ^THZ1(%L3MYDVN,I,I1)=$P(^THZ1(%L3MYDVN,I,I1),"\@@") D
 ....I $G(HSBZIC) D
 .....I $E(I1,1,2)'="A-" S $P(^(I1),"\",3)=-$P(^(I1),"\",3) Q
 .....S $P(^(I1),"\",2)=-$P(^(I1),"\",2) Q
 ..N I F I=1:1:OLD S ^THZ1(%L3MYDVN,I)=^THZ1OLD($P,I)  D
 ...N I1 S I1="" F  S I1=$O(^THZ1OLD($P,I,I1)) Q:I1=""  S ^THZ1(%L3MYDVN,I,I1)=^THZ1OLD($P,I,I1)
 ..F JJ=1:1:$L(%MBG("O"),"\") S @$P(%MBG("O"),"\",JJ)=$P($G(^THZ1(%L3MYDVN,SHOLD)),RZD,JJ)
EHZML .;S ZMANK=ZMANKOLD,%FNAME="SHAA",HZM=HZMNEW D C^%L1SC S ^THZ(%L3MYDVN,HZM)=T K ^THZ1OLD($P)
 .S HZM=HZMNEW,^THZ(%L3MYDVN,HZM)=T K ^THZ1OLD($P) D GA^%L1SCREF(HZSCR,"^THZ(%L3MYDVN,HZM)")
 Q
KHZ D KHZ^P1HZNM
 Q
HRL D HRL^P1HZNM
 Q
CODTS I $G(%OLDTO)="F9" D  S %SC("ST")=1 Q
 .I $$^P1SSM(2) N LKH S LKH=NMB D ^%L1CALL("KLLKHS","LKHP","LKH") S %OLDTO="" D A^%L1SC Q
 I CODTS>2,$L(NMB)>3,$$^P1HZMH(HZM,"^THZ1("_%L3MYDVN_")") S %GET=" ! xign zrvd mlyl oi` " D N^%L1GET S %SC("ER")=1 Q
 I $L(NMB)>3,CODTS=4,'$$ISCR^P1L(NMB),'$G(^P1PRM("EZLA")) S %SAY=" ! dtwdl xeyi` oi` " X %XMSGV(1) S %SC("ER")=1 Q
 I $L(NMB)>3,CODTS=4,'$G(^P1PRM("MM")),'$G(^P1PRM("EZLA")) D  Q:$D(%SC("ER"))
 .N LKH S LKH=NMB I $D(^P1EZL(NMB)),'$G(^P1PRM("LIMIT")) S LKH=^P1EZL(NMB)
 .I LKH=NMB,$$ITRA^P1L(NMB)+TSHL>$$GDCR^P1L(NMB) S %SAY=" ! dxwz lrn " X %XMSGV(1) S %SC("ER")=1 Q
 .N YYMM S YYMM=$$YYMM(P1DZ)
 .I TSHL+$G(^P1LIM(LKH,YYMM))>$$GDCR^P1L(LKH) S %SAY=" ! dxwz lrn " X %XMSGV(1) S %SC("ER")=1 Q
 ;
 I $G(^P1PRM("NODMASR")),CODTS=4 D
 .N %MOLD S %MOLD=DMSH
 .S DMSH=0 D DMSH D P1^%L1SCSAY("DMSH")
 .N %FNAME  F %FNAME="DMSH" D REF1^%L1SCR
 Q
NEWHNH I HZM="ycg",$$HNH^P1L(NMB),'$G(HNH),'$$MHKV^P1L(NMB) S HNH=$$HNH^P1L(NMB)_"%",%SC("OUT")="HNH"
 Q
HNHM I $G(HNH),'$$^P1SSM("H") S %SC("ER")=1 Q
HNH D HNH1 N %FNAME
 D P1^%L1SCSAY("TSHL,DMSH,HNH")
 S ITRA=TSHL-$G(SHUL)-$G(SHULA)
 S %FNAME="ITRA" D V1^%L1SC
 Q
HNH1 N I,TSHL0,TAWMSL,T3 S HNH=$G(HNH)
 S TAWMSL=0,T3=0
 S TSHL=0 F I=1:1 Q:'$D(^THZ1(%L3MYDVN,I))  D
 .N A S A=$G(^(I))
 .S TSHL=TSHL+$P(A,"\",7)
 .I $L($P(A,"\")),$P(A,"\")=$G(^P1PRM("TAWMSLP")) S TAWMSL=1
 .I $L($P(A,"\")),'$D(^PRTBH($P(A,"\"))) S T3=T3+$P(A,"\",7)
 S TSHL0=TSHL
 I HNH["=" S HNH=$P(HNH,"=",$L(HNH,"=")) S:HNH'["%" HNH=HNH_"%"
 I HNH'["%" S TSHL=TSHL-HNH,HNH=$J(HNH,2,2)
 E  D
 .N HNHS
 .S HNHS=T3*HNH*.01
 .S TSHL=TSHL-HNHS,HNH=$J(HNHS,2,2)_"="_HNH
 ;
 ;-----------------------------  DMSH
 S:$G(DMSH)=""&'$$NOPAR("") DMSH=$G(^P1PRM("DSHL")) ;-- DM - DEFAULT
 ;
 I $L($G(IR)) N IND S IND=$$INDIR(IR) I IND,$G(^P1IR(IND,1)) D  ;-- DM - IR
 .S DMSH=+^P1IR(IND,1)
 ;
 S DMSHAZ=0 I $L($$AZOR^P1HZGT(NMB)),DMSHAZ S DMSH=+DMSHAZ  ;-- DM - AZOR
 ;
 I $G(^P1PRM("TSHLDM")),TSHL'<$G(^("TSHLDM")),'$$NOPAR("") S DMSH=0 ;-- SHUM BLI DM
 I $L($G(IR)) N IND S IND=$$INDIR(IR) I IND,$G(^P1IR(IND,1)) D  ;-- SHUM IR BLI DM
 .I $P(^P1IR(IND,1),"\",3),TSHL'<$P(^(1),"\",3) S DMSH=0
 ;
 I $G(^P1PRM("MM")) D
 .S DMSHM=0
 .I $L($$MSD1^P1HIPHZM(HZM,"^THZ1(%L3MYDVN)")) D  S DMSH=DMSH+DMSHM-$G(^THZ(%L3MYDVN,HZM,"DMSHM")) S ^THZ(%L3MYDVN,HZM,"DMSHM")=DMSHM
 ..S N="" F  S N=$O(MMSD(N)) Q:N=""  D
 ...I $P($G(^P1MSD(N,1)),"\",4) S DMSHM=DMSHM+$S(TSHL<$P(^(1),"\",5):$P(^(1),"\",4),1:0)
 ;
 I $L(NMB)>3,$D(^P1LKDM(NMB)) S DMSH=0 ;                  --- LAKUAH BLI DM
 I $G(NMB),$G(^P1EZL(NMB)),$D(^P1LKDM(^P1EZL(NMB))) S DMSH=0
 ;-- TAW
 I NMB=$G(^P1PRM("TAWMSL"))!TAWMSL!'TSHL,'$$NOPAR(""),'$G(HNH)!(HNH["%") S DMSH=0 I $G(^P1PRM("TAWMSLH")) D
 .N HNH0,HNH1,HNH10 S HNH0=$G(HNH),HNH1=^P1PRM("TAWMSLH"),HNH10=HNH1
 .I HNH0["%" D
 ..S HNH10=+$P(HNH0,"=",2)_"+"_HNH1
 ..S HNH1=$P(HNH0,"=",2)+HNH1-($P(HNH0,"=",2)*HNH1*.01)
 .S HNH=$J(TSHL0*HNH1*.01,2,2)_"="_HNH10_"%"
 .S TSHL=TSHL0-HNH
 I $G(^P1PRM("NODMASR")),$G(CODTS)=4 S DMSH=0 D P1^%L1SCSAY("DMSH")
 ;
 I '$D(DMSH) S DMSH=""
 S TSHL=$J(TSHL+DMSH,2,2)
 I $G(^P1PRM("IGUL")),+TSHL\1'=+TSHL D ^P1IGUL
 N %FNAME  F %FNAME="HNH","TSHL","DMSH" D REF1^%L1SCR
 Q
HNH2 I HNH2'["%" S TSHL=TSHL-HNH2+%MOLD
 E  I %MOLD<100 S TSHL=(TSHL/(100-%MOLD))*(100-HNH2)
 E  S TSHL=TSHL*(100-HNH2)*.01
 S TSHL=$J(TSHL,2,2)
 S %FNAME="TSHL" D V1^%L1SC
 S ITRA=$J(TSHL-$G(SHUL)-$G(SHULA),2,2)
 S %FNAME="ITRA" D V1^%L1SC
 D PUT^%L1SCREF("^P1HZ(HZM)",HZSCR,1,"HNH2")
 D PUT^%L1SCREF("^P1HZ(HZM)",HZSCR,1,"TSHL")
 D PUT^%L1SCREF("^P1HZ(HZM)",HZSCR,1,"ITRA")
 D PUT^%L1SCREF("^THZ(%L3MYDVN,HZM)",HZSCR,1,"TSHL")
 D PUT^%L1SCREF("^THZ(%L3MYDVN,HZM)",HZSCR,1,"ITRA")
 D PUT^%L1SCREF("^P1HZ(HZM)",HZSCR,1,"HNH2")
 Q
TSF D TSF^P1HZMS Q
DMSH S TSHL=TSHL-%MOLD+DMSH,ITRA=TSHL-$G(SHUL)-$G(SHULA)
 D P1^%L1SCSAY("TSHL,ITRA")
 Q
MKBL I MKBL,$G(^P1PRM("BDNOCH")),$G(^FILE(MKBL,"CIO"))'="I" S %SAY=" ! gkep `l caerd " X %XMSGV(1) S %SC("ER")=1 Q
 S MKBL1=$G(^NAME(MKBL,1))
 Q
PAR0 S %ZMSF="",%ZMSL="*.u"
 N OLD,T
 ;;I $D(HSBZIC) S OLD=0,T=$G(^THZ(%L3MYDVN,HZM)),SHOLD=1 D HZML2(HZM,HSBZIC) S HSBZIC1=HSBZIC K HSBZIC Q
 Q
SUG I $G(^THZ1(%L3MYDVN,SH))["\@@" Q
 I %OLDTO="F7" S MAC="^P1EZP(PAR)" K %L1 D  I FLAG'="" S %SC("ST")=1 Q
 .S %L1("EU")=2,%L1("BE")=9
 .S %L1("TXT1")="$G(^P1SUG(%NXN))<>12\/%NXN<>5"
 .D ^%L1NU Q:FLAG'=""  S SUG=INDEX
 I %OLDTO="F9"!(%OLDTO="F10") D TSF S %SC("ST")=1 Q
 I SUG'?.P,'$D(^P1EZP(PAR,SUG)) S %SAY=" oekp `l beq " X %XMSGV(1) S %SC("ST")=1 Q
 S PAR1=$S(SUG'?.P:$G(^P1SUG(SUG))_" ",1:"")_$$SHEM^P1P(PAR)
 Q
KAM I $G(^THZ1(%L3MYDVN,SH))["\@@" Q
 I 'KAM S %SC("ER")=1 Q
 I %MOLD,KAM'=%MOLD S TSF=$J(TSF/%MOLD*KAM,2,2)
 D TSF
 S %SC("TO")="PL"
 Q
HN S SUM=KAM*MH
 I HN,HN["%" S SUM=SUM*(100-HN)*.01
 I HN,HN'["%" S SUM=SUM-HN
 S SUM=$J(SUM,2,2)
 Q
HZG D ^P1HZG Q
PC N SHET,KAMET
 S KAMET=1
 S PRT=$J S MDPB="" F SHET=1:1:KAMET D ^P1PC H 1
 K ^S111($J),MDPB
 Q
ER1 I $P($ZS,",",3)'["CTRAP" L  D KILLFLAG S %NOASKEXIT="" G ER^%L1X
 I $G(HZM),$G(^P1HZ(HZM,"S")) S %SAY=" ! zepyl ozip `l " X %XMSGV(1) S $ZT="ZG "_$ZL_":ER1^P1HZ" G BEG
 I '$D(^THZ1(%L3MYDVN)) G BG ;;G BEG
 G ER21 ;;B2
ER2 I $P($ZS,",",3)'["CTRAP" L  D KILLFLAG S %NOASKEXIT="" G ER^%L1X
 Q:$G(%BS)
ER21 I $G(^P1PRM("MM")) S %FNAME="MSD" S $ZT="ZG "_$ZL_":ER1^P1HZ" S %FNAME("END")="MSD1" D B11
 Q:$G(%BS)  S $ZT="ZG "_$ZL_":ER1^P1HZ" G B10
 ;
PRH Q:'$D(^THZ1(%L3MYDVN,1))  N N
 Q:$G(^THZ1(%L3MYDVN,1))?.P
 S N="^THZ1(%L3MYDVN,"""")"
 F  S N=$Q(@N) Q:N=""  Q:N'["^THZ1"  I $E(@N,$L(@N)-2,$L(@N))'="\@@" S @N=@N_"\@@"
 Q
PRH1 Q:'$D(^THZ1(%L3MYDVN,1))  N N
 Q:$G(^THZ1(%L3MYDVN,1))?.P
 S N="^THZ1(%L3MYDVN,"""")"
 F  S N=$Q(@N) Q:N=""  Q:N'["^THZ1"  I $E(@N,$L(@N)-2,$L(@N))="\@@" S @N=$P(@N,"\@@")
 Q
SHAA K %SCO Q:$G(SHAA)!$P($G(SHAA),":",2)
 I $G(HSBZIC) D  D P1^%L1SCSAY("TRH,SHAA,HRA2") S %L1SC(HZSCR,"SHAA")=SHAA Q
 .S HRA2=HSBZIC_" dpnfd lehia",SHAA=$$GET1^%L1SCREF($G(^P1HZ(HSBZIC)),HZSCR,1,"SHAA")
 .S TRH=$$GET1^%L1SCREF($G(^P1HZ(HSBZIC)),HZSCR,1,"TRH")
 S SHAA=$P(ZMANK,"  ",2)*60+$P($P(ZMANK,"  ",2),":",2)+$$DAKOT("")
 S SHAA=$TR($J(SHAA\60,2)," ",0)_":"_$TR($J(SHAA#60,2)," ",0)
 S:SHAA>23 $P(SHAA,":")=0_(SHAA-24),TRH=$$^%L1DC($$^%L1DC($P(ZMANK,"  "),3)+1,1)
 I $G(^P1PRM("MSHAA")) S SHAA=$TR($J(^("MSHAA"),2,0)," ",0)_":00"
 N %FNAME S %FNAME="TRH" D V1^%L1SC
 Q
SHAA2 ;
 I %OLDTO="F9" I $$^P1SSM(2) D PUT2 S LKH=NMB D ^%L1CALL("KLLKHS",HZSCR,"LKH") Q
 I %OLDTO="F8" D  S %SC("ST")=1,(%OLDTO,%TO)="" Q
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%SCRN,CMNT,HZM) D ^%L1C
 .S %FNAME="CMNT",FRST=0 D GETF^%L1SC
 I %OLDTO="HOME" S %BS=1 Q
 ;
 I SHAA?.P S %SC("ER")=1 Q
 I $G(NMB),$D(^P1LKWK(NMB)) D
 .K %Q S %Q("Z")="mcew reayn dpnfd wizrdl" D N^%S2ASK Q:'YES
 .N N,JOM,HZMOLD,DT S N=9999999,JOM=$$^%L1DC($$^%L1DC(TRH,3),9),HZMOLD=""
 .F  S N=$O(^P1HL(NMB,N),-1) Q:N=""  S DT=$$^%L1DC($P($G(^P1HZ(N)),"\",5),3) I DT<P1DZ,JOM=$$^%L1DC(DT,9) S HZMOLD=N Q
 .I 'HZMOLD S %SAY=" ! dni`zn dpnfd `vnp `l " X %XMSGV(1) Q
 .S SH=1,NOPARIT="" D HZML^P1HZMS(HZM,HZMOLD)
 Q
DAKOT(DUMP) ;
 I '$L($G(IR)) G ENDDK
 N INDIR S INDIR=$$INDIR(IR)
 I INDIR,$P($G(^P1IR(INDIR,1)),"\",2) Q $P($G(^P1IR(INDIR,1)),"\",2)
ENDDK Q $G(^P1PRM("TIMEHZ"),30)
PUT2 ;
 Q:$G(NMB)=""  Q:NAME=""
 I '$D(^LKH(NMB)) D  G PUT21
 .S DATPTH=$$^%L1DC($H,1) D PUT2^P1L(NMB,"DATPTH="_DATPTH)
 .I $G(^P1PRM("ISCRY")) D PUT2^P1L(NMB,"ISCR=k")
 I '$$DATPTH^P1L(NMB) D
 .N IND S IND=$O(^P1HL(NMB,"")) Q:'IND
 .S DATPTH=$$^%L1DC($G(^P1HL(NMB,IND)),1) I DATPTH D PUT2^P1L(NMB,"DATPTH="_DATPTH)
 N YES Q:$D(P1HZIMP)&($D(^LKH(NMB))=11)  G:$D(P1HZIMP) PUT21
 ;;I $D(^LKH(NMB)),$$ISCR^P1L(NMB) D  Q:'YES
 I $D(^LKH(NMB)) D  Q:'YES
 .S YES=0 I NAME'=$$LKH^P1L(NMB)!(KTV'=$$KTV^P1L(NMB))!(DIRA'=$$DIRA^P1L(NMB))!(BAIT'=$$BAIT^P1L(NMB))!(IR'=$$IR^P1L(NMB))!(CMNT'=$$CMNT^P1L(NMB)) D
 ..I $G(^P1PRM("LKHFREE")) S YES=1 Q
 ..S %GET="99 - gewl qihxka gewl ihxt zepyl" D N^%L1GET I %S'=99 Q
 ..I $$^P1SSM(2) S YES=1
PUT21 N RZD S RZD="*" Q:NAME=""  Q:NMB=""
 I $$TELB^P1L(NMB)="" D PUT2^P1L(NMB,"LKH="_NAME_"<>KTV="_KTV_"<>TELB="_NMB_"<>DIRA="_DIRA_"<>KOMA="_KOMA_"<>BAIT="_BAIT_"<>CNISA="_CNISA_"<>CMNT="_CMNT_"<>IR="_IR_"<>MIKUD="_$G(MIKUD)_"<>PELE="_$G(PELE)) Q
    I $$TELB^P1L(NMB) D PUT2^P1L(NMB,"LKH="_NAME_"<>KTV="_KTV_"<>DIRA="_DIRA_"<>KOMA="_KOMA_"<>BAIT="_BAIT_"<>CNISA="_CNISA_"<>CMNT="_CMNT_"<>IR="_$G(IR)_"<>MIKUD="_$G(MIKUD)_"<>PELE="_$G(PELE))
 Q
MSD ;
 Q:'$G(^P1PRM("MM"))
 Q:'$D(%MOLD)
 I %TO="END" S %BS=1 Q
 I %TO="PGLN" D  S:'$G(HZMOLD) %SC("ST")=1 Q
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,HZM,HZMOLD,NMB,MSD) D ^%L1C,^P1IN
 .S SH=+$O(^THZ1(%L3MYDVN,99999),-1)+1 S %SCRN=HZSCR I $L(NMB)>3 S %SCRN="P1HZ"
 .D ^%L1CALL("P1HIPHZM",HZSCR,"NMB,HZM")
 .I $G(HZMOLD) D HZML^P1HZMS(HZM,HZMOLD) S MSD=$$MSD^P1HIPHZM(HZMOLD) Q
 K ^P1TFRM($P),^P1TFRIM($P) I '$D(^P1TFRA(MSD)) S %SAY=" ! z`f dcrqnl hixtz xcbed `l " X %XMSGV(1) ;Q
 D TFRACTM^P1TFR(MSD)
 S ^P1MLZ(HZM)=MSD
 N IND S IND=$O(^THZ1(%L3MYDVN,99999),-1) I IND,$G(^THZ1(%L3MYDVN,IND))?.P S IND=IND-1
 I $G(%MOLD)'=MSD S ^THZ1(%L3MYDVN,IND+1)=":"_MSD_"\\"_$G(^P1MSD(MSD))_"\\\\\"_$TR($J("",18)," ","-")_"\@@!"
 L  Q
KILLFLAG I $G(NMB),$G(^FLAG(NMB))=$$^%L3MYDVN K ^FLAG(NMB)
 Q
BDFLAG ;
 K BDFLAG Q:'$G(NMB)
 I $G(^FLAG(NMB)),$G(^FLAG(NMB))'=$$^%L3MYDVN S %SAY=" ! "_^FLAG(NMB)_" seqnn gewld mr micaer " X %XMSGV(1) S BDFLAG=$S($D(P1S)!$D(HSBZIC1)!$D(P1WND):"END1",1:"BEG") Q
 I $D(^VIEWONLY) S %SAY=" ! zeycg zepnfd lawl oi` " X %XMSGV(1) S BDFLAG=$S($D(P1S)!$D(HSBZIC1)!$D(P1WND):"END1",1:"BEG") Q
 D SET^P1KLFL(NMB) Q
IR0 ;
 I $G(%SCO)["CMNT" S %SCO=$P(%SCO,"CMNT,",1)_","_$P(%SCO,"CMNT",2)
 Q:$L($G(IR))
 I $G(MIR)'="" S IR=MIR K MIR Q
 N IR0 S IR0=$G(^P1PRM("IR")) D HIR(IR0) I $L($G(IR))  S %L1GET="",%OLDTO="" D IR Q
 S IR=$G(^P1PRM("IR"))
 Q
IR I %OLDTO="F7" N IR0 S IR0=IR D HIR(IR)
 I $L($G(IR)) D  D HNH1 D P1^%L1SCSAY("DMSH")
 .N I,HLF,OT F I=96:1:122 S OT=$C(I) S HLF(OT)=$S(OT="`":"r",OT="r":"`",OT="e":"a",OT="a":"e",OT="h":"z",OT="z":"h",OT="k":"w",OT="w":"k",OT="y":"q",OT="y":"q",1:OT)
 .K ^VRM($J)
 .S KTV1=$$INV^%L1FRM(KTV) I $L($G(IR)),$L(KTV1),$D(^P1AREA(IR)),'$D(^P1AREA(IR,KTV1)) D
 ..N N,I S N=$E(KTV1) F  S N=$O(^P1AREA(IR,N)) Q:N=""  Q:$E(N)'=$E(KTV1)  D
 ...N KTV11 S KTV11=$TR(KTV1,"'ied",""),N11=$TR(N,"'ied","")
 ...I N11[KTV11 S ^VRM($J,N)="" Q
 ...I N11[$TR(KTV11,"`","r") S ^VRM($J,N)="" Q
 ...I N11[$TR(KTV11,"h","z") S ^VRM($J,N)="" Q
 ...I N11[$TR(KTV11,"w","k") S ^VRM($J,N)="" Q
 ...I N11[$TR(KTV11,"r","`") S ^VRM($J,N)="" Q
 ...I N11[$TR(KTV11,"z","h") S ^VRM($J,N)="" Q
 ...I N11[$TR(KTV11,"k","w") S ^VRM($J,N)="" Q
 ...N OK S OK=1 F I=1:1:$L(KTV11) I N11'[$E(KTV11,I),N11'[$G(HLF($E(KTV11,I),$C(255))) S OK=0 Q
 ...I OK S ^VRM($J,N)="" Q
 ..S MAC="^VRM($J)",%L1("EU")=2,%L1("BE")=4,%L1("TXT1")="$$INV^%L1FRM(%NXN)<>20H"
 ..D ^%L1NU K ^VRM($J) I FLAG="" D  Q
 ...N KTVN S KTVN=$$INV^%L1FRM(INDEX)
 ...I KTVN'=KTV S %GET("IS")=" {} "_KTVN_" {} aegxl {} "_KTV_" {} aegx silgdl " K %L1GET D IS1^%L1GET Q:'YES
 ...S KTV=KTVN D P1^%L1SCSAY("KTV")
 ..S %GETIN=1,%GET="2 - jiyndl , 1 - aegx my owzl" D N^%L1GET I %S=1 S NNN=14 Q
 .S AZOR=$$AZOR^P1HZGT(NMB) D P1^%L1SCSAY("AZOR")
 Q
HIR(IR0) ;
 S IR="" I $D(^P1IR) D  Q
 .S %L1("IND")=$$INDIR(IR0) I '%L1("IND") K %L1("IND")
 .S %L1("T1")=" <ESC> - mixrd lk "
 .S MAC="^P1IR",%L1("EU")=1,%L1("BE")=3
 .D ^%L1NU I FLAG="",$G(INDEX) S IR=^P1IR(INDEX)
 Q
INDIR(IR0) N N S N="" I $G(IR0)="" Q " "
 I IR0[")" S IR0=$P(IR0,")",2,25)
 F  S N=$O(^P1IR(N)) Q:N=""  S NI=^(N) S:NI[")" NI=$P(NI,")",2) I $TR(NI," ","")=$TR(IR0," ","") Q
 Q N
TRHD(TRH) ;
 N TRHD,TRHDZ S TRHD=$$^%L1DC(TRH,3)
 S TRHDZ=$S(TRHD'>P1DZ:P1DZ,TRHD-P1DZ>1:TRHD,SHAA<$G(^P1PRM("SHAAZ"),6):P1DZ,1:TRHD)
 Q TRHDZ
NOPAR(DUMP) ;
 I '$D(^THZ1(%L3MYDVN,1)) Q 1
 N I,OK S OK=1 F I=1:1 Q:'$D(^THZ1(%L3MYDVN,I))  I $E($P(^(I),"\"))'?.P S OK=0
 Q OK
YYMM(H) Q $E($$^%L1DC(H,2),1,4)
TEZLA ;
ZR S %GET=": iy`xd gewl 'qn ++23,60,HH,,,C#"_$G(LKHN)_"++10,E,I++++++^LKH\\\8\VP\\$D(^P1EZLI(%NXN))"
 D ^%L1GET I %S=""!(%TO="END") D  Q
 .I '$$ISCR^P1L(NMB) S %SAY=" ! dtwdl xey` oi` " X %XMSGV(1) D
 ..S CODTS=1 D P1^%L1SCSAY("CODTS")
 ..S $P(^P1HZ(HZM),"\",21)=CODTS
 ..S NOCAOK=1
 I $D(^P1EZL(%S)) S %SAY=" ! iy`x gewl `l df " X %XMSGV(1) G ZR
 S (LKHN,LKHR)=%S,$P(^P1HZ(HZM),"\",27)=LKHN
 I $L(LKHN)>3,$D(^P1LKDM(LKHN)) S DMSH=0 ;  --- LAKUAH BLI DM
 S HNH=$$AH^P1L(LKHN)_"%" D HNH S PUTHN="" D ^P1PUTHN
 S HRAED=$G(^LKH(LKHR))_" "_LKHR_" : iy`x gewl"
 S $P(^P1HZ(HZM,"HR2"),"\\",6)=HRAED
 D P1^%L1SCSAY("HRAED")
 Q
HZMMSL ; ------- LE MESHALEAH
 D ^%L1TS
 S SHM="HB1",ITS=3,IET="ETHB1" K P1HZTM,P1HZHB,P1HZHB2,P1HZHB3
 S P1HZHB1="M",N1=1,SM=1 K P1TNOPR,BLIPR
 D MDP^P1PC
 N P1HZMSL
 I $G(P1HZHB1)="M",$G(^P1PRM("MDPMSL"))>2 D ^P1MDPMSL(1) S P1HZHB1("MSL")=1,P1HZMSL=""
 I '$D(%MDP("B")) D MDP^P1PC
 D P2^P1HZTM
 I $D(P1HZMSL),$G(^P1PRM("MDPMSL"))>2,^("MDPMSL")["," D
 .S P1HZHB1="M",P1HZHB1("MSL")=2
 .I $E($G(^START),1,7)=2520483 S P1HZHB1("R")="" ;-- BE-52
 .D ^P1MDPMSL(2)
 .I '$D(%MDP("B")) D MDP^P1PC
 .D P2^P1HZTM
 K P1HZHB1
 Q
NOKDM Q
 
 
 

P1HZHZ
P1HZHZ ; HAZAGAT HAZMANA                [ 05.06.07 18:48 ] [ 01.06.07 15:13 ] [ 02.01.07 16:10 ]
 N (%XMSG,%XMSGV,%XMSGN,%MSC,%MBG,%UPRCOD,HZM,GLBV,GLBV1,I,P1HZIMP) D ^%L1C,^P1IN
2 ;
 I '$D(GLBV("PRINT")) D
 .X %chista
 .S %SAY=" dpnfd zbvd " X %XMSGV
 I $G(GLBV("PRINT"))'=2 K ^S111($J) S I=0
 S %SCRN=HZSCR
 S LINEPC="S TXT="""" D S1"
 D ^P1CALC(GLBV1)
 ;;S RKZ=0 I '$D(GLBV("NOZRKZ")) K %Q S %Q("Z")="zfkexn dxeva dpnfd bivdl",%Q("X")=25,%Q("Y")=10,%Q("U")=$S($G(^P1PRM("HSBRKZ")):"k",1:"l") D ^%S2ASK I YES S RKZ=1
 S RKZ=0 I '$D(GLBV("NOZRKZ")),'$D(P1HZIMP) X %chista K %Q S %Q("Z")="zfkexn dxeva dpnfd bivdl",%Q("X")=25,%Q("Y")=10,%Q("U")="l" D ^%S2ASK I YES S RKZ=1
 I $D(GLBV("NOZRKZ")) S RKZ=+GLBV("NOZRKZ")
 D HEAD
 I RKZ D HSBRKZ^P1HZTH(GLBV1) S GLBV1="^VRM1($J)"
21 D HEAD1 S N1="",PROTH=0 F  S N1=$O(@GLBV1@(N1)) Q:N1'?1N.N  S ST=^(N1) D LINE D
 .S N2="",PRTSF=0 F P1H=1:1 D:P1H=1&($D(@GLBV1@(N1))>9) HEAD2 S N2=$O(@GLBV1@(N1,N2)) Q:N2=""  S ST=^(N2),MH2=$S(N2["A-":0,1:$P(ST,"\",2)) D:$D(^(N2))<10 LINE2 D
 ..S N3="" F P1H1=1:1 S N3=$O(@GLBV1@(N1,N2,N3)) Q:N3=""  S ST=^(N3) D LINE3
 ..I P1H1>1 S TXT="" D S1
 .I PRTSF S TXT="" D S1 ;,S1
 D HEADN I GLBV["^P1HZ" S MAC1="^P1HZ(HZM)",MAC2="^P1HZ0(HZM)" D ^%S1GC1
 I $D(GLBV("VIEW")) K R,L,U S %S2V("TXT1")="<ESC> - d ` i v i ",TXT(1)="",%HBRY="" S %S2V("RIGHT")=80 D ^%S2VIEW I '$D(GLBV("NOZPC")) D
Z2 .N P1HZMET S %ZMSL="=",%GET="<ESC> - z`vl ,2 - zegec zqtcnl, 1 - dtew zqtcnl qitcdl" D N^%L1GET
 .I %S=1 S P1HZMET="",NMB=$P($G(@GLBV),"\") D ^P1HZM Q
 .I %S=2 D  Q
 ..;;K ^S222($J) N I
 ..;;F I=1:1:$G(^PL("LOGO")) S ^S222($J,I)=""
 ..;;F I=1:1 Q:'$D(^S111($J,I))  S ^S222($J,I+$G(^PL("LOGO")))=^S111($J,I)
 ..;;K ^S111($J) M ^S111($J)=^S222($J) K ^S222($J)
 ..I $G(^PL("LOGO")) S %L1OUT("LOGO")=^PL("LOGO")
 ..I $G(^PL("2MG")) S %L1OUT("2MG")=2
 ..S PRT=$J D ^%L1LPT Q:%EROP
 ..S %GET=" <ENTER> ugle dpken zqtcn m`d weca " D N^%L1GET I $G(%TO)="END" C USTR Q
 ..S %L1OUT("PRINTER")="" D ZP1^%L1OUT
 ;
 I '$D(GLBV("VIEW")),$D(GLBV("PRINT")) D
 .I $G(GLBV("PRINT"))=2 Q
 .S PRT=$J D ^%L1LPT Q:%EROP
 .S %L1OUT("PRINTER")="" D ZP1^%L1OUT
 K:$G(RKZ) ^VRM1($J) Q  ;--- LO LEVATEL S111
 ;
HEAD ;
 N HZSCR D ^P1IN
 I $G(HZM),$L($P($G(^P1HZ(HZM)),"\"))>3 S HZSCR="P1HZ"
 D GA^%L1SCREF(HZSCR,GLBV)
 I $G(GLBV("PRINT"))=2 D  Q
 .N NMB S NMB=$P($G(^P1HZ(HZM)),"\")
 .I $L(NMB)>3,$D(^P1HZ(HZM,"ETTM")) D
 ..S IET="ETTM",ITS=1,SHM="TM",P1HZTM="",TM=$G(^P1HZ(HZM,"ETTM"))
 ..D KOT^P1HZTM
 ..S I=$ZP(^S111($J,""))
 ..S TXT="" D S1
 ;
 N N S N="" F  S N=$O(^SCR(HZSCR,"P","NM",N)) Q:N=""  D
 .N A S A=$G(^(N)) Q:A=""
 .S %SCV("MS",A)=$G(@A)
 N NMB S NMB=$P($G(^P1HZ(HZM)),"\")
 S %SCV("MS","HZM")=HZM
 I $L(NMB)>3 D
 .N L F L="IR","MIKUD","PELE" I $G(@L)="" S @(L_"=$$"_L_"^P1L(NMB)")
 .F IJ="TRH","NMB","NAME","KTV","IR","BAIT","DIRA","KOMA","CNISA","SHAA","CMNT","HZM" D
 ..S %SCV("MS",IJ)=$G(@IJ)
 .N KTV S KTV=%SCV("MS","KTV")
 .I DIRA,BAIT S KTV=BAIT_"/"_DIRA_" "_KTV G KTVM1
 .I BAIT S KTV=BAIT_" "_KTV
KTVM1 .I $L(KOMA) S KTV=KOMA_" dnew "_KTV
 .I $L($G(IR)) S KTV=IR_","_KTV
 .S %SCV("MS","KTV")=KTV
 I $G(%SCV("MS","MKBL")) S %SCV("MS1",3)=$G(^NAME(%SCV("MS","MKBL"),1))
 S %SCV("MS1",70)="" I $G(NCAB) S %SCV("MS1",70)="dlaw/qn zipeayg"
 S %SCV("MS","HSB2")=$G(^P1HZ(HZM,"ETHB2"))_" i`xy` oeayg"
 S %SCV("SCRN")=HZSCR,%SCV("SC")=I,%SCV="V" D SCH^%L1SCV
 S I=$ZP(^S111($J,""))
 S TXT="" D S1
 Q
HEAD1 ; -- dvit zxhew zbvd
 N STG
 S STG=^SCR(HZSCR,"G","STG")
 S (TXT,KAV)=$P(STG,":")_$TR($J("",$L(STG)-5)," ","-") D S1
 S TXT=STG D S1
 S TXT=KAV D S1
 Q
HEAD2 ;
 Q
HEADN ;
 I $D(P1MSDFAX) D  Q
 .I '$G(^P1PRM("MMZZ")),$G(^P1PRM("MM")) D
 ..S TXT="" D S1
 ..S TXT=KAV D S1
 ..S TXT=$J("",21)_$J(SMSD,7,2)_" : dcrqnl k""dq" D S1
 ..S TXT="" D S1
 ..S TXT=$J("",21)_" : dpnfda zecrqn zniyx"  D S1
 ..S TXT=$J("",21)_" ---------------------"  D S1
 ..N A S A=$$MSD1^P1HIPHZM(HZM,GLBV1)
 ..N N S N="" F  S N=$O(MMSD(N)) Q:N=""  S TXT=$J(MMSD(N),30) D S1
 .S TXT="" D S1
 .S TXT=$J("",28)_" : dpnfdl k""dq" D S1
 .S TXT=$J("",28)_" --------------" D S1
 .I HNH S TXT=$J("",21)_$J(HNH,7,2)_" : dgpd" D S1
 .I DMSH S TXT=$J("",21)_$J(DMSH,7,2)_" : gelyn inc" D S1
 .S TXT=$J("",21)_$J(TSHL,7,2)_" : melyzl " D S1
 .S TXT="" D S1
 .I '$$^P1HZMH(HZM),'$D(P1HZIMP) S TXT=$J($G(^P1CODTS(CODTS))_" : melyz zxev ",42) D S1
 .;;S TXT="" D S1 S TXT="" D S1
 .;;S TXT=$J("",18)_" !!! dpnfd zrye jix`zl al miyl `p " D S1
 ;
 D ^P1HEADN(HZSCR,GLBV,GLBV1)
 S TXT="" D S1 K %SCV
 Q
LINE ; --
 I $D(P1MSDFAX),'$G(^P1PRM("FAXCOD")) S $P(ST,"\")=""
 I $G(RKZ) S $P(ST,"\",8)=""
 ;;S TXT=$E($$SCG^%L1SCV(HZSCR,ST,"\"),4,255)
 S TXT=$$SCG^%L1SCV(HZSCR,ST,"\")
 N LH,HR S LH=$L($P($G(^SCR(HZSCR,"G","STG")),":",2))
 S HR=$P(ST,"\",8)
 I '$D(P1MSDFAX)!$G(P1PRM("FAXCOD")) S TXT=$$SPR^%L1FRM(TXT)_"("_$TR($J(N1,2)," ",0)_$S(ST["\@@":"*",1:" ")
 D S1
 I $L(HR)>LH D
 .N ST S ST="\\\\\\\"_$E(HR,$L(HR)-(2*LH)+1,$L(HR)-LH)
 .S TXT=$$SCG^%L1SCV(HZSCR,ST,"\") D S1
 I $G(^P1PRM("SD")),$P(ST,"\",9) S TXT=$J("",3)_$P(ST,"\",9)_" : micreq" D S1 S TXT="" D S1
 I $D(P1MSDFAX) S SMSD=SMSD+$P(ST,"\",7)
 I $E(ST)="-",$P(ST,"\")["%" S TXT="" D S1
 Q
LINE2 ; --
 S ST=N2_"\"_ST S PRTSF=1
 I $D(P1MSDFAX),'$G(^P1PRM("FAXCOD")) S $P(ST,"\")=""
 ;
 I $E(N2,1,2)="A-" Q:'$P(ST,"\",3)  D  Q
 .I $G(RKZ) S $P(ST,"\",4)=""
 .N KM S KM=$P(ST,"\",3) S KM=$S(KM<0:"<"_KM_">",1:$J(KM,2))
 .S TXT=$$HBR^%L1FRM($P(ST,"\",4),18)_"    "_KM_" : zenk "_$J($P(ST,"\",2),20)_$S($D(P1MSDFAX)&'$G(^P1PRM("FAXCOD")):"",1:" "_$J($P(N2,"-",3),4)) D S1
 ;
 I ST["\+\" S TXT=$$SCG^%L1SCV("P1TSF",ST,"\") D S1 Q
 ;
 I $G(RKZ) S $P(ST,"\",5)=""
 ;
 S TXT=$$SCG^%L1SCV("P1TSFN",ST,"\") D S1
 N LH,HR S LH=$L($P($G(^SCR("P1TSFN","G","STG")),":",2))
 S HR=$P(ST,"\",4)
 I $L(HR)>LH D
 .N ST S ST="\\\"_$E(HR,$L(HR)-(2*LH)+1,$L(HR)-LH)
 .S TXT=$$SCG^%L1SCV(HZSCR,ST,"\") D S1
 Q
LINE3 ;
 N N23,DLT2,TSF3 S DLT2=19 S N23=N2
 S LINEPC="S TXT="""" D S1"
 I $P(ST,"\") D  X LINEPC D LINE2 Q
 .N N2,PAR S PAR=$P(ST,"\"),COL0=$P(ST,"\",3)
 .I N23["A-" S ST=$P(ST,"\",2,3)_"\"_$P(ST,"\",6) S N2="A-99-"_PAR Q
 .;S ST=$P(ST,"\",2)_"\0\"_$P(ST,"\",3)_"\"_$P(ST,"\",6) S N2=PAR S DLT2=21
 .N MHT,CD S CD=$P($G(@GLBV1@(N1)),"\")
 .S MHT=$G(MH2)
 .S ST=$P(ST,"\",2)_"\"_MHT_"\"_$P(ST,"\",3)_"\"_$P(ST,"\",6) S N2=PAR S DLT2=21
 ;
 S PAR=$P(ST,"\",4)
 S ST=$P(ST,"\",5)_"\0\"_$G(COL0,1)_"\"_$P(ST,"\",6) N N2 S N2=PAR,TSF3="" D LINE2
 Q
S1 S ^S111($J,$ZP(^S111($J,99999))+1)=$S($D(TSF3):$E(TXT,5,255),1:TXT)
 Q
 
 

P1L
P1L ; PARAMETRIM LAKOHOT (PIZZERIA)                       [ 13.06.07 11:21 ] [ 12.06.07 07:12 ] [ 15.10.06 18:01 ]
LKH(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH))#2) Q "??? "_LKH
 Q $P(^LKH(LKH),"*")
KTV(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,1))#2) Q "?????"
 Q $P(^LKH(LKH,1),"*",5)
KTV1(LKH) N KTV S KTV=$$KTV(LKH)
 I $$DIRA(LKH),$$BAIT(LKH) S KTV=$$BAIT(LKH)_"/"_$$DIRA(LKH)_" "_KTV G KTV11
 I $$BAIT(LKH) S KTV=$$BAIT(LKH)_" "_KTV
KTV11 ;
 I $L($$IR(LKH)) S KTV=$$IR(LKH)_","_KTV
 Q KTV
KTV2(LKH) N KTV S KTV=$$KTV(LKH)
 I $$DIRA(LKH),$$BAIT(LKH) S KTV=$$BAIT(LKH)_"/"_$$DIRA(LKH)_" "_KTV Q KTV
 I $$BAIT(LKH) S KTV=$$BAIT(LKH)_" "_KTV Q KTV
 Q KTV
 ;
KTVM(LKH) ;
 N KTV
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,1))#2) Q "?????"
 S KTV=$$KTV(LKH)
 I $$DIRA(LKH),$$BAIT(LKH) S KTV=$$BAIT(LKH)_"/"_$$DIRA(LKH)_" "_KTV G KTVM1
 I $$BAIT(LKH) S KTV=$$BAIT(LKH)_" "_KTV
KTVM1 I $$KOMA(LKH) S KTV=$$KOMA(LKH)_" dnew "_KTV
 I $L($$IR(LKH)) S KTV=$$IR(LKH)_","_KTV
 Q KTV
KTVMM(LKH) ;
 N KTV S KTV=$$KTVM(LKH) Q:KTV?.P $$MIKUD(LKH)
 I $$MIKUD(LKH) S KTV=$$MIKUD(LKH)_" "_KTV
 Q KTV
ITRA(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q $P(^LKH(LKH,2),"*",4)
GDCR(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,2))#2) Q "?????"
 I $P(^LKH(LKH,2),"*",3)'>0 Q 9999999
 Q +$P(^LKH(LKH,2),"*",3)
ISCR(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,2))#2) Q $S($G(^P1PRM("ISCRY")):1,1:0)
 Q ($P(^LKH(LKH,2),"*",2)="k")
ISCH(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q ($P(^LKH(LKH,2),"*",1)="k")
SHOTEF(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q $P(^LKH(LKH,2),"*",14)
EMAIL(LKH) ;
 I $G(LKH)="" Q "???"
 I $L(LKH)<4 Q ""
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q $P(^LKH(LKH,2),"*",22)
SHIVUK(LKH) ;
 I $G(LKH)="" Q "???"
 I $L(LKH)<4 Q 0
 Q $$SUGL1(LKH)["xign `ll"
BAR(LKH) ;
 I $G(LKH)="" Q "???"
 I $L(LKH)>3 Q 0
 N SUGL1 S SUGL1=$$SUGL1(LKH)
 Q (SUGL1["xa"!(SUGL1["BAR"))
MAM(LKH,DT) ;
 I $$NOMAM(LKH) Q 0
 G MAM1
MAMD(DT) ;
MAM1 I '$G(DT) Q ^P1PRM("MAM")
 I DT<$$^%L1DC("15.06.02",3) Q 17
 I DT<$$^%L1DC("01.03.04",3) Q 18
 I DT<$$^%L1DC("01.09.05",3) Q 17
 I DT<$$^%L1DC("01.07.06",3) Q 16.5
 G MAM21
MAM2(DT) ;
MAM21 I $D(^P1MAM(DT)) Q ^P1MAM(DT)
 I $O(^P1MAM(DT))'="" Q $G(^P1MAM($O(^P1MAM(DT))))
 Q ^P1PRM("MAM")
NOMAM(LKH) ;
 I '$G(^P1PRM("MAM")) Q 1
 I $G(LKH)="" Q "???"
 I $L(LKH)<4 Q 0
 Q $$IR(LKH)["zli`"
ASM(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q ($P(^LKH(LKH,2),"*",12)="k")
MAZAV(LKH) ;
 ;I $G(LKH)="" Q "???"
 ;I '($D(^LKH(LKH,2))#2) Q "?????"
 I $P($G(^LKH(LKH,2)),"*",18)="d" Q 0.5
 Q $P($G(^LKH(LKH,2)),"*",18)'="q"
HALL(LKH) I $G(LKH)="" Q "???"
 ;;Q $G(^P1HALLSI(LKH))
 Q +$G(^P1HLDRI(LKH))
CGUI(LKH) I $G(LKH)="" Q "???"
 I $L(LKH)>3 Q "???"
 N SUGS S SUGS=$$SUGS(LKH) I SUGS="" Q ""
 Q $P($G(^SUGS(SUGS,1)),"\")
PELE(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q $P(^LKH(LKH,2),"*",19)
MZM(LKH) ;
 I $G(LKH)="" Q "???"
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q ($P(^LKH(LKH,2),"*",15)="k")
DATPTH(LKH) ;
 I $G(LKH)="" Q ""
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q $P(^LKH(LKH,2),"*",13)
HESB(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",1)
HNH(LKH) Q:$G(LKH)="" ""  Q:$$SUGL(LKH)="" ""
 N LKHR S LKHR=LKH I $G(^P1PRM("LKHR")),$G(^P1EZL(LKH)) S LKHR=^P1EZL(LKH)
 Q +$TR($G(^SUGL(+$$SUGL(LKHR),1))," ","")
TZ(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",2)
BAIT(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",3)
DIRA(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",6)
KOMA(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",4)
TELB(LKH) Q:$G(LKH)="" ""  Q $S($P($G(^LKH(LKH,1)),"*",7):$P($G(^LKH(LKH,1)),"*",7),1:$$PELE(LKH))
TELA(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",8)
IHZM(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,2)),"*",8)="k"
FAX(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",15)
MODEM(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",19)
CNISA(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",9)
CMNT(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",10)
IR(LKH) Q:$G(LKH)="" ""  N IR S IR=$P($G(^LKH(LKH,1)),"*",13) S:IR="" IR=$G(^P1PRM("IR")) Q IR
MIKUD(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",14)
JOMH(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",17)
JOMHBZ(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,2)),"*",20)
JOMNS(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,2)),"*",21)
MIKZ(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",18)
MIKZ1(LKH) I $$MIKZ(LKH) Q $G(^MIKZ($$MIKZ(LKH)))
 Q ""
AZOR(LKH) Q:$G(LKH)="" ""  N IR,KTV,BAIT
 S IR=$$IR(LKH),KTV=$$KTV(LKH),BAIT=$$BAIT(LKH)
 Q $$AZOR^P1HZGT(LKH)
AH(LKH) Q:$G(LKH)="" ""
 I $L(LKH)>3,$$SUGL(LKH) Q $$HNH(LKH)
 I $L(LKH)>3,$G(^P1EZL(LKH)) Q $P($G(^LKH(^P1EZL(LKH),2)),"*",7)
 Q $P($G(^LKH(LKH,2)),"*",7)
MHKV(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,2)),"*",11)
 Q ""
TLUSH(LKH) Q:$G(LKH)="" ""
 I $P($G(^LKH(LKH,2)),"*",17) Q $P($G(^LKH(LKH,2)),"*",17)
 I $G(^P1EZL(LKH)) Q $P($G(^LKH(^P1EZL(LKH),2)),"*",17)
 Q ""
TRHMDL(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,2)),"*",16)
 Q ""
SUGL(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,2)),"*",5)
SUGL1(LKH) Q:$G(LKH)="" ""  I LKH>999 Q:'$$SUGL(LKH) ""  Q $G(^SUGL(+$$SUGL(LKH)))
 Q:'$$SUGL(LKH) ""
 Q $G(^SUGS(+$$SUGL(LKH)))
SUGS(LKH) Q +$$SUGL(LKH)
SUGOTH(LKH) I $G(LKH)="" Q 0
 I $L(LKH)>3 Q 0
 N SUGL1 S SUGL1=$$SUGL1(LKH)
 Q $$^P1OTH(SUGL1)
INTERES(LKH) Q:$G(LKH)="" ""
 Q $P($G(^LKH(LKH,3)),"*",2)
HAGAA(LKH) Q:$G(LKH)="" ""
 Q $P($G(^LKH(LKH,3)),"*",1)
LKHR(LKH) Q:$G(LKH)="" ""
 Q $G(^P1EZL(LKH))
LKHR1(LKH) Q:$G(LKH)="" ""
 N LKHR S LKHR=$$LKHR(LKH) I LKHR="" Q ""
 Q $$LKH(LKHR)
PSW(LKH) Q:$G(LKH)="" ""
 Q $P($G(^LKH(LKH,3)),"*",3)
 Q ""
 ;
PUT(LKH,RKV,PRZ) ;
 S RKV=$TR(RKV,"*\","X/")
PUT1 I PRZ="LKH" D  Q
 .N FILE,STRING
 .S FILE="^LKH",STRING=LKH D KF^%L1SCSV
 .S ^LKH(LKH)=RKV S FILE="^LKH",STRING=LKH D SF^%L1SCSV
 I PRZ="KTV" S $P(^LKH(LKH,1),"*",5)=RKV D SF("^LKH",LKH,RKV,1) Q
 I PRZ="TELB" S $P(^LKH(LKH,1),"*",7)=RKV D LKHT(RKV,LKH) Q
 I PRZ="TELA" S $P(^LKH(LKH,1),"*",8)=RKV D LKHT(RKV,LKH) Q
 I PRZ="KOMA" S $P(^LKH(LKH,1),"*",4)=RKV Q
 I PRZ="DIRA" S $P(^LKH(LKH,1),"*",6)=RKV Q
 I PRZ="BAIT" S $P(^LKH(LKH,1),"*",3)=RKV D SF("^LKH",LKH,$$INV^%L1FRM(RKV),1) Q
 I PRZ="CNISA" S $P(^LKH(LKH,1),"*",9)=RKV Q
 I PRZ="CMNT" S $P(^LKH(LKH,1),"*",10)=RKV Q
 I PRZ="IR" S $P(^LKH(LKH,1),"*",13)=RKV Q
 I PRZ="MIKUD" S $P(^LKH(LKH,1),"*",14)=RKV Q
 I PRZ="FAX" S $P(^LKH(LKH,1),"*",15)=RKV D LKHT(RKV,LKH) Q
 I PRZ="DATPTH" S $P(^LKH(LKH,2),"*",13)=RKV Q
 I PRZ="TRHMDL" S $P(^LKH(LKH,2),"*",16)=RKV Q
 I PRZ="ISCR" S $P(^LKH(LKH,2),"*",2)=RKV Q
 I PRZ="GDCR" S $P(^LKH(LKH,2),"*",3)=RKV Q
 I PRZ="PELE" S $P(^LKH(LKH,2),"*",19)=RKV D LKHT(RKV,LKH) Q
 I PRZ="JOMH" S $P(^LKH(LKH,1),"*",17)=RKV Q
 I PRZ="JOMHBZ" S $P(^LKH(LKH,2),"*",20)=RKV Q
 I PRZ="JOMNS" S $P(^LKH(LKH,2),"*",21)=RKV Q
 I PRZ="PSW" S $P(^LKH(LKH,3),"*",3)=RKV Q
 I PRZ="EMAIL" S $P(^LKH(LKH,2),"*",22)=$$FUNC^%UCASE(RKV) Q
 Q
PUT2(LKH,PRZ) ;
 I PRZ["=" N PRZ1,PRZ2,I S PRZ1=PRZ F I=1:1:$L(PRZ1,"<>") D
 .S PRZ2=$P(PRZ1,"<>",I),PRZ=$P(PRZ2,"="),RKV=$P(PRZ2,"=",2) I PRZ'?.P D PUT1
 Q
SF(FILE,STRING,SSS,NRFR) ;--- INPUT: FILE,STRING,RZD
 ;---- OUTPUT:  S FILEi
 N IN,IN1,I,JJ
 Q:STRING=""
 Q:'$D(@(FILE_"(STRING)"))  I SSS'="" D
 .D KF(FILE,STRING,SSS,NRFR)
 .F I=1:1:$L(SSS," ") S IN=$P(SSS," ",I) I IN'="" D
 ..S IN1="" F JJ=1:1:$L(IN) S IN1=$E(IN,JJ)_IN1
 ..S @(FILE_"i"_NRFR_"(IN1,STRING)")=""
 Q
KF(FILE,STRING,RFRS,NRFR) ;
 ;--- INPUT: FILE,STRING,RZD
 ;---- OUTPUT:  K FILEi
 N IN,IN1,I,JJ Q:STRING=""
 F I=1:1:$L(RFRS," ") S IN=$P(RFRS," ",I) I IN'="" D
 .S IN1="" F JJ=1:1:$L(IN) S IN1=$E(IN,JJ)_IN1
 .Q:IN1=""  K @(FILE_"i"_NRFR_"(IN1,STRING)")
 ;K STRINGOLD
 Q
LKHT(TEL,LKH) ;
 Q:$G(TEL)=""
 S ^KLLKTH(TEL,LKH)=""
 Q
 
 
 
 
 

P1MSDFAX
P1MSDFAX(HZM) ;                    [ 05.06.07 19:08 ] [ 01.06.07 14:40 ] [ 15.05.07 11:09 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,HZM,MSD,P1HZIMP) D ^%L1C
 N MSD1 S MSD1=MSD N MSD S MSD=MSD1
 I $G(P1HZIMP)="WEB" G BG
 I $G(^P1PRM("MMZZ")),'$G(MSD) Q
 I $G(^P1PRM("MMZZ")),'$D(^P1MSD(MSD,1)) Q
 I '$G(^P1PRM("FAX")),'$G(^P1PRM("MM")),'$G(^P1PRM("MMZZ")) Q
 I $G(^P1PRM("FAX")),'$G(^P1PRM("MM")),'$G(^P1PRM("MMZZ")),'$$^P1HZMH(HZM) Q
BG K ^VRM($J) Q:$L($P($G(^P1HZ(HZM)),"\"))<4
 Q:$P($G(^P1HZ(HZM)),"\",11)<0
 D GA^%L1SCREF("P1HZ","^P1HZ(HZM)")
 I $G(P1HZIMP)="WEB" S MSD=$G(^P1PRM("WEB","MSD")) G BG1
 I $G(^P1PRM("FAX")),'$G(^P1PRM("MM")),'$G(^P1PRM("MMZZ")),'$D(P1HZIMP) S MSD=$$NMB^P3HZMST(HZM)
 I $G(^P1PRM("FAX")),'$G(^P1PRM("MM")),'$G(^P1PRM("MMZZ")),'$D(P1HZIMP) D  Q:'YES
 .K %Q S %Q("Z")=" qwt xcyl" D N^%S2ASK Q:'YES
 .D  ;;I '$$FAX^P1L(MSD) D
 ..S %GETIN=$$FAX^P1L(MSD)
 ..S %GET=":qwt 'qn#11" D N^%L1GET I %S=""!(%TO="ESC") S YES=0 Q
 ..D PUT^P1L(MSD,%S,"FAX")
 I $G(^P1PRM("MMZZ")) S MSD=MSD1
BG1 I $G(^P1PRM("MMZZ")) M ^VRM($J,MSD)=^P1HZ(HZM)
 I '$G(^P1PRM("MMZZ")) S J=0 F I=1:1 Q:'$D(^P1HZ(HZM,I))  D
 .I '$G(^P1PRM("FAX")) I $P(^P1HZ(HZM,I),"\")?1":"1N.N,$G(^P1PRM("MM")) S MSD=$P($P(^(I),":",2),"\") Q
 .I '$G(^P1PRM("FAX")) Q:'MSD
 .I $G(^P1PRM("FAX")),$G(MSD)="" S MSD=$$NMB^P3HZMST(HZM)
 .S J=J+1
 .S MAC1="^P1HZ(HZM,I)",MAC2="^VRM($J,MSD,J)" D ^%S1GC1
 .S ^VRM($J,MSD)=^P1HZ(HZM)
 ;
 S N="" F  S N=$O(^TXTFAX(N)) Q:N=""  I $P($G(^(N)),"\",6)=HZM K ^(N)
 K ^S111($J)
 S SM=74,PG=0
 S MSD="" F  S MSD=$O(^VRM($J,MSD)) Q:MSD=""  D
 .S SHET=0 Q:'$$FAX(MSD)
BEG .S A=^VRM($J,MSD),SHFX=$O(^S111($J,99999),-1)+1
 .S %SCRN="P1HZ",(GLBV,GLBV1)="^VRM($J,"""_MSD_""")"
 .S ^S111($J,SHFX)=$J(NAME_" :  gewl",SM)
 .S SHFX=SHFX+1
 .S ^S111($J,SHFX)=$J($P($G(^P1HZ(HZM,"HR2")),"\\",4)_","_KTV_" :  aegx",SM)
 .S SHFX=SHFX+1
 .S ^S111($J,SHFX)=$J(CNISA_" : dqipk    "_KOMA_" : dnew    "_DIRA_" : dxic    "_BAIT_" :   'qn",SM)
 .S SHFX=SHFX+1
 .S ^S111($J,SHFX)=$J(PELE_" : ciip   "_NMB_" :    lh",SM)
 .S SHFX=SHFX+1
 .S ^S111($J,SHFX)=""
 .S SHFX=SHFX+1
 .S ^S111($J,SHFX)=$J(HZM_" : dpnfd 'qn",SM)
 .S SHFX=SHFX+1
 .S ^S111($J,SHFX)=$J(SHAA_" : dry  "_TRH_" : jix`zl",SM)
 .S SHFX=SHFX+1
 .S ^S111($J,SHFX)=""
 .I $L($G(CMNT)) S ^S111($J,$O(^S111($J,9999),-1)+1)=$J(CMNT_" : dxrd ",SM)
 .S ^S111($J,$O(^S111($J,9999),-1)+1)=""
 .S P1MSDFAX="",SMSD=0
 .D ^P1IN
 .S LINEPC="S TXT="""" D S1"
 .S RKZ=0 I '$D(GLBV("NOZRKZ")),'$D(P1HZIMP) X %chista K %Q S %Q("Z")="zfkexn dxeva dpnfd bivdl",%Q("X")=25,%Q("Y")=10,%Q("U")="l" D ^%S2ASK I YES S RKZ=1
 .I $D(GLBV("NOZRKZ")) S RKZ=+GLBV("NOZRKZ")
 .I RKZ D HSBRKZ^P1HZTH(GLBV1) S GLBV1="^VRM1($J)"
 .D 21^P1HZHZ
 .S NUM=$$^%L1DC(TRH,3)_$TR($J($P(SHAA,":")*3600+($P(SHAA,":",2)*60),5)," ",0)
 .F I=1:1 Q:'$D(^TXTFAX(NUM_I))
 .S NUM=NUM_I
 .F I=1:1 Q:'$D(^S111($J,I))  S ^S111($J,I)=$$CLST^%L1FRM(^S111($J,I),"","")
 .D FORMAT
 .S SHET=SHET+1 I SHET'>$P($G(^P1MSD(MSD,1)),"\",6) D  G BEG
 ..N I,SHFXL S SHFXL=$O(^S111($J,9999),-1)+1
 ..F I=SHFXL-.1#50+.1:1:50 S ^S111($J,$O(^S111($J,9999),-1)+1)=""
 ..S ^S111($J,$O(^S111($J,9999),-1)+1)=$TR($J("",78)," ","=")
 ..S ^S111($J,$O(^S111($J,9999),-1)+1)="  !!! wzrd         !!! wzrd        !!! wzrd         !!! wzrd        !!! wzrd"
 ..S ^S111($J,$O(^S111($J,9999),-1)+1)=""
 .S MAC1="^S111("_$J_")",MAC2="^TXTFAX("_NUM_")" D ^%S1GC1
 .S ^TXTFAX(NUM)=$$FAX(MSD)_"\"_$$TEL(MSD)_"\"_$$NAME(MSD)_"\"_NMB_"\"_NAME_"\"_HZM_"\"_SMSD_"\"_TSHL_"\"_DMSH_"\"_$$MSD1^P1HIPHZM(HZM,"^P1HZ(HZM)")
 .K ^S111($J)
 .D SHIDUR(NUM,MSD)
 ;
 K ^VRM($J)
 Q
TEL(MSD) ;
 I $$MM Q $P($G(^P1MSD(MSD,1)),"\")
 Q $$TELA^P1L(MSD)
FAX(MSD) ;
 N FAX
 I $G(P1HZIMP)="WEB" S FAX=$G(^P1PRM("WEB","FAX")) Q FAX
 I $$MM Q $P($G(^P1MSD(MSD,1)),"\",2)
 Q $$FAX^P1L(MSD)
NAME(MSD) ;
 I $$MM Q $G(^P1MSD(MSD))
 Q $G(^LKH(MSD))
FORMAT ;
 Q
 N I,J,GR
 K ^S222($J) S I=0,J=0,GR=45
CY F  S I=I+1,J=J+1 Q:'$D(^S111($J,I))  Q:'(J#GR)  S ^S222($J,J)=^S111($J,I)
 I '(J#GR),$D(^S111($J,I)) D  G CY
 .S J=J+1,^S222($J,J)="   jynd" F J1=1:1:5 D
 ..S J=J+1,^S222($J,J)=" "
 .S J=J+1,^S222($J,J)="   jynd"
 .S GR=55
 K ^S111($J) M ^S111($J)=^S222($J) K ^S222($J)
 Q
MM(STAM) ;
 I $G(^P1PRM("MM"))!$G(^P1PRM("MMZZ")) Q 1
 Q 0
SHIDUR(NUM,MSD) ;
 S HZM=$P($G(^TXTFAX(NUM)),"\",6) Q:HZM=""
 I '$G(MSD),$G(^P1PRM("FAX")),'$G(^P1PRM("MM")),'$G(^P1PRM("MMZZ")) S MSD=$$NMB^P3HZMST(HZM)
 N I I '$D(%L3MYDVN) D ^%L1C
 I '$D(TS0) D ^%L1TS
 I $G(^P1PRM("FAX"))!($G(P1HZIMP)="WEB") D
 .N FAXFL S FAXFL=HZM_"_"_MSD_"_"_NUM_"_"_%L3MYDVN_".TXT"
 .O FAXFL:(REWIND:NEWVERSION) U FAXFL
 .F I=1:1 Q:'$D(^TXTFAX(NUM,I))  W ?10,$TR(^(I),TS0,TSS),!
 .C FAXFL
 .ZSY "prepfax.sh "_$$FAX(MSD)_" "_FAXFL
 .M ^TXTFAXA(NUM)=^TXTFAX(NUM) K ^TXTFAX(NUM)
 Q
 
 
 
 
 

W1DP
W1DP ;         [ 15.04.07 15:56 ] [ 09.04.07 14:16 ] [ 06.04.07 10:23 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,JB,%ARG)
0 K (%L2MN,JB,%ARG) D ^P1IN
 S J=0 K MM F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4),MM2(J)=$P(T,";",5)
 S MM(0)=" mihixt zexikn zegec "
 K ^W1PCPRM(JB)
 D WMN^%L1WEBMN(.MM,.MM1)
 Q
1 ; mihixt g""ec
 D ^P1DP1
 Q
2 ; mixvln itl mihixt g"ec
 D ^P1DMZPR
 Q
3 ; zery itl mihixt g"ec
 D ^P1DPARS
 Q
4 ; zepnfd mihixt g"ec
 D ^P1PRHZ("PRHZ") Q
5 ; zeveaw itl mihixt g"ec
 D ^P1DPARK
 Q
6 D ^P1DPSHL Q
7 K %Q S %Q("Z")="mixign itl mihixt zexikn hxtl"
 S %Q("X")=25,%Q("Y")=8 D ^%S2ASK
 I 'YES D ^L2MHIRA("MHRA") Q
 D ^P1DPMH Q
8 D ^P1DPBIT Q
9 D ^P1DPBITS Q
10 D ^P1DMZPRS Q
11 D ^P1DPNO Q
12 D ^P1DPSHLM Q
13 D ^P1PRPP Q
15 D ^P1PRER Q
16 D ^P1PRERA Q
18 D ^P1PRHZ("PROT") Q
19 D ^L2MHIRA("MHAL") Q
20 D ^P1DPMN Q
MENU ;
 ;1; d ` i v i;
 ;1; illk mihixt g"ec;1;
 ;MISHL; migily itl g"ec;2^P1DP1;
 ;MISHL; milawn itl g"ec;^P1DPMKB;
 ;MISHL; zaezk itl g"ec;3^P1DP1;
 ;1; gewl itl g"ec;4^P1DP1;
 ;1; zegewl zveaw itl g"ec;5^P1DP1;
 ;1; zery itl mihixt g"ec;W1DPARS.JSP;
 ;1; mixvln itl mihixt g"ec;2;
 ;1; zerye mixvln itl mihixt g"ec;10;
 ;1; zepnfd itl mihixt g"ec;4;
 ;1; zepnfd itl OTH ihixt g"ec;18;
 ;0; zeveaw itl mihixt g"ec;5;
 ;1; zeveawe zewlgn itl mihixt g"ec;7;
 ;1; mihixt zxiknn geex g"ec;19;3;
 ;1; ogley beq itl mihixt g"ec;6;
 ;1; mixvlne ogley ibeq itl mihixt g"ec;12;
 ;1; zeny itl mihixt g"ec;20;
 ;1; exknp `ly mihixt g"ec;11;
 ;1; mpiga exknpy mihixt g"ec;15;
 ;1; zeiwqr zegex` zelr g"ec;16;
 ;'$G(^P1PRM("BITA"))&'$G(^P1PRM("NOSIBA")); gahndn d`ivi itl mihixt ilehia g"ec;8;
 ;'$G(^P1PRM("BITA"))&'$G(^P1PRM("NOSIBA")); milehia zeaiq itl mihixt ilehia g"ec;9;
 ;1; zxg` dpkezl mipezp zxard;13;
 Q  ;
 
 
 
 
 
 
 

W1DPARS
W1DPARS ; DOSCH PRITIM LEFI SHAOT   [ 20.04.07 19:25 ] [ 17.04.07 12:38 ] [ 15.04.07 18:42 ]
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$D(JB)
 K ^W1PCPRM(JB)
 S ^W1PCPRM(JB,"BEGIN")=1
 S %REPN="PARS"
 M ^W1PCPRM(JB,"REPN")=%REPN
 D ^%W1PC(%REPN)
 Q
DAT ;;I DAT<57000 S OK=0 Q
 I $$^%L1DC(DAT,4)<METRH S OK=0 Q
 I $$^%L1DC(DAT,4)>ADTRH S OK=0 Q
 S TRH=$$^%L1DC(DAT,1)
 Q
PAR ;
 S DEP1="" S DEP=$$DEP^P1P(PAR) ;;,DEP1=$$DEP1^P1P(PAR)
 I DEP<MEDEP!(DEP>ADDEP) S OK=0 Q
 S SUGP=$$SUG^P1P(PAR)
 I SUGP<MESUGP!(SUGP>ADSUGP) S OK=0
 Q
SHAA S SHAA1=+$TR(SHAA," ","") I SHAA1<$G(^P1PRM("SHAAZ"),6) S SHAA1=SHAA1+24
 I SHAA1<MESHAA1!(SHAA1'<ADSHAA1) S OK=0 Q
 S x1=$P(@GLOB,"*",1)
 S x2=$P(@GLOB,"*",2)
 S x3=$P(@GLOB,"*",4)
 S x4=x2-x3
 S SHAA1=$J(+SHAA1,2)_"-"_$J(SHAA1+1,2)
 Q
 
 
 
 
 
 
 
 
 
 
 
 

W1DPMH
W1DPMH ;                           [ 06.04.07 10:22 ] [ 19.02.06 16:22 ] [ 02/19/06  2:29 PM ]
 D ^P1IN
BG X %chista
 S HNHALL=0 K %Q
 S %Q("Z")="zexy ince mitih ,oeaygl zegpd mb hixtl zegpda lelkl"
 S %Q("X")=10,%Q("Y")=3
 D ^%S2ASK I YES S HNHALL=1
 S %YY=5 D ^%L1RNG Q:'$D(%L1D1)
 K ^TEMPMH($P)
 F DT=%L1D1:1:%L1D2 S HZM="" F  S HZM=$O(^P1H(DT,HZM)) Q:HZM=""  D
 .S DAT=$$^%L1DC(DT,2) D TEMPMH
 S %REPN="DPMH"
 S %REPN("SSOAD")=0
 S %REPN("HNHALL")=HNHALL
 D ^%L1PC
END K ^TEMPMH($P) Q
 ;
DAT S DATT=$$^%L1DC(DAT,1)
 I $$^%L1DC(DAT,4)<MEDATT S OK=0 Q
 I $$^%L1DC(DAT,4)>ADDATT S OK=0 Q
 I 'MEMH1 S MEMH1=-999
 Q
PAR ;
 D PAR1
 I PAR<MEPARIT S OK=0 Q
 I ADPARIT,PAR>ADPARIT S OK=0 Q
 S SUGP=$$SUG^P1P(PAR) I SUGP<MESUGP!(SUGP>ADSUGP) S OK=0 Q
 S MHL=$G(^PARSUG(SUGP,1))
 I MHL<MEMHL!(MHL>ADMHL) S OK=0 Q
 Q
MH N GL S GL=$G(@GLOB)
 N HZ S HZ="" F  S HZ=$O(@GLOB@(HZ)) Q:HZ=""  I '$D(^TREPK($P,"HZ",HZ)) D
 .S SOAD=$P($G(^P1HZ(HZ)),"\",24)
 .S NMB=$P($G(^P1HZ(HZ)),"\")
 .S HNH=$P($G(^P1HZ(HZ)),"\",8),TSHL=$P($G(^P1HZ(HZ)),"\",11)
 .I '$G(SOAD),$L(NMB)<4,$$^P1DLPK(NMB),$G(^P1PRM("MSPSD"))=1,'$$^P1PPG S SOAD=1
 .I TSHL+HNH!$$^P1PPG,$L(NMB)<4!($$^P1PPG=3) S SSOAD=SSOAD+SOAD
 .S ^TREPK($P,"HZ",HZ)=""
 S x1=$P(GL,"*",1),x2=$J($P(GL,"*",4),2,2),x3=$P(GL,"*",2)-x2
 S x4=$J(x3*100/(100+^P1PRM("MAM")),2,2)
 I MH<MEMH1!(MH>ADMH1) S OK=0 Q
 S MH1=$TR($J(MH,2,2),".","_")
 S OK=1
 Q
PAR1 S PAR=PARIT I $E(PARIT,1,2)="A-" S PAR=$P(PARIT,"-",3) G PAR10
 I PARIT?1N.N1"-"1N.N S PAR=$P(PARIT,"-"),PARIT1=$$SHEM^P1P(PAR)_" "_$G(^P1SBR($P(PARIT,"-",2))) Q
PAR10 S PARIT1=$$SHEM^P1P(PAR)
 Q
 ;
TEMPMH N N1,PAR,RF,SSUM,SHNH,PLU1,HNHD S SSUM=0,SHNH=0
 S PLU1=""
 N TIP S TIP=$$TIP^P3HZMST(HZM)
 I $G(^P1PRM("TIPNO"))!$G(^P1PRM("TIPNT")) S TIP=0
 S HNHD=$$HNH^P3HZMST(HZM)-$$DMSH^P3HZMST(HZM)-TIP
 F N1=1:1 Q:'$D(^P1HZ(HZM,N1))  S PAR=$P(^P1HZ(HZM,N1),"\") S RF=^(N1) I $L(PAR) S SUMHN=$$SUMHN(HZM,N1) D PLU2 S SUMHN=0 D
 .N N S N="" F  S N=$O(^P1HZ(HZM,N1,N)) Q:N=""  S RF=^(N),PAR=N D:$D(^P1HZ(HZM,N1,N))<10 PLU3 D
 ..S N3="" F  S N3=$O(^P1HZ(HZM,N1,N,N3)) Q:N3=""  D SUM3($G(^(N3)))
 Q
PLU2 ;
 N COL,PRC,SUM,ST,SUG,N
 S SUG=$P(RF,"\",2),COL=$P(RF,"\",5),PRC=$P(RF,"\",4),SUM=$J(PRC*COL,2,2)
 S MIN=$S($TR(SUG," ","")[">":1,1:0)
 S COLP=COL D PLT
 Q
PLU3 ;
 N ST0,COL,PRC,SUM,PARO,SUMHN S ST0=$P(RF,"\",2,25)
 I $E(PAR,1,2)="A-" S COL=+ST0,SUM=0,PRC=0,PARO=PAR,PAR=$P(PAR,"-",3),MIN=$P(ST0,"\",2)[">" D PLT S PAR=PARO Q
 S PRC=$P(ST0,"\")
 I ST0["\+\" S COL=($L(ST0,"+\")-1)*COLP S SUM=$P(ST0,"\",6)*COLP
 I ST0'["\+\" S COL=$P(ST0,"\",2) S:'COL COL=COLP S SUM=PRC*COL
 D PLT
 Q
PLT ;
 N ST Q:PAR["%"  Q:PAR=""
 ;
 S ST=$G(^TEMPMH($P,DAT,MRK,PAR,$J(PRC,2,2))) D SUMST
 S SSUM=$G(SSUM)+SUM,SHNH=$G(SHNH)+$G(SUMHN)
 S ^TEMPMH($P,DAT,MRK,PAR,$J(PRC,2,2))=ST
 S ^TEMPMH($P,DAT,MRK,PAR,$J(PRC,2,2),HZM)=""
 Q
 ;
SUMST ;
 S $P(ST,"*",1)=$P(ST,"*",1)+COL
 S $P(ST,"*",2)=$P(ST,"*",2)+SUM
 S $P(ST,"*",3)=PRC
 S $P(ST,"*",4)=$P(ST,"*",4)+$G(SUMHN)
 Q
SUMHN(HZM,NN) ;
 N SUMHN,A,SUM,PAR S SUMHN=0
 S PAR=$P($G(^P1HZ(HZM,NN)),"\",1)
 S SUM=$P($G(^P1HZ(HZM,NN)),"\",7)
 K ^THZ1(%L3MYDVN)
 N I F I=1:1 Q:'$D(^P1HZ(HZM,I))  M ^THZ1(%L3MYDVN,I)=^P1HZ(HZM,I)
 N T,T1,T2,T3,T4 D ^P1HNHC11
 F NN=NN+1:1 Q:'$D(^P1HZ(HZM,NN))  S A=^(NN) Q:$P(A,"\")'["%"  D
 .S SUMHN=$G(SUMHN)-$P(A,"\",7)
 I $G(HNHALL),T,$G(HNHD),PAR?1N.N S SUMHN=SUMHN+(HNHD*(SUM-SUMHN)/T)
 Q SUMHN
SUM3(ST) ;
 N PAR,SUMHN S SUMHN=0
 I $P(ST,"\")'="" S PAR=$P(ST,"\") S (COL,COL0)=$P(ST,"\",3),PRC=0,SUM=0 D PLT Q
 S PAR=$P(ST,"\",4)
 S COL=$G(COL0),PRC=0,SUM=0 D PLT
 Q
 
 

W1TOT
W1TOT ;                                                    [ 20.04.07 12:24 ] [ 15.04.07 15:56 ] [ 09.04.07 14:15 ]
 N (%ARG,%REM,JB) N $ZT
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
0 K (%L2MN,JB) D ^P1IN
 S J=0 K MM F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" zegece zezli`y "
 K ^W1PCPRM(JB)
 D WMN^%L1WEBMN(.MM,.MM1)
 Q
1 ;
 K (P1TOTI,JB,%ARG) D ^%L1C,^P1IN
 S %SCRN=$S($G(^PL("MATB")):"P1TOTMT",$G(^P1PRM("TOTNA")):"P1TOTNA",1:"P1TOT")
 S %SCVA=1 D A^%L1SC K %SCVA
P1 D CA^%L1SC S TIPPS=$$TIPPS("") D P1^%L1SCSAY("TIPPS")
 S DAT1=$TR($$^%L1DC(P1DZ,1),"/","")
 S %FNAME="DAT1",FRST=1,%FNAME("END")="DAT2" D GETF^%L1SC Q:%BS
 S DAT01=$$^%L1DC(DAT1,3),DAT02=$$^%L1DC(DAT2,3)
 D 100
 U 0 W *7,! S %S="l",%SAY="" X %XMSGN W *13 ;;S %GETIN="l" S %GET=" ? mcew aeyig ze`vez bivdl " D N^%L1GET K %GETIN G:$G(%TO)="END" P1
 K SUMMTB
 S (SUMMSD,SUMMSL,SUMDLP,SUMAMSD,SUMAMSL,SUMADLP,SSOAD,SMSH,TIP1,HAVT,CASHD)=0
 I %S="l" F DATT=DAT01:1:DAT02 W "." S DAT=$$^%L1DC(DATT,2) D ^P1SUM
 F DATT=DAT01:1:DAT02 S DAT=$$^%L1DC(DATT,2) D 101
 S CASHD=$$^P1SUMV(DAT01,DAT02)
 D 102
 D A^%L1SC
ZP S %GETIN="",%GET="<ESC> z`vl ,4- xeciyl oikdl ,3- xenyl ,2- zegec zqtcnl ,1- dtew zqtcnl qitcdl" D N^%L1GET G:%TO="END" 1
 I %S=1 S P1TOT=$S(DAT02'=DAT01:$$^%L1DC(DAT02,1)_" - "_$$^%L1DC(DAT01,1),1:$$^%L1DC(DAT02,1)) D ^P1PCTOT K P1TOT G 1
 I %S'=2,%S'=3,%S'=4,%S'=97 W *7 G ZP
 K %L1SCPC
 S %L1SCPC(92)=MSDAMSL
 S %L1SCPC(52)=$G(SUMB)
 I %S=3!(%S=4) D
 .N OTB S OTB=%S
 .F  S %GETHB="" S %GET=": dxrd #30" D N^%L1GET S HEARA=%S Q:$L(HEARA)
 .K %GETHB
 .N SUGM S @("SUGM="_%L1SUG)
 .I OTB=4 K %L1SCPC("SND") D  Q:'$G(%L1SCPC("SND"))
ZM ..S %GET=": fkxnl xeciyl oikdl ++13,60,HH,,R#++4,E,I++++++^MRKZ\\\\VP" D ^%L1GET Q:%S=""!(%TO="END")
 ..S %L1SCPC("SND")=%S I %L1SCPC("SND")=$$^%L1MRK S %SAY=" ! jnvrl xcyl mrh oi` " X %XMSGV(1) G ZM
 ..S %L1SCPC("SND","ARX")=$G(^SCR(%SCRN,"NAME"))_"\"_SUGM_"\"_HEARA
 .I OTB=3 K %L1("ARX") S %L1SCPC("ARX")=$G(^SCR(%SCRN,"NAME"))_"\"_SUGM_"\"_HEARA
 .S %L1SCPC("USTR")=54,USTR=3
 I %S=97 D
 .S %L1SCPC("EXCEL")="itqk g""ec"
 .;S %L1SCPC("EXCEL","NOSP1")=""
 .S %L1SCPC("EXCEL","FRM")=""
 .S %L1SCPC("EXCEL","DLM")="|"
 .S %L1SCPC("EXCEL","FF",1)="T,10"
 .S %L1SCPC("EXCEL","FF",2)="T,14"
 .S %L1SCPC("EXCEL","FF",3)="T,10"
 .S %L1SCPC("EXCEL","FF",4)="T,10"
 D ^%L1SCPC S %GET="<DONE>" D N^%L1GET G ZP
 ;
DAT2 ;
 S:DAT2?.P DAT2=DAT1 I $$^%L1DC(DAT2,3)<$$^%L1DC(DAT1,3) S %SC("ER")=1 Q
 Q
100 K M S M("MZM")="F",M("CHK")="G",M("VIZ")="V2",M("ISR")="V1",M("DNR")="V3",M("AEX")="V4",M("JCB")="V5",M("ALPHA")="V6"
 S M("CHKO")="GO",M("CHKM")="GM"
 S M("ASR")="H",M("HTK")="D",M("TL")="Z",M("HTL")="ZD"
 S M("HMZM")="FD",M("HCHK")="GD",M("HVIZ")="V2D",M("HISR")="V1D"
 S M("HDNR")="V3D"
 S M("HAEX")="V4D"
 S M("HJCB")="V5D"
 S M("HALPHA")="V6D"
 S M("HCHKM")="GDM",M("HCHKO")="GDO"
 S M("HNHS")="MIN",M("DMSHS")="DMSH"
 S M("HNHT")="MINT"
 S M("HNHCIB")="CIBHN"
 S M("HNHS2")="MIN2"
 S M("MIN3")="MIN3"
 S M("BIT")="BIT"
 S M("TIP")="T"
 S N="" F  S N=$O(M(N)) Q:N=""  K @N S @N=0
 Q
 ;----------------------------------------------------------------
101 S GLBL=$S(MRK:"^TOT(DAT,MRK)",1:"^TOT(DAT)")
1011 F EMT="MZM","CHK","CHKM","CHKO","VIZ","ISR","DNR","AEX","JCB","ALPHA","ASR","TL","DMSHS","HNHS","HNHS2","HNHT","HNHCIB","MIN3","BIT","TIP" D
 .S @EMT=$J($G(@EMT)+$G(@GLBL@(M(EMT),1)),2,2)
 .S @EMT@("S")=$J($G(@EMT@("S"))+$G(@GLBL@(M(EMT)_"S",1)),2,2)
 .S @EMT@("L")=$J($G(@EMT@("L"))+$G(@GLBL@(M(EMT)_"L",1)),2,2)
 F EMT="CHK","CHKM","CHKO","VIZ","ISR","DNR","AEX","JCB","ALPHA","ASR","TL" D
 .S @EMT@(1)=$J($G(@EMT@(1))+$G(@GLBL@(M(EMT)_"#",1)),2,2)
 .S @EMT@("S1")=$J($G(@EMT@("S1"))+$G(@GLBL@(M(EMT)_"S1",1)),2,2)
 .S @EMT@("L1")=$J($G(@EMT@("L1"))+$G(@GLBL@(M(EMT)_"L1",1)),2,2)
 F EMT="HMZM","HCHK","HVIZ","HISR","HDNR","HAEX","HJCB","HALPHA","HCHKM","HCHKO","HTL" S @EMT=$J($G(@EMT)+$G(@GLBL@(M(EMT),1)),2,2)
 F EMT="HCHK","HVIZ","HISR","HDNR","HAEX","HJCB","HALPHA","HCHKM","HCHKO","HTL" S @EMT@(1)=$J($G(@EMT@(1))+$G(@GLBL@(M(EMT)_"#",1)),2,2)
 N SHUMDAY S SHUMDAY=0
 F EMT="MZM","CHK","VIZ","ISR","DNR","AEX","ALPHA" D
 .S SHUMDAY=SHUMDAY+$G(@GLBL@(M(EMT),1))
 S SHUMDAY=SHUMDAY-$S('$$^P1TIPMIN:0,1:$G(@GLBL@("T",1)))
 S MAMD=$$MAMD^P1L($$^%L1DC(DAT,4))
 S MAMS=$G(MAMS)+(SHUMDAY*MAMD/(100+MAMD))
 ;
 I $G(^PL("MATB")) S CHKO=$G(CHKO)+$G(CHKM) S CHKM=0
 I $G(^PL("MATB")) S HCHKO=$G(HCHKO)+$G(HCHKM) S HCHKM=0
 ;;S TIPPS=$G(^P1PRM("TIPPS"),"mitih")
 Q
102 ;---------------------------------------------------------------
 S SCA=$J(VIZ+ISR+DNR+AEX+JCB+ALPHA,2,2)
 S SCA(1)=$J(VIZ(1)+ISR(1)+DNR(1)+AEX(1)+JCB(1)+ALPHA(1),2,2)
 ;;I $G(^P1PRM("TIPNO")) S MZM=MZM-TIP
 I '$G(^P1PRM("TOTNA")) S SHUM=$J(MZM+CHKM+CHKO+SCA+ASR-$S('$G(^P1PRM("TIPNT")):0,1:TIP),2,2)
 E  S SHUM=$J(MZM+CHKM+CHKO+SCA-$S('$G(^P1PRM("TIPNT"))!$G(^P1PRM("TIPNO")):0,1:TIP),2,2)
 S HSCA=$J(HVIZ+HISR+HDNR+HAEX+HJCB+HALPHA,2,2)
 S HSCA(1)=$J(HVIZ(1)+HISR(1)+HDNR(1)+HAEX(1)+HJCB(1)+HALPHA(1),2,2)
 S HSHUM=$J(HMZM+HCHKM+HCHKO+HSCA,2,2)
 ;;S MAMS=$J(SHUM*RMAM/(100+RMAM),2,2)
 S VIZS=$J(VIZ+HVIZ,2,2)
 S ISRS=$J(ISR+HISR,2,2)
 S MZMS=$J(MZM+HMZM,2,2)
 S TLS=$J(TL+HTL,2,2)
 S TIPS=$J(TIP,2,2)
 S CAS=$J(SCA+HSCA,2,2)
 S DNRS=$J(DNR+HDNR,2,2)
 S AEXS=$J(AEX+HAEX,2,2)
 S JCBS=$J(JCB+HJCB,2,2)
 S ALPHAS=$J(ALPHA+HALPHA,2,2)
 S CHKS=$J(CHKO+HCHKO,2,2)
 S CHKMS=$J(CHKM+HCHKM,2,2)
 ;;S SHUMS=$J(SHUM+HSHUM-ASR,2,2)
 S SHUMS=$J(SHUM+HSHUM,2,2)
 I '$G(^P1PRM("TOTNA")) S SHUMS=$J(SHUMS-ASR,2,2)
 S ASRS=$J(ASR,2,2)
 I '$D(P1PCTOT) S HNHS=$J(HNHS+HNHS2-$G(HNHT)-$G(HNHCIB),2,2)
 S SMHIRA=$J(SHUM+TL,2,2)
 S SUMP=$J(SHUM+TL+$G(HNHS)+$G(HNHCIB)+$G(HNHT)+$G(MIN3)-$G(DMSHS)-$S('$G(^P1PRM("TIPNT")):TIP,1:0),2,2)
 I $G(^P1PRM("TOTNA")) S SUMP=$J(SUMP+ASR,2,2),SMHIRA=$J(SMHIRA+ASR,2,2)
 S SUMB=$J(SUMP+$G(BIT),2,2) ;;I $G(^P1PRM("TIPNT")) S SUMB=SUMB+TIP
 I $G(^P1PRM("BRTDM")) S SUMB=SUMB+$G(DMSHS)+$G(TIP)
 I $G(^P1PRM("TIPNO")) S (TIP,TIPS,TIP1,TIPPS1)=""
 I $G(^P1PRM("TIPNT")) S TIP1="",TIPPS1=""
 I '$G(^P1PRM("TIPNT")) S TIPPS="",TIPPS1=$$TIPPS("") S:TIP TIP1=TIP S (TIP,TIPS)=0
 S MSDMSL="" I $G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")),MISHL D  S MSDMSL=$$SPR^%L1FRM(MSDMSL)
 .I SUMDLP S MSDMSL=MSDMSL_$J(SUMDLP,8,2)_" : wtlc ehp oeict "
 .S MSDMSL=MSDMSL_$J(SUMMSL,8,2)_" : migelyn ehp oeict "
 .S MSDMSL=MSDMSL_$J(SUMMSD,8,2)_" : dcrqn ehp oeict "
 S MSDAMSL="" I $G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")),MISHL D  S MSDAMSL=$$SPR^%L1FRM(MSDAMSL)
 .I SUMADLP S MSDAMSL=MSDAMSL_$J(SUMADLP,8,2)_" :    wtlc ly dtwd "
 .S MSDAMSL=MSDAMSL_$J(SUMAMSL,8,2)_" :   migelyn ly dtwd "
 .S MSDAMSL=MSDAMSL_$J(SUMAMSD,8,2)_" :   dcrqn ly dtwd "
 S SMSL="" I MISHL S SMSL=SMSH_"  migelyn 'qn"
 I $G(^PL("MATB")) D
 .N N,I,SHAAR
 .S N="",I=0 ;;S MTB01="g""y",MTB1=$J(MZMS-SUMMTB,7,2)_$J("",15)
 .S SMTB=MZMS
 .F  S N=$O(SUMMTB(N)) Q:N=""  D
 ..S I=I+1 S @("MTB0"_I)=$P($G(^P1SUGM(N)),"\",2)
 ..S SHAAR=1 I $G(SUMMTB(N)) S SHAAR=$P(SUMMTB(N),"!",2)/SUMMTB(N)
 ..S @("MTB"_I)=$J(SUMMTB(N)*SHAAR,8,2)_"="_$J(SHAAR,8,4)_"*"_$J(SUMMTB(N),6,1)
 .S I=I+1,@("MTB0"_I)="g""y",@("MTB"_I)=$J(MZMS-$G(SUMMTB),8,2)_$J("",16)
 Q
3 D ^P1S Q
4 D ^P1DP Q
5 D ^P1DL Q
6 D  Q
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C,^P1IN
 .;;D 1^P1DHB
 .D ^P1HBMK
7 D ^P1MLZ Q
8 X %chista S %GET=":jix`z++3,70,HH#"_"  "_$E($TR($$^%L1DC($H,1),"/.",""),3,6)_"++8,D,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S (DAT,DATJ)=%L1DAT,DAT1=%L1DAT1
P10 S (SUMA,SUMT,SUMS)=0
 K ^VRMS($J) S DATH=$$^%L1DC(DAT,4)
 I 'DATH S %SAY=" ! d`iby " X %XMSGV(1) G P1
 D P11^P1S
 S MEK="wzrd" S SGIRATJOM="" D DJ^P1S K SGIRATJOM
 Q
9 D INIT^P1KL,M1^P1KL Q
10 ;;S DAT1=$$^%L1DC(P1DZ,1),DAT01=$$^%L1DC(DAT1,2) S %SCRN="P1AVD",(%SCVA,%SCVG)=1 D A^%L1SC K %SCVA,%SCVG S %FNAME="",FRST=1
 ;;D GETF^%L1SC Q:%BS  S DAT01=$$^%L1DC(DAT1,2)
 ;;D ^P1AVD Q
 D ^LEVTYP Q
11 D ^P1DTM Q
12 D  Q
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C,^P1IN
 .D 1^P1DTZ
13 D ^P1DCB Q
14 D ^P1DMVC Q
15 S FIRSTTIME="" D ^P1DL K FIRSTTIME Q
16 D ^P1DMVC1 Q
17 N DATZ ;;X %chista S %GET=":jix`z++3,70,HH#  "_$E($TR($$^%L1DC($H,1),"/.",""),3,6)_"++8,D,I++++ <F8> - Z xtqn itl yetig "
 S DATZ=$$^%L1DC(P1DZ-1,1)
171 X %chista S %GET=": ( F8 - Z xtqn itl yetig ) jix`z++3,70,HH#"_$G(DATZ)_"++8,D,I"
 D ^%L1GET
 I %TO="F8" D  G 171
 .N %S
 .S %GET=": Z xtqn++5,70,HH#++5,E,I" D ^%L1GET Q:%S=""!(%TO="END")
 .N N S N="" F  S N=$O(^Z(N)) Q:N=""  I $D(^Z(N,%S)) S DATZ=$$^%L1DC(N,1) Q
 .I $G(DATZ)="" S %SAY=" ! wted `l "_%S_" xtqn mr Z " X %XMSGV(1)
 I ($G(%TO)="END")!(%S="") L  Q
 S (DAT,DATJ)=%L1DAT,DAT1=%L1DAT1,DH=$$^%L1DC(DAT1,3)
 S %GET=": 2 - zegec zqtcn "_$S($G(^PLUK(%L3MYDVN,"LP"))>2:", 1 - dtew zqtcn ",1:"")_", 0 - jqn ++5,70,HH#0++1,E,I++012" D ^%L1GET G:%S=""!($G(%TO)="END") 17
 I %S=1 D  G 17
 .N %S S %GETIN="3",%GET="4 - Y, 3 - Z ly itqk oeict wx, 2 - Z , 1 - lkd qitcdl" D N^%L1GET Q:%S=""!(%TO="END")
 .S %SAY=" ... dlerta zqtcn " X %XMSGN
 .N Z,PRZ,TXT,TXTOLD I %S>1 S Z=%S
 .D ^PLUINP,MDP^P1PC S SM1=4 Q:'$G(PRINT)  L ^[$$^%L1GLD]pc(PRINT):2 E  S %SAY=" ! xg` seqnn miqitcn " X %XMSGV(1) Q
 .S ZBG=""
 .S N="" F  S N=$O(^Z(DH,N)) Q:N=""  S N1="",TXT=%MDP("B")_" wzrd "_%MDP("N") D S1^P1PCMLZ F  S N1=$O(^Z(DH,N,N1)) Q:N1=""  D
 ..S TXT=^(N1)
 ..I $TR(TXT," ","")["-Z-" S PRZ="" K PRY
 ..I $TR(TXT," ","")["-X-" K PRZ,PRY
 ..I $TR(TXT," ","")["-Y-" K PRZ S PRY=""
 ..;;I $G(Z)=3,$D(PRZ),TXT["zexikn g""ec" S TXTOLD=TXT S TXT=$J("",11)_%MDP("B")_"- Z -"_%MDP("N") S PRZ=3 D S1^P1PCMLZ S TXT=TXTOLD
 ..I $G(Z)=3,$D(PRZ),TXT["zexikn g""ec" S PRZ=3 K ZBG
 ..I $G(Z)=3,$D(PRZ),TXT["ehexa k""dq" K PRZ D S1^P1PCMLZ Q
 ..I $G(Z)=2!($G(Z)=3),'$D(PRZ) Q
 ..I $G(Z)=3,$G(PRZ)'=3,'$D(ZBG) Q
 ..I $G(Z)=4,'$D(PRY) Q
 ..D S1^P1PCMLZ
 .I $D(^Z(DH))>9 D ^P1CUT(PRINT,%MDP("CUT")) L
 ;
 I %S=0!(%S=2) D  G 17 ;---- MASAH, MADP. REHAVA
 .N Z,PRZ,PC I %S=2 S PC="" D ^%L1TS
 .I $D(PC) S %GETIN="3",%GET="3 - Z ly itqk oeict wx, 2 - Z , 1 - lkd qitcdl" D N^%L1GET Q:%S=""!(%TO="END")  I %S>1 S Z=%S
 .N Z,PRZ I %S>1 S Z=%S
 .K ^S111($J) S N="",I=0 S SM=24 I $G(^P1PRM("ZDOCH")) S SM=0
 .F  S N=$O(^Z(DH,N)) Q:N=""  S I=I+1,^S111($J,I)=$J("",SM)_%CLI_" wzrd"_$C(27,91,48,109) S N1="" F  S N1=$O(^Z(DH,N,N1)) Q:N1=""  D
 ..S TXT=$G(^(N1))
 ..I '$D(PC) D
 ...S TXT=$$RPL^%L1FRM($$RPL^%L1FRM(TXT,$C(27)_"W1",%CLI),$C(27)_"W0",%CCL)
 ...S TXT=$$RPL^%L1FRM(TXT,$C(12),$C(10,10))
 ..I $TR(TXT," ","")["-Z-" S PRZ=""
 ..I $TR(TXT," ","")["-X-" K PRZ
 ..I $G(Z)=3,$D(PRZ),$TR(TXT,TSS,TS0)["zexikn g""ec" S PRZ=3
 ..I $G(Z)=3,$D(PRZ),$TR(TXT,TSS,TS0)["ehexa k""dq" K PRZ S I=I+1,^S111($J,I)=$J("",SM)_TXT Q
 ..I $D(Z),'$D(PRZ) Q
 ..I $G(Z)=3,$G(PRZ)'=3 Q
 ..S I=I+1,^S111($J,I)=$J("",SM)_TXT
 .I $D(PC) K %L1OUT S %L1OUT("PRINTER")=3 D ^%L1OUT Q
 .S %HBRY="",TXT1="<ESC> - z`vl " D ^%S2VIEW K ^S111($J)
 Q
S1 ;
 D S1^P1PCMLZ Q
19 D ^P1DHZHB Q
20 D ^P1DMZPR Q
21 D ^P1JOM Q
22 D ^P1DHB2 Q
23 D ^P2HZGHZM Q
24 D ^P1POISKV Q
25 D ^P1DOTH Q
26 D ^P1Z Q
27 D ^P1PRHZ Q
28 D ^P1MZP Q
29 K PRMKBL D ^P1MSH Q
30 D ^P1MLZT Q
31 D ^P1MSHT Q
32 S PRMKBL=1 D ^P1MSH K PRMKBL Q
33 D ^P1HZCA Q
40 D ^P1TOTSV Q
41 D ^P1DPSV Q
42 D ^%L1REP Q
43 D ^%L1REPS Q
44 D ^P1ZMRK Q
45 S %GETIN=1 S %GET=" 2 - agexl , 1 - jxe`l g""ec qitcdl / bivdl " D N^%L1GET Q:%S=""!(%TO="END")
 I %S=1 D ^L2MHIRA("MHMK") Q
 I %S=2 D ^P1DPMRK Q
46 D ^P1JOMAN("^P1HRZ") Q
47 D ^P1YEAR Q
48 D ^KLMDSV2 Q
49 D ^P1MRKM Q
50 ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
51 K (%L2MN,JB,%ARG)
 D ^%L1C,^P1IN
 S J=0 K MM F I=1:1 S T=$T(MN+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" miiz`eeyd z""ec "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 K %L1SCPC,%L2 S P1TOTI=%I D @MM1(%I) K %L2MN
 S:$G(P1TOTI)&'$G(^P1PRM("EXIT")) %L2MN("IND")=P1TOTI
 G 51
52 D ^P1DCIBML Q
53 D ^P1DOHTIP Q
56 D ^P1DSNIF Q
57 D ^P1DCIB Q
58 N P1HY S P1HY="" D ^P1MLZ Q
 Q
60 ;
 K (%L2MN,JB,%ARG) D ^%L1C,^P1IN
 S J=0 K MM F I=1:1 S T=$T(MNMSH+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" migelyn zegece "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 K %L1SCPC,%L2 S P1TOTMSH=%I D @MM1(%I) K %L2MN S:$G(P1TOTMSH)&'$G(^P1PRM("EXIT")) %L2MN("IND")=P1TOTMSH G 60
 Q
 ;
70 ;
 K (%L2MN,JB,%ARG) D ^%L1C,^P1IN
 S J=0 K MM F I=1:1 S T=$T(MNMSD+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" dcrqn zegec "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 K %L1SCPC,%L2 S P1TOTMSD=%I D @MM1(%I) K %L2MN S:$G(P1TOTMSD)&'$G(^P1PRM("EXIT")) %L2MN("IND")=P1TOTMSD G 70
 Q
TIPPS(DUMP) I $G(^P1PRM("TIPNO")) Q ""
 N MIN S MIN=$S($G(^P1PRM("TIPNT")):"(-) ",1:"")
 I $L($G(^P1PRM("TIPPS"))) Q MIN_$G(^P1PRM("TIPPS"))
 Q MIN_"mitih"
END K  D ^%L1C
 Q
MENU ;
 ;1; ~ zeillk zeg"ec
 ;1; itqk g"ec;1;
 ;1; mihixt zexikn zeg"ec;W1DP.JSP;
 ;1; miiz`eeyd zexikn zeg"ec;50
 ;0; melyz irvn` itl zexikn z`eeyd;40;
 ;0; mihixt itl zexikn z`eeyd;41;
 ;0; miyceg itl zexikn z`eeyd;47;
 ;'$G(^P1PRM("NODBIT")); milehia zbvd;^P1DHNH("B");
 ;'$G(^P1PRM("NODBIT"));dzxibq ixg` elheay zepnfd zniyx;^P1CTL;
 ;'$G(^P1PRM("NODHNH")); zegpd zbvd;^P1DHNH("H");
 ;1;"0" hixt ly zexikn zbvd;^P1DHNH(0);
 ;1; dlaw/qn zeipeayg g"ec;6;
 ;0; i`xy` zepeayg g"ec;22;
 ;1; dtwdd zegec;9;
 ;1; miekif g"ec;12;
 ;0; zelaw g"ec;13;*** LEV
 ;1; zery itl zeipeayge zepnfd g"ec;19;
 ;1; reay ini itl iyceg zexikn g"ec;21;
 ;1; mi-Z fekix g"ec;26;
 ;$G(^PLUK)["MLY";FOOD COST g"ec;56;
 ;1; zepnfd itl `"k g"ec;33;
 ;1;zewacn,zepnfd 'qn itl zegewl g"ec;5;
 ;1; rvana mihixt zxikn g"ec;16;
 ;1; rvana ekf `l cery zeipw;14;
 ;MISHL;~ migelyn ;99;
 ;MISHL; zepnfd g"ec;^P1HZHC("HZH");
 ;MISHL;melyz ibeq itl migily g"ec;31;
 ;MISHL;(fekix) migily g"ec;29;
 ;MISHL;(fekix) zepnfd ilawn g"ec;32;
 ;$G(^P1PRM("MM"))!$G(^P1PRM("MMZZ")); zecrqn itl migelyn g"ec;^P1DMM;^P1SUMM
 ;MISHL; gelyn zecerz g"ec;11;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));~ dcrqn ;99;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")); (dcrqn) zepnfd g"ec;^P1HZHC("HZHM");
 ;$G(^P1PRM("MSD"))&$G(^P1PRM("MLZ"));mihixte zepnfd itl mixvln g"ec;28;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));melyz ibeq itl g"ec;30;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));(fekix) mixvln g"ec;7;
 ;$D(^P1HY)&($G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")));(fekix) miy"ng` g"ec;58;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));'qeaiq' zegewl oecren g"ec;52;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));mitih g"ec;53;
 ;1;~ zepey ;99;
 ;1; micaer zeg"ec;10;
 ;1; `"k yetig;24;
 ;1;zxewia hxq zbvd;23;
 ;1; (wzrd) mei zxibq g"ec;17;
 ;1;zexnyn zeira g"ec;46;
 ;1; z"egec oeikx`;42;
 ;1;zexnyne mifkxn itl zeqpkd fekix;49;
 ;$G(^P1PRM("MRKZ"))="S";xeciyl mipken zeg"ec zbvd;43
 ;$G(^P1PRM("MRKZ"))="M"; ~ mifkxndn zeg"ec fekix
 ;$G(^P1PRM("MRKZ"))="M"; mifkxndn Z-im fekix;44
 ;$G(^P1PRM("MRKZ"))="M"; mifkxndn mihixt zexikn fekix;45
 ;$G(^P1PRM("CIBUS"));'qeaiq' zegewl ly minelyz g"ec;57;
 Q  ;
MN ;
 ;1; d ` i v i;
 ;1; melyz irvn` itl zexikn z`eeyd;40;
 ;1; mihixt itl zexikn z`eeyd;41;
 ;1; miyceg itl zexikn z`eeyd;47;
 ;MISHL; (migelyn) zegewl itl zexikn z`eeyd;48;
 Q  ;
MNMSH ;
 ;1; d ` i v i;
 ;1; zepnfd g"ec;^P1HZHC("HZH");
 ;1;melyz ibeq itl migily g"ec;31;
 ;1;(fekix) migily g"ec;29;
 ;1;(fekix) zepnfd ilawn g"ec;32;
 ;$G(^P1PRM("MM"))!$G(^P1PRM("MMZZ")); zecrqn itl migelyn g"ec;^P1DMM;^P1SUMM
 ;1; gelyn zecerz g"ec;11;
 Q  ;
MNMSD ;
 ;1; d ` i v i;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")); (dcrqn) zepnfd g"ec;^P1HZHC("HZHM");
 ;$G(^P1PRM("MSD"))&$G(^P1PRM("MLZ"));mihixte zepnfd itl mixvln g"ec;28;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));melyz ibeq itl g"ec;30;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));(fekix) mixvln g"ec;7;
 ;$D(^P1HY)&($G(^P1PRM("MSD"))!$G(^P1PRM("MTAW")));(fekix) miy"ng` g"ec;58;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));'qeaiq' zegewl oecren g"ec;52;
 ;$G(^P1PRM("MSD"))!$G(^P1PRM("MTAW"));mitih g"ec;53;
 Q  ;
99 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W2BDIKA
W3BDIKA ; [ 04.05.07 18:42 ] [
 W "<input type=""button"" value=""PRESS ME"" onclick='CellSel(""td1"",""","
 S ST=""
 f i=1:1:100 S ST=ST_"option "_i_"~"
 W ST_""") />",!
 Q

W2ORD
W2ORD ; [ 25.04.07 10:18 ] [ 24.04.07 18:57 ] [ 23.04.07 20:45 ]
 W "<p></p><p></p>",!
 W "<form method=""post"" target=""_self"">",!
 W "<table border=""1"" dir="""_$S($$^%W1LNG="H":"RTL",1:"LTR")_""">",!
 W "<tr>",!
 W "  <td>picture</td><td>"_$$INP("NORD","",10)_"</td>",!
 W "<tr>",!
 W "  <td>"_$$INPD("DATE")_"</td>",!
 W "  <td>"_$$INP("AIRLINE")_"</td>",!
 W "  <td>"_$$INP("FLIGHTNO")_"</td>",!
 W "  <td>"_$$INPT("DEPARRTM")_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "  <td colspan=""2"">"_$$INP("SURNAME",146)_"</td>",!
 W "  <td>"_$$INP("INITIAL","",8)_"</td>",!
 W "  <td><table>",!
 W "     <tr>",!
 W "        "_$$INP1("MR",18),!
 W "        "_$$INP1("MRS",18),!
 W "     </tr>",!
 W "     <tr>",!
 W "         "_$$INP1("MISS",18),!
 W "         "_$$INP1("MSTR",18),!
 W "     </tr>",!
 W "    </table>",!
 W "  </td>",!
 W "<tr>",!
 W "  <td>"_$$INP("TIMEJOBDET")_"</td><td>"_$$INP("TIMEJOBCOMP")_"</td>",!
 W "  <td>"_$$INP("ONOFFJET")_"</td><td>"_$$INP("STANDNO")_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   "_$$INP1("WCHR")_$$INP1("TERMTRANS"),!
 W "</tr>",!
 W "<tr>",!
 W "   "_$$INP1("WCHS")_$$INP1("UNMIN"),!
 W "</tr>",!
 W "<tr>",!
 W "   "_$$INP1("WCHC")_$$INP1("MAAS"),!
 W "</tr>",!
 W "<tr>",!
 W "   <td colspan=""4"" style=""text-align:center""><h3>"_$$^%W1DICT("LANDSIDE")_"</h3></td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td>"_$$INP("MSCP")_"</td><td>"_$$INP("UNGD","",6)_"</td><td>"_$$INP("HTLBUS")_"</td><td>"_$$INP("BUS","",11)_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td>"_$$INP("TAXI","",3)_"</td><td>"_$$INP("CARHIRE")_"</td><td>"_$$INP("HEX","",9)_"</td><td>"_$$INP("LTCPBUS")_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td colspan=""4"">"_$$INP("ONWARDFLIGHT")_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td colspan=""4"">"_$$INP("COMMENTS",600)_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td>"_$$INP("STAFFNO","",4)_"</td>",!
 W "   <td colspan=""3""><table width=""100%"">"
 W "      <tr><td width=""50%"">"_$$INP("STAFFNAME",136)_"</td><td>"_$$INP("AUTHOR",136)_"</td></tr>",!
 W "   </table></td>",!
 W "</tr>",!
 W "</table>",!
 W "<p></p>",!
 W "<input type=""submit"" value="""_$$^%W1DICT("SUBMIT")_""" />",!
 W "</form>",!
 Q
 ;
INP(NAME,WIDTH,DOP) ;
 I '$G(WIDTH) S WIDTH=64
 I '$D(DOP) S DOP=1
 Q $$^%W1DICT(NAME)_$$DOP(DOP)_"<input type=""text"" name="""_NAME_""" style=""width:"_WIDTH_"pt"" value="""_$G(@NAME)_"""/>"
 ;
INP1(NAME,WIDTH) ;
 I '$D(WIDTH) S WIDTH=48
 Q "<td>"_$$^%W1DICT(NAME)_"</td><td><input type=""text"" name="""_NAME_""" style=""width:"_WIDTH_"pt"" /></td>"
 ;
INP2(NAME,WIDTH) ;
 I '$D(WIDTH) S WIDTH=48
 Q "<td""15%"">"_$$^%W1DICT(NAME)_"</td><td width=""15%""><input type=""text"" name="""_NAME_""" style=""width:"_WIDTH_"pt"" /></td>"
 ;
INPD(NAME) ;
 N FLD S FLD=$$^%W1DICT(NAME)_"&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"dd"" style=""width:16pt"" />&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"mm"" style=""width:16pt"" />&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"yy"" style=""width:16pt"" />&nbsp;"
 Q FLD
 ;
INPT(NAME) ;
 N FLD S FLD=$$^%W1DICT(NAME)_"&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"hh"" style=""width:16pt"" />&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"mn"" style=""width:16pt"" />&nbsp;"
 Q FLD
 ;
DOP(N) ;
 N J,SP S SP="" F J=1:1:N S SP=SP_"&nbsp;"
 Q SP
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W2ORDSV
W2ORDSV ; [ 25.04.07 10:35 ] [
 ;         1    2       3        4        5      6      7   8   9   10
 D STRUCT
 ;
 D ^%W2ARG
 ;
 I 'NORD S NORD=$O(^W2ORD(99999999),-1)+1
 ;          1          2          3            4
 N DT S DT=$$^%L1DC(DATEdd_"."_DATEmm_"."_DATEyy,3)
 N ST S ST=""
 ;
 F J=1:1:$L(STRUCT,"\") D
 .N NM S NM=$P(STRUCT,"\",J) Q:NM'?."%"1U.E
 .S ST=$G(@NM)_"\"
 ;
 S ^W2ORD(NORD)=ST
 ;
 D KILL^%W2ARG
 Q
STRUCT ;
 S STRUCT="DT\AIRLINE\FLIGHTNO\DEPARRTM\SURNAME\INITIAL\MR\MRS\MISS\MSTR\"
 ;                    11          12         13     14
 S STRUCT=STRUCT_"TIMEJOBDET\TIMEJOBCOMP\ONOFFJET\STANDNO\"
 ;                 15    16       17   18    19   20
 S STRUCT=STRUCT_"WCHR\TERMTRANS\WCHS\UNMIN\WCHC\MAAS\"
 ;                 21   22    23   24   25    26    27    28
 S STRUCT=STRUCT_"MSCP\UNGD\HTLBUS\BUS\TAXI\CARHIRE\HEX\LCTPBUS\"
 ;                  29           30        31      32       33
 S STRUCT=STRUCT_"ONWARDFLIGHT\COMMENTS\STAFFNO\STAFFNAME\AUTHOR"
 ;
 Q
 
 

W3BDIKA
W3BDIKA ; [ 04.05.07 18:59 ] [
 W "<input type=""button"" value=""PRESS ME"" onclick='CellSel(""td1"","""
 S ST=""
 f i=1:1:200 S ST=ST_i_$$H2U^%L1FRM(" divte`")_"~"
 W ST_""")' />",!
 Q
 
 
 
 
 
 
 
 
 

W3HZORD
W3HZORD(TXT) ; [ 17.06.07 10:11 ] [ 13.06.07 16:10 ] [ 07.06.07 10:47 ]
 I '$D(TXT) Q
 I $G(TXT)'="",$$BDIKA(TXT) D
 .S ^TMPORD(JB,$O(^TMPORD(JB,99999),-1)+1)=$P(TXT,"~",1,4)_"~1"
 K TXT
 W "<form>",!
 W "<table width=""100%"" border=1 style=""background-color:dddddd"" dir="""_$$^%W1DIR_""" id=""TblOrd"">",!
 W "<th>"_$$^%W1DICT("ITEMNAME")_"</th><th>"_$$^%W1DICT("PRICE")_"</th>",!
 W "<th>"_$$^%W1DICT("QUANT")_"</th>",!
 N I F I=1:1 Q:'$D(^TMPORD(JB,I))  D
 .N A S A=$G(^(I))
 .I $P(A,"~")=0 D
 ..W "<tr id=""LV0"_I_""">",!
 ..W "  <td style=""width:60%"">"_$$NAM(A)_"</td>",!
 ..W "  <td style=""width=20%"" >"_$$MH(A)_"</td>",!
 ..W "  <td><input type=""text"" name="""_$$NMTD(I)_""" id="""_$$NMTDI(I)_""" style=""width:20"" value="""_$$QN(A)_""" onBlur=""Change('TblOrd','LV0"_I_"')"" onClick=""Click('"_$$NMTDI(I)_"')"" /></td>",!
 ..W "  <td><input type=""button"" name="""_$$NMTDD(I)_""" id="""_$$NMTDDI(I)_""" value="""_$$^%W1DICT("DELETE")_""" onClick=""DelRowOrd('TblOrd','LV0"_I_"')"" /> </td>",!
 ..W "</tr>",!
 .I $P(A,"~")=1 D
 ..W "<tr style=""color:green"" id=""LV1"_I_""" >",!
 ..W "  <td>&nbsp;&nbsp;&nbsp;&nbsp;"_$$NAM(A)_"</td>",!
 ..W "  <td>"_$$MH(A)_"</td>",!
 ..W "  <td>"_$$QN(A)_"</td>",!
 ..W "  <td><input type=""button"" name="""_$$NMTDD(I)_""" id="""_$$NMTDDI(I)_""" value="""_$$^%W1DICT("DELETE")_""" onClick=""DelRowOrd('TblOrd','LV1"_I_"')"" /> </td>",!
 ..W "</tr>",!
 W "</table>",!
 W "<br>",!
 W "<input type=""button"" id=""TERM"" value="""_$$^%W1DICT("TERMINATE")_""" onClick=""TerminateOrd('"_$S($D(^TMPORD(JB,"BACK")):1,1:0)_"')"" />",!
 W "</form>",!
 W "<script>",!
 W "x=100",!
 W "self.window.scrollTo(x,10000)",!
 W "parent.bot.Set(Sum())",!
 W "",!
 W "</script>",!
 Q
NAM(A) ;
 N NM
 S NM=$$H2U^%L1FRM($P(A,"~",3))
 I NM="" Q "&nbsp;"
 Q NM
MH(A) ;
 N MH
 S MH=$P(A,"~",4)
 I MH="" Q "&nbsp;"
 Q MH
QN(A) ;
 N QN
 S QN=$P(A,"~",5)
 I QN="" Q "&nbsp;"
 Q QN
NMTD(SH) ;
 Q "QN"_SH
NMTDI(SH) ;
 Q "QNID"_SH
NMTDD(SH) ;
 Q "DL"_SH
NMTDDI(SH) ;
 Q "DLID"_SH
DELROW(SH) ;
 S ^A(JB,"DELROW",$O(^A(JB,"DELROW",99999),-1)+1)=SH
 N PRL,A,LV S PRL=0 I SH=$O(^TMPORD(JB,9999),-1) S PRL=1
 S A=$G(^TMPORD(JB,SH))
 S LV=$P(A,"~")
 D DEL^%L1GSEQ("^TMPORD("_JB_")",SH)
 S A=$G(^TMPORD(JB,SH))
 I $P(A,"~")>0&(LV=0) D
 .F  Q:'$P($G(^TMPORD(JB,SH)),"~")  D
 ..D DEL^%L1GSEQ("^TMPORD("_JB_")",SH)
 Q
CHANGE(SHCM) ;
 N SH,SH1,CM S SH=$P(SHCM,"~"),CM=$P(SHCM,"~",2)
 S $P(^TMPORD(JB,SH),"~",5)=CM
 I $P(^TMPORD(JB,SH),"~")=0 D
 .F SH1=SH+1:1 Q:'$D(^TMPORD(JB,SH1))  Q:$P(^(SH1),"~")=0  D
 ..S $P(^TMPORD(JB,SH1),"~",5)=CM
 Q
LAST0(STAM) ;
 N N S N=$O(^TMPORD(JB,9999),-1) I N="" Q ""
 I $P($G(^(N)),"~")=0 Q ^(N)
 F  S N=$O(^TMPORD(JB,N),-1) Q:N=""  Q:$P(^(N),"~")=0
 I N="" Q ""
 Q $G(^TMPORD(JB,N))
 ;
BDIKA(TXT) ;
 N OK,MAIN,MAX,OK,CODP,CMAIN
 S OK=1,MAIN="",MAX=0,CMAIN=0
 I $P(TXT,"~")>0 D
 .N LAST S LAST=$O(^TMPORD(JB,99999),-1)
 .N I F I=LAST:-1:1 Q:$P(^TMPORD(JB,I),"~")=0
 .I $P(^TMPORD(JB,I),"~")=0 D
 ..S MAIN=$P(^(I),"~",2)
 ..S CMAIN=$P(^(I),"~",5)
 .Q:MAIN=""
 .S CODP=$P(TXT,"~",2)
 .K ^TMPTSF(JB),^TMPSET(JB)
 .F I=LAST:-1:1 Q:'$D(^TMPORD(JB,I))  Q:$P(^TMPORD(JB,I),"~")=0  D
 ..N CD S CD=$P(^TMPORD(JB,I),"~",2) Q:CD=""
 ..S ^TMPTSF(JB,CD)=$G(^TMPTSF(JB,CD))+$P(^TMPORD(JB,I),"~",5)
 ..S ^TMPSET(JB,$$SET(MAIN,CD))=$G(^TMPSET(JB,$$SET(MAIN,CD)))+$P(^TMPORD(JB,I),"~",5)
 .Q:'$D(^TMPORD(JB,I))
 .
 .I $D(^P1EZA(MAIN)) D  Q
 ..N N S N="" F  S N=$O(^P1EZA(MAIN,N)) Q:N=""  D  Q:MAX
 ...S SET=$E(N,2,5) Q:SET=""
 ...I $D(^P1SETA(SET,CODP)) S MAX=$P($G(^P2SETA(SET)),"\",2)
 ..I $G(^TMPSET(JB,$$SET(MAIN,CODP)))'<(MAX*CMAIN) S OK=0
 .
 .I $D(^P1EZT(MAIN)) D  Q
 ..S N="" F  S N=$O(^P1EZT(MAIN,N)) Q:N=""  D  Q:MAX
 ...S SET=$E(N,2,5) Q:SET=""
 ...I $D(^P1SETA(SET,CODP)) D
 ....N A S A=$G(^P1SETA(SET))
 ....S MAX=$P(A,"\",2)
 ..I $G(^TMPTSF(JB,CODP))'<(MAX*CMAIN) S OK=0
 ..I $G(^TMPSET(JB,$$SET(MAIN,CODP)))'<(MAX*CMAIN) S OK=0
 Q OK
SET(MAIN,CD) ;
 N OK S OK=0
 I $D(^P1EZA(MAIN)) D  Q OK
 .N N S N="" F  S N=$O(^P1EZA(MAIN,N)) Q:N=""  D
 ..N SET S SET=$E(N,2,5) Q:SET=""
 ..I $D(^P1SETA(SET,CD)) S OK=N
 ;
 I $D(^P1EZT(MAIN)) D  Q OK
 .N N S N="" F  S N=$O(^P1EZT(MAIN,N)) Q:N=""  D
 ..N SET S SET=$E(N,2,5) Q:SET=""
 ..I $D(^P1SETA(SET,CD)) S OK=N
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3HZPRT
W3HZPRT(NMB,N) ; [ 17.06.07 07:05 ] [ 16.06.07 20:04 ] [ 15.06.07 11:18 ]
 ; IN: N - COD KVUZA
 ; ---------------------------------------------------------
 N (JB,NMB,N,MLZ,HZM,MLZR,MLZR1,SOAD,LKHN)
 K ^TMPTF(JB,2)
 D INIT^W3HZTFR
 S TF=2
 ;
 I $G(^P1PRM("HFNUM"))=2 D  Q
 .N N1,N2,I1 S N1="",I1=0 F  S N1=$O(@KVZ@(N1)) Q:N1=""  D
 ..S N2=N1 I KVZ["P1TFR" S N2=$P($G(^(N1)),"\")
 ..D CTF2
 ;
 D INV(KVZ,"^PAR") ; ---->  ^TMPTF1(JB)
 ;
 N NN,N2,I1 S NN="",I1=0
 F  S NN=$O(^TMPTF1(JB,NN)) Q:NN=""  S N1=^(NN) D
 .S N2=N1
 .D CTF2
 ;
 K ^TMPTF1(JB)
 ;
 D VIEW
 Q
 ;
CTF2 S I1=I1+1
 S ZMANK=$$ZMANK
 N MH
 S MH=$$MH($G(NMB),N2)
 S ^TMPTF(JB,2,I1)=N2_"~"_$$HBR^%L1FRM($$SHEM^P1P(N2),20)_"~"_$J(MH,2,2)
 Q
 ;
INV(KVZ,GL) ;
 D INV^W3SIDKVZ(KVZ,GL)
 Q
 ;
MH(NMB,COD) ;
 N PRMHNMB,ZMANK
 I $L($G(HZM)) S ZMANK=$$ZMANK I ZMANK="" K ZMANK
 S PRMHNMB=NMB S MH=$J($$MH^P1P(COD),2,2)
 Q MH
 ;
ZMANK(STAM) ;
 Q $ZD($H,"24:60")
 ;
VIEW ;
 W "<div align=""center"" >",!
 W "<table width=""90%"" border=0 dir="""_$$^%W1DIR_""" id=""TblPrt"" >",!
 W "<tr><th style=""font-size:14pt"">"_$$^%W1DICT("ITEMS")_"</th></tr>",!
 N I F I=1:1 Q:'$D(^TMPTF(JB,2,I))  D
 .N VALUE,TXT S TXT=$G(^(I))
 .S VALUE="&nbsp;"
 .W "<tr>",!
 .;;W "<td>"_$P(TXT,"\")_"</td>",!
 .N TXT1 S TXT1="0~"_$$CLWEB^%L1FRM(TXT)
 .W "<td>"
 .I $G(NMB)!$$TSF($P(TXT,"~")) D
 ..W "<a href=""w3hztsf.jsp?NMB="_NMB_"&TXT="_TXT1_""" target=""tsf"""
 ..I $G(NMB) W " onClick=""parent.ord.location.replace('w3hzord.jsp?TXT="_TXT1_"')"""
 ..W ">"
 .W $$H2U^%L1FRM($P(TXT,"~",2))_"</td>",!
 .W "<td>"_$P(TXT,"~",3)_"</td>",!
 .W "<td>",!
 .W "<a onMouseOver=""openDescript('"_I_"')"" "
 .W " onMouseOut=""closeDescript('"_I_"')"" ><img src=""eye2.gif"">"
 .W "</tr>"
 N J F J=1:1:3 W "<tr><td>&nbsp;</td></tr>",!
 W "</table>",!
 W "</div>",!
 Q
TSF(PAR) ;
 I $D(^P1EZI(PAR))!$D(^P1EZKI(+$$SUG^P1P(PAR)))!$D(^P1EZA(PAR))!$D(^P1EZT(PAR))!$D(^P1EZR(PAR)) Q 1
 Q 0
DESC(SH) ;
 N NODESC S NODESC=$$^%W1DICT("NODESCRIPTION")
 N DESC S DESC=""
 N CD S CD=$P($G(^TMPTF(JB,2,SH)),"~") I CD="" Q NODESC
 I '$D(^L1TIP("MTK",CD,1)) Q NODESC
 N I F I=1:1 Q:'$D(^L1TIP("MTK",CD,I))  D
 .S DESC=DESC_$$H2U^%L1FRM(^(I))_"<br>"
 S DESC=$E(DESC,1,$L(DESC)-1)
 Q DESC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3HZTFR
W3HZTFR ; [ 16.06.07 20:11 ] [ 15.06.07 11:01 ] [ 08.06.07 08:34 ]
 N (JB,NMB,PELE,NAME,STREET,CITY,HOME,FLAT,ENTRANCE,FLOOR,COMMENT,DAT,SHAA,TXT)
 I $G(TXT)'="BACK" K TXT
 Q:'$G(JB)
 D ^P1IN
 ;---------- INIT -------------
 ;;S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":CORS^P1HZTFR"
BG ;
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 D HEAD
 D INIT
 S FLBEG=1
 S TF=1
 ;
 I KVZ["^PARCAT" D
 .N P1HZTF S P1HZTF=""
 .D CRSUG
 ;
 I $D(^W3TFRM(JB))<11 S N="" F  S N=$O(@KVZ) Q:N=""  D
 .I $G(^P1PRM("ONLY")),$D(^P1PARMSL)>9,$L($G(NMB))>3,'$D(^P1PARMSL(N)) D KKVZ Q
 .I $D(^P1PARMSL)>9,$L($G(NMB))<4,$D(^P1PARMSL(N)) D KKVZ Q
 .I '$$^P1TCHLL,$G(^P1PRM("ONLY")),$D(^P1PARTAW)>9,$$^P1DLPK(NMB),'$D(^P1PARTAW(N)) D KKVZ Q
 .I '$$^P1TCHLL,$D(^P1PARTAW)>9,'$$^P1DLPK(NMB),$D(^P1PARTAW(N)) D KKVZ Q
 .I $$^P1TCHLL,$D(^P1PARTAW)>9,$G(^P1PRM("ONLY")),$G(LLTAW),'$D(^P1PARTAW(N)) D KKVZ Q
 .I $$^P1TCHLL,$D(^P1PARTAW)>9,'$G(LLTAW),$D(^P1PARTAW(N)) D KKVZ Q
 ;
 I $D(^W3TFRM(JB))=11,^W3TFRM(JB) S KVZ="^W3TFRM(JB,N)" ;-- MISSADOT
 ;
 S N="" F  S N=$O(@KVZ) Q:N=""  I $D(@KVZ)<10 D KKVZ
 ;
 ;--------------- SIDUR KVUZOT
 D SIDKVZ K SH0L
 ;
M S SH=1,TF=1,(CWND,CWNDOLD,CWNDOLD(TF))=1,CURTF=TF,FL10=1,(PG,PGOLD(TF))=1
 ;
H D VIEW
 ;
 Q
VIEW ;
 W "<p></p><p></p>",!
 W "<div align=""right"">",!
 W "<table dir="""_$$^%W1DIR_""" >",!
 W "  <tr><th></th><th style=""font-size:14pt"">"_$$^%W1DICT("GROUPS")_"</th></tr>",!
 N I F I=1:1 Q:'$D(^TMPTF(JB,1,I))  D
 .N A,CDKV S A=$G(^(I)),CDKV=$TR($E(A,$L(A)-LCOD+1,$L(A))," ","")
 .S NMKV=$E(A,1,$L(A)-LCOD+1)
 .W "  <tr><td>"_CDKV_"</td><td><a href='w3hzprt.jsp?NMB="_NMB_"&CDKV="_CDKV_"' target=""prt"" >"_$$H2U^%L1FRM(NMKV)_"</td></tr>",!
 W "</table>",!
 W "</div>",!
 Q
SIDKVZ ;
 D ^W3SIDKVZ
 Q
KKVZ K @KVZ Q
INV(KVZ,GL) ;
 D INV^W3SIDKVZ(KVZ,GL)
 Q
INIT ;
 S LCOD=5 I $G(^P1PRM("SCANER")) S LCOD=8
 ;
 S KOT(1)=" zeveaw "
 S KOT(2)=" mihixt "
 S KOT(3)=" mihq "
 S KOT(4)=" dpn hext "
 S KOT(5)=" zetqez "
 ;
 S SH1(1)=1
 S SH1(2)=1
 S SH1(3)=1
 S SH1(4)=1
 ;
 S GL="^TMPTF(JB,TF)"
 S KVZ="^PARCAT(JB,N)" K MTXT
 I $D(^P1TFR)=11,$G(^P1TFR) S KVZ="^P1TFR(N)" ;--- TAFRIT JOMI
 Q
CRSUG N NCRSUG N N
 K ^PARCAT(JB)
 S N="" F  S N=$O(^PAR(N)) Q:N=""  D
 .I $L(N)>6,$D(P1HZTF) Q
 .I $$P1HZTF^P1PARUS(N,$G(NMB)) S SUG=+$$SUG^P1P(N) S ^PARCAT(JB,SUG,N)=""
 Q
HEAD ;
 Q:'$G(NMB)
 ; 1 ; 2  ;  3   ;; 5   6     7           13    14   15     16
 ;NMB;NAME;STREET;;DAT;SHAA;COMMENT;;;;;;FLOOR;FLAT;HOME;ENTRANCE;
 ;   ; H  ;  H   ;; D ; T  ;  H    ;;;;;;     ;    ;    ;        ;
 N I,T,R,HD,FLD,REG
 S T=$P($T(HEAD+3),";",2,255)
 S R=$P($T(HEAD+4),";",2,255)
 S HD=""
 F I=1:1:$L(T,";") D
 .S FLD=$P(T,";",I) Q:FLD?.P
 .S REG=$$SPA^%L1FRM($P(R,";",I))
 .I $D(@FLD) S $P(HD,"~",I)=$$FLD(FLD,REG)
 S $P(HD,"~",30)=JB
 S $P(HD,"~",31)=$$FLD("CITY","H")
 S $P(HD,"~",32)=PELE
 S ^TMPORD(JB)=$TR(HD,"?","")
 Q
FLD(F,RG) ;
 I RG="H",$$^%W1LNG="H" Q $$INV^%L1FRM(@F)
 Q @F
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3HZTSF
W3HZTSF(TXT) ; [ 15.06.07 11:30 ] [ 07.06.07 10:50 ] [ 31.05.07 18:26 ]
 Q:'$D(TXT)
 S ^A("W3HZTSF","TXT")=TXT
 N I,N2,MH
 D INIT^W3HZTFR
 D CRTMP
 D VIEW
 Q
CRTMP ;
 ;;S ^TMPORD(JB,$O(^TMPORD(JB,99999),-1)+1)=$P(TXT,"~",1,4)_"~1"
 ;
 K ^TMPTF(JB,3) N I,MH,N2 S I=0
 S PRT=$P(TXT,"~",2)
 S KOT(3)=$$SHEM^P1P(PRT)_"~"_PRT
 ;
 I $D(^P1EZT(PRT)) D  Q
 .S N2="" F  S N2=$O(^P1EZT(PRT,N2)) Q:N2=""  I N2?1"A"1N.N D
 ..S I=$G(^(N2))
 ..S ^TMPTF(JB,3,I)=N2_"~"_$$HBR^%L1FRM($$SPA^%L1FRM($P($G(^P1SETA($E(N2,2,4))),"\")),20)_"~"_$$MHT(PRT,N2)
 ..D SET(N2,I)
 .D SBORKA
 ;
 I $D(^P1EZA(PRT)) D  Q
 .S N2="" F  S N2=$O(^P1EZA(PRT,N2)) Q:N2=""  I N2?1"A"1N.N D
 ..S I=$G(^(N2))
 ..S ^TMPTF(JB,3,I)=N2_"~"_$$HBR^%L1FRM($$SPA^%L1FRM($P($G(^P1SETA($E(N2,2,4))),"\")),20)_"~"_$$MHT(PRT,N2)
 ..D SET(N2,I)
 .D SBORKA
 ;
 I $D(^P1EZR(PRT)) D  Q
 .S N2="" F  S N2=$O(^P1EZR(PRT,N2)) Q:N2=""  D
 ..S MH=0 K PRMHNMB
 ..S I=I+1,^TMPTF(JB,3,I)=N2_"~"_$$HBR^%L1FRM($$SHEM^P1P(N2),20)_"~"_$J(MH,2,2)
 ;
 I $D(^P1EZI(PRT)) D  Q
 .S N2="" F  S N2=$O(^P1EZI(PRT,N2)) Q:N2=""  D
 ..S MH=+$$MH($G(NMB),N2)
 ..S I=I+1,^TMPTF(JB,3,I)=N2_"~"_$$HBR^%L1FRM($$SHEM^P1P(N2),20)_"~"_$J(MH,2,2)
 ;
 I $$P1EZKI(PRT) D  Q
 .S N2="" F  S N2=$O(^P1EZKI(+$$SUG^P1P(PRT),N2)) Q:N2=""  D
 ..S MH=+$$MH(NMB,N2)
 ..S I=I+1,^TMPTF(JB,3,I)=N2_"~"_$$HBR^%L1FRM($$SHEM^P1P(N2),20)_"~"_$J(MH,2,2)
 ;
 Q
SET(N2,I) ;
 N SET S SET=$E(N2,2,5)
 N N3 S N3="" F  S N3=$O(^P1SETA(SET,N3)) Q:N3=""  D
 .S I1=$G(^(N3))
 .S ^TMPTF(JB,3,I,I1)=N3_"~"_$$SHEM^P1P(N3)_"~"_$$MHT(PRT,N3)
 Q
MHT(PRT,SUB)
 Q $J($G(^MHT(PRT,SUB)),2,2)
 ;
SBORKA ;
 N I S I=0
 K ^TMPTF0(JB)
 M ^TMPTF0(JB,3)=^TMPTF(JB,3)
 K ^TMPTF(JB,3)
 N N,N1
 S N="" F  S N=$O(^TMPTF0(JB,3,N)) Q:N=""  D
 .S I=I+1,^TMPTF(JB,3,I)=^TMPTF0(JB,3,N)
 .S N1="" F  S N1=$O(^TMPTF0(JB,3,N,N1)) Q:N1=""  D
 ..S I=I+1,^TMPTF(JB,3,I)=^TMPTF0(JB,3,N,N1)
 Q
VIEW ;
 W "<div align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<th style=""font-size:14pt"">"_$$RPL^%L1FRM($$^%W1DICT("ADDITIONSTO")," ","&nbsp;")_"<br>"_$$H2U^%L1FRM($$SHEM^P1P(PRT))_"</th>",!
 N I F I=1:1 Q:'$D(^TMPTF(JB,3,I))  D
 .N VALUE,TXT S TXT=$G(^(I))
 .N TXT1 S TXT1=$$CLWEB^%L1FRM(TXT)
 .S TXT1="1~"_TXT1
 .S VALUE="&nbsp;"
 .W "<tr>",!
 .I $E(TXT)'="A",$G(NMB) W "<td><a href=""w3hzord.jsp?TXT="_TXT1_""" target=""ord"" />"_$$H2U^%L1FRM($P(TXT,"~",2))_"</td>",! W "<td>"_$P(TXT,"~",3)_"</td>",!
 .I $E(TXT)'="A",'$G(NMB) W "<td style=""color:blue"">"_$$H2U^%L1FRM($P(TXT,"~",2))_"</td>",! W "<td>"_$P(TXT,"~",3)_"</td>",!
 .I $E(TXT)="A" D
 ..W "<td style=""font-size:16pt; weight:900; color:green""><p>"_$$H2U^%L1FRM($P(TXT,"~",2))_"</td><td></td>",!
 .W "</tr>"
 W "</table>",!
 W "</div>",!
 Q
MH(NMB,COD) ;
 N PRMHNMB,ZMANK
 S PRMHNMB=NMB S MH=$J($$MH^P1P(COD),2,2)
 Q MH
P1EZKI(COD) ;
 Q $$^P1EZKI(COD)
P1EZKIG(COD) ;
 Q $$G^P1EZKI(COD)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3MSD
W3MSD ; [ 15.06.07 10:59 ] [ 14.06.07 19:03 ] [
 W "<br>",!
 W "<table width=""100%"" class=""vw"" cellspacing=0 border=1 dir="""_$$^%W1DIR_""">",!
 W "<tr>",!
 W "<th width=""25%"">"_$$^%W1DICT("RSTRNNAME")_"</th>"
 ;;W "<th>"_$$^%W1DICT("ADDR")_"</th>"
 ;;W "<th>"_$$^%W1DICT("RUNTIME")_"</th>"
 W "<th>"_$$^%W1DICT("TEL")_"</th>"
 W "<th width=""25%"">"_$$^%W1DICT("HOWARRIVE")_"</th><th>"_$$^%W1DICT("MENU")_"</th>"
 W "<th>"_$$^%W1DICT("ABOUTUS")_"</th><th>"_$$^%W1DICT("TOORDER")_"</th>"
 W "</tr>",!
 ;
 N N S N="" F  S N=$O(^W3MSD(N)) Q:N=""  D
 .W "<tr><td>"
 . W "<b style=""font-size:14pt"">"_$$NAME(N)_"</b><br>"
 . W "<a style=""color:000088"">"_$$ADDR(N)_"<br>"
 . W $$RUNTIME(N)
 .W "</td>",!
 .
 .W "<td>",!
 .W "<table width=""100%"" ><tr>",!
 . W "<td>",$$^%W1DICT("TEL")_":&nbsp;</td><td>"_$$TEL(N)_"</td></tr>",!
 . W "<tr><td>",$$^%W1DICT("FAX")_"&nbsp;:</td><td>"_$$FAX(N)_"</td>",!
 . W "</tr></table>",!
 .W "</td>",!
 .
 .W "<td>",!
 . S HA=$$HOWARRIVE(N)
 . N J F J=1:1:$L(HA,">") D
 . . W $P(HA,">",J),"<br>"
 .W "</td>",!
 .
 .W "<td><a href=""w3menu.jsp?MSD="_N_"""><img src=""tfr1.jpg"" width=""100"" height=""60"" alt=""menu"" ></td>",!
 .W "<td><a href="""_$$SITE(N)_"""><img src="""_$$PICTURE(N)_""" width=""100"" height=""60"" alt=""about us"" ></td>",!
 .W "<td align=""center""><a href=""w3psw.jsp?MSD="_N_"""><img src=""order.gif"" width=""50"" height=""60"" alt=""order on-line"" ></td>",!
 .;;W "<td align=""center""><input type=""button"" class=""vwth"" value="""_$$^%W1DICT("TOORDER")_""" onClick=""ToOrder()"" /></td>",!
 W "</table>",!
 Q
NAME(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 Q $$H2U^%L1FRM($P(^W3MSD(MSD),"~"))
ADDR(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 Q $$H2U^%L1FRM($P(^W3MSD(MSD,1),"~",1))
RUNTIME(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 Q $P(^W3MSD(MSD,1),"~",4)
TEL(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 Q $P($G(^W3MSD(MSD,1)),"~",2)
FAX(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 Q $P($G(^W3MSD(MSD,1)),"~",3)
HOWARRIVE(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 Q $$H2U^%L1FRM($P($G(^W3MSD(MSD,1)),"~",7))
EMAIL(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 Q $$FUNC^%LCASE($P($G(^W3MSD(MSD,1)),"~",8))
PICTURE(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 Q $$FUNC^%LCASE($P($G(^W3MSD(MSD,1)),"~",9))
SITE(MSD) ;
 I $G(MSD)="" Q ""
 I $G(^W3MSD(MSD))="" Q "&nbsp;"
 N SITE S SITE=$$FUNC^%LCASE($P($G(^W3MSD(MSD,1)),"~",10))
 I SITE'["http://",SITE'["www." S SITE="http://www."_SITE Q SITE
 I SITE'["http://" S SITE="http://"_SITE Q SITE
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3MSDSP
W3MSDSP ; [ 14.06.07 18:51 ] [
 S GLOB="W3MSD"
 D I^%L1TABL
 Q
 
 

W3ORDBT
W3ORDBT ; [ 17.06.07 13:49 ] [ 06.06.07 11:37 ] [ 25.05.07 16:53 ]
 W "<table width=100% dir="""_$$^%W1DIR_""">",!
 W "<tr>",!
 W "<td style=""font-size:150%"">"_$$^%W1DICT("ORDER")_"&nbsp;:&nbsp;"_$G(JB)_"</td>",!
 ;;W "<td style=""width:100"">&nbsp;</td>",!
 W "<td style=""width:600"" align=""center"">"
 W "<input type=""button"" style=""color:red; height:30; font-size:12pt"" value="""_$$RPL^%L1FRM($$^%W1DICT("BACK2RSTRN")," ","&nbsp;")_""" onClick=""Back2Rstrn()"" />",!
 W "</td>",!
 W "<td style=""font-size:150%"">"_$$^%W1DICT("TOTAL")_"&nbsp;&nbsp;"
 W "<input type=""text"" name=""sum"" id=""idsum"" size=7 style=""text-align:right;font-size:100%"" />",!
 W "</td>",!
 W "</tr>",!
 W "</table>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3ORDHD
W3ORDHD(PRM,CODE) ; [ 15.06.07 08:41 ] [ 13.06.07 12:47 ] [ 09.06.07 12:10 ]
 ;;I $G(NMB)="" K ^TMPORD(JB)
 S ^A("W3ORDHD","CODE")=$G(CODE)
 I $G(JB),$G(CODE),'($D(^TMPORD(JB))#2) D
 .S $P(^TMPORD(JB),"~",1)=$$TELB^P1L(CODE)
 .S $P(^TMPORD(JB),"~",2)=$$LKH^P1L(CODE)
 .S $P(^TMPORD(JB),"~",3)=$$KTV^P1L(CODE)
 .S $P(^TMPORD(JB),"~",7)=$$CMNT^P1L(CODE)
 .S $P(^TMPORD(JB),"~",13)=$$KOMA^P1L(CODE)
 .S $P(^TMPORD(JB),"~",14)=$$DIRA^P1L(CODE)
 .S $P(^TMPORD(JB),"~",15)=$$BAIT^P1L(CODE)
 .S $P(^TMPORD(JB),"~",16)=$$CNISA^P1L(CODE)
 .S $P(^TMPORD(JB),"~",31)=$$IR^P1L(CODE)
 .S $P(^TMPORD(JB),"~",32)=$$PELE^P1L(CODE)
 ;
 W "<form onsubmit=""return ValidateHD()"" action=""w3hztfr.jsp"" target=""tfr"" >",!
 W "<table width=100% dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D NMB
 D PELE
 D NAME
 D STREET
 D HOME
 D FLAT
 D ENTRANCE
 W "</tr>",!
 W "</table>",!
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D FLOOR
 D CITY
 D COMMENT
 D DAT
 D SHAA
 I $G(PRM)'="VW" D
 .W "<td style=""color:green"">"
 .D SUBMIT^W3VLDHD
 .W "</td>",!
 W "</tr>",!
 W "</table>",!
 W "</form>",!
 Q
NMB D TD W "&nbsp;"_$$^%W1DICT("TEL")_"&nbsp;" D INP("NMB",100,1,"LTR")
 Q
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"&nbsp;&nbsp;" D INP("PELE",100,32,"LTR")
 Q
NAME D TD W "&nbsp;"_$$^%W1DICT("NAME")_"&nbsp;" D INP("NAME",160,2,$$^%W1DIR)
 Q
STREET D TD W "&nbsp;"_$$^%W1DICT("STREET")_"&nbsp;" D INP("STREET",200,3,$$^%W1DIR)
 Q
HOME D TD W "&nbsp;"_$$^%W1DICT("HOME")_"&nbsp;" D INP("HOME",30,15,"LTR")
 Q
FLAT D TD W "&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("FLAT")_"&nbsp;" D INP("FLAT",30,14,"LTR")
 Q
ENTRANCE D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"&nbsp;" D INP("ENTRANCE",30,16,$$^%W1DIR)
 Q
FLOOR D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"&nbsp;&nbsp;" D INP("FLOOR",30,13,$$^%W1DIR)
 Q
CITY D TD W "&nbsp;"_$$^%W1DICT("CITY")_"&nbsp;&nbsp;" D INP("CITY",120,31,$$^%W1DIR)
 Q
COMMENT D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"&nbsp;&nbsp;" D INP("COMMENT",300,7,$$^%W1DIR)
 Q
DAT ;
 W "<td dir=""LTR"" align=""center"" >"
 I $G(PRM)="IN" D ^%W1DAT("DAT",+$H,$$^%W1DICT("TODATE"))
 I $G(PRM)="VW" W $$^%W1DICT("TODATE")_" : &nbsp;<a>"_$$P(5)
 W "</td>",!
 Q
SHAA ;
 W "<td dir=""LTR"" align=""center"" >"
 I $G(PRM)="IN" D TIME^%W1DAT("SHAA",$$^W3TIME($H),$$^%W1DICT("TOTIME"))
 I $G(PRM)="VW" W $$^%W1DICT("TOTIME")_" : &nbsp; <a>"_$$P(6)
 W "</td>",!
 Q
TD ;
 W "<td>",!
 Q
INP(RKV,WD,NOM,DIR) ;
 I $G(PRM)="IN" W "<input type=""text"" style=""width:"_WD_""" dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""" value="""_$$RKV(NOM)_""""
 I $G(PRM)="IN" W " onFocus=""clearMenu()"" >"
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(NOM)
 W "</td>",!
 Q
RKV(NOM)
 I $$P(NOM)'="" Q $$P(NOM)
 Q "&nbsp;"
P(I)
 I $P($G(^TMPORD(JB)),"~",I)'="" Q $$H2U^%L1FRM($TR($P(^TMPORD(JB),"~",I),"?",""))
 Q ""
VW ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 W "<table width=100% dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D NMB
 D PELE
 D NAME
 W "</tr><tr>",!
 D STREET
 D HOME
 D FLAT
 D ENTRANCE
 D FLOOR
 W "</tr>",!
 W "</table>",!
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D CITY
 D COMMENT
 D DAT,SHAA
 W "</tr>",!
 W "</table>",!
 w "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3ORDHD0
W3ORDHD(PRM) ; [ 08.06.07 08:23 ] [ 07.06.07 10:25 ] [ 06.06.07 13:28 ]
 ;;I $G(NMB)="" K ^TMPORD(JB)
 W "<form onsubmit=""return ValidateHD()"" action=""w3hztfr.jsp"" target=""tfr"" >",!
 W "<table width=100% dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D TD W "&nbsp;"_$$^%W1DICT("TEL")_"&nbsp;" D INP("NMB",100,1,"LTR")
 D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"&nbsp;&nbsp;" D INP("PELE",100,32,"LTR")
 D TD W "&nbsp;"_$$^%W1DICT("NAME")_"&nbsp;" D INP("NAME",160,2,$$^%W1DIR)
 D TD W "&nbsp;"_$$^%W1DICT("STREET")_"&nbsp;" D INP("STREET",200,3,$$^%W1DIR)
 D TD W "&nbsp;"_$$^%W1DICT("HOME")_"&nbsp;" D INP("HOME",30,15,"LTR")
 D TD W "&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("FLAT")_"&nbsp;" D INP("FLAT",30,14,"LTR")
 D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"&nbsp;" D INP("ENTRANCE",30,16,$$^%W1DIR)
 W "</tr>",!
 W "</table>",!
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"&nbsp;&nbsp;" D INP("FLOOR",30,13,$$^%W1DIR)
 D TD W "&nbsp;"_$$^%W1DICT("CITY")_"&nbsp;&nbsp;" D INP("CITY",120,31,$$^%W1DIR)
 D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"&nbsp;&nbsp;" D INP("COMMENT",300,7,$$^%W1DIR)
 W "<td dir=""LTR"" align=""center"" >"
 D ^%W1DAT("DAT",+$H,$$^%W1DICT("TODATE"))
 W "</td>",!
 W "<td dir=""LTR"" align=""center"" >"
 D TIME^%W1DAT("SHAA",$$^W3TIME($H),$$^%W1DICT("TOTIME"))
 W "</td>",!
 I $G(PRM)'="VW" D
 .W "<td style=""color:green"">"
 .D SUBMIT^W3VLDHD
 .W "</td>",!
 W "</tr>",!
 W "</table>",!
 W "</form>",!
 Q
TD ;
 W "<td>",!
 Q
INP(RKV,WD,NOM,DIR) ;
 I $G(PRM)="IN" W "<input type=""text"" style=""width:"_WD_""" dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""" value="""_$$RKV(NOM)_""""
 I $G(PRM)="IN" W " onFocus=""clearMenu()"" >"
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(NOM)
 ;;I $G(PRM)="VW" W " onFocus=""ReadOnly('"_RKV_"')"""
 W "</td>",!
 Q
INPNM(RKV,WD,NOM,DIR) ;
 W "<input type=""text"" style=""background-color:white;width:"_WD_""" dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""" value="""_$$RKV(NOM)_""""
 I $G(PRM)="IN" W " onFocus=""clearMenu()"" "
 I $G(PRM)="VW" W " onFocus=""ReadOnly('"_RKV_"')"""
 W " >"
 W "</td>",!
 Q
RKV(NOM)
 I $$P(NOM)'="" Q $$P(NOM)
 Q "&nbsp;"
P(I)
 I $P($G(^TMPORD(JB)),"~",I)'="" Q $$H2U^%L1FRM($TR($P(^TMPORD(JB),"~",I),"?",""))
 Q ""
VW ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 W "<table width=70% dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D TD W "&nbsp;"_$$^%W1DICT("TEL")_"&nbsp;" D INP("NMB",100,1,"LTR")
 D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"&nbsp;&nbsp;" D INP("PELE",100,32,"LTR")
 D TD W "&nbsp;"_$$^%W1DICT("NAME")_"&nbsp;" D INP("NAME",160,2,$$^%W1DIR)
 W "</tr><tr>",!
 D TD W "&nbsp;"_$$^%W1DICT("STREET")_"&nbsp;" D INP("STREET",200,3,$$^%W1DIR)
 D TD W "&nbsp;"_$$^%W1DICT("HOME")_"&nbsp;" D INP("HOME",30,15,"LTR")
 D TD W "&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("FLAT")_"&nbsp;" D INP("FLAT",30,14,"LTR")
 D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"&nbsp;" D INP("ENTRANCE",30,16,$$^%W1DIR)
 D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"&nbsp;&nbsp;" D INP("FLOOR",30,13,$$^%W1DIR)
 W "</tr>",!
 W "</table>",!
 W "<table width=70% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D TD W "&nbsp;"_$$^%W1DICT("CITY")_"&nbsp;&nbsp;" D INP("CITY",120,31,$$^%W1DIR)
 D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"&nbsp;&nbsp;" D INP("COMMENT",300,7,$$^%W1DIR)
 W "<td dir=""LTR"" align=""center"" >"
 W $$^%W1DICT("TODATE")_" : &nbsp;<a>"_$$P(5)
 W "</td>",!
 W "<td dir=""LTR"" align=""center"" >"
 W $$^%W1DICT("TOTIME")_" : &nbsp; <a>"_$$P(6)
 W "</td>",!
 W "</tr>",!
 W "</table>",!
 w "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3ORDLK
W3ORDLK ; [ 13.06.07 12:11 ] [ 12.06.07 17:51 ] [
 N MC,I
 S MC="CODE~NAME!H~PSW~NMB~PELE~EMAIL~FAX~STREET!H~HOME~FLAT~ENTRANCE"
 S MC=MC_"~FLOOR~CITY!H~COMMENT!H~YOMH"
 S ^A("W3ORDLK","PRM")=$G(PRM)
 F I=1:1:$L(MC,"~") D
 .N FLD,RG,VL
 .S FLD=$P(MC,"~",I),RG=$P(FLD,"!",2),FLD=$P(FLD,"!")
 .S VL=$TR($P(PRM,"~",I),$C(160)_"?","")
 .I RG="H" S VL=$$INV^%L1FRM(VL)
 .S @FLD=VL
 Q:$G(CODE)=""
 I '$D(^LKH(CODE)) D  G PUT21
 .S DATPTH=$$^%L1DC($H,1) D PUT2^P1L(CODE,"DATPTH="_DATPTH)
PUT21 N RZD S RZD="*" Q:NAME=""  Q:CODE=""
 N ST S ST="LKH="_NAME_"<>KTV="_STREET_"<>TELB="_NMB_"<>DIRA="_FLAT
 S ST=ST_"<>KOMA="_FLOOR_"<>BAIT="_HOME_"<>CNISA="_ENTRANCE_"<>CMNT="_COMMENT
 S ST=ST_"<>IR="_CITY_"<>MIKUD="_$G(MIKUD)_"<>PELE="_$G(PELE)
 S ST=ST_"<>EMAIL="_EMAIL_"<>FAX="_FAX_"<>JOMH="_$G(YOMH)
 S ^A("W3ORDLK","ST")=ST
 ;
 D PUT2^P1L(CODE,ST)
 ;
 ;;W "<script>",!
 ;;W "  window.open(""w3ord.jsp?CODE="_CODE_""",""_parent"","""",true)",!
 ;;W "</script>",!
 Q
TEST(PRM) ;
 I $G(PRM)="" Q 0
 N CODE,PSW
 S CODE=$P(PRM,"~") I 'CODE Q 0
 S PSW=$P(PRM,"~",2)
 I $$PSW^P1L(CODE)'=PSW Q 0
 Q 1
 
 
 
 
 

W3ORDRG
W3ORDRG(PRM,CODE) ; [ 15.06.07 08:50 ] [ 13.06.07 19:13 ] [ 12.06.07 18:07 ]
 ;
 ;;W "<form onsubmit=""return ValidateRG()"" action=""w3ordlk.jsp"" >",!
 W "<div align=""center"">",!
 W "<table width=80% dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
 D CODE
 D NAME
 D PSW
 W "</tr>",!
 W "</table>"
 W "<br>",!
 W "</div>",!
 ;;W "<div style=""border:solid;width:80%;text-align:center"">",!
 W "<div align=""center"">",!
 W "<table style=""border:solid;border-style:groove"" width=80% border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>",!
 D NMB
 D PELE
 W "</tr><tr>",!
 D EMAIL
 D FAX
 W "</tr><tr>",!
 D STREET
 D HOME
 W "</tr>",!
 W "<tr>",!
 D FLAT
 D ENTRANCE
 W "</tr>",!
 W "<tr>",!
 D FLOOR
 D CITY
 W "</tr>",!
 W "<tr>",!
 D COMMENT,YOMH
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 W "<br>",!
 W "<div align=""center"">",!
 ;;D SUBMIT^W3VLDHD
 W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" onClick=""Submit()"" />",!
 W "<input type=""button"" value="""_$$^%W1DICT("CANCELCHANGE")_""" style=""color:red"" onClick=""Back2Psw()"" />",!
 W "</div>",!
 ;W "</form>",!
 Q
CODE D TD W "&nbsp;"_$$^%W1DICT("USERCODE")_"</td><td>" D INPC("CODE",100,"LTR")
 Q
PSW D TD W "&nbsp;"_$$^%W1DICT("PASSWORD")_"</td><td>" D INP("PSW",100,"LTR")
 Q
NMB D TD W "&nbsp;"_$$^%W1DICT("TEL")_"</td><td>&nbsp;&nbsp;" D INP("NMB",100,"LTR")
 Q
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td><td>&nbsp;" D INP("PELE",100,"LTR")
 Q
NAME D TD W "&nbsp;"_$$^%W1DICT("NAME")_"</td><td>&nbsp;" D INP("NAME",160,$$^%W1DIR)
 Q
STREET D TD W "&nbsp;"_$$^%W1DICT("STREET")_"</td><td>&nbsp;&nbsp" D INP("STREET",200,$$^%W1DIR)
 Q
HOME D TD W "&nbsp;"_$$^%W1DICT("HOME")_"</td><td>&nbsp;" D INP("HOME",30,"LTR")
 Q
FLAT D TD W "&nbsp;"_$$^%W1DICT("FLAT")_"</td><td>&nbsp;&nbsp;" D INP("FLAT",30,"LTR")
 Q
ENTRANCE D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"</td><td>&nbsp;" D INP("ENTRANCE",30,$$^%W1DIR)
 Q
FLOOR D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"</td><td>&nbsp;&nbsp;" D INP("FLOOR",30,$$^%W1DIR)
 Q
CITY D TD W "&nbsp;"_$$^%W1DICT("CITY")_"</td><td>&nbsp" D INP("CITY",120,$$^%W1DIR)
 Q
COMMENT D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"</td><td>&nbsp;&nbsp;" D INP("COMMENT",300,$$^%W1DIR)
 Q
EMAIL D TD W "&nbsp;"_$$^%W1DICT("EMAIL")_"</td><td>&nbsp;&nbsp;" D INP("EMAIL",400,"LTR")
 Q
FAX D TD W "&nbsp;"_$$^%W1DICT("FAX")_"</td><td>&nbsp;" D INP("FAX",100,"LTR")
 Q
YOMH D TD W "&nbsp;"_$$^%W1DICT("BIRTHDAY")_"</td><td>&nbsp;" D INP("YOMH",8,"D")
 Q
TD ;
 W "<td>",!
 Q
INP(RKV,WD,DIR) ;
 I $G(PRM)="IN",DIR'="D" W "<input type=""text"" style=""width:"_WD_""" dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""" value="""_$$RKV(RKV)_""""
 I $G(PRM)="IN",DIR="D" D
 .I '$G(CODE) D ^%W1DAT("YOMH","-","") Q
 .D ^%W1DAT("YOMH",$$RKV(RKV),"") Q
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(NOM)
 W "</td>",!
 Q
INPC(RKV,WD,DIR) ;
 I $G(PRM)="IN" W "<input type=""text"" style=""width:"_WD_""" dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""" onBlur=""CheckCode(CODE.value)"""
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(NOM)
 W "</td>",!
 Q
RKV(FLD)
 I $$P(FLD)'="" Q $$P(FLD)
 Q "&nbsp;"
P(FLD)
 I $G(CODE)="" Q ""
 I '$D(^LKH(CODE)) Q ""
 I FLD="CODE" Q $G(CODE)
 I FLD="NMB" Q $$TELB^P1L(CODE)
 I FLD="NAME" Q $$H2U^%L1FRM($$LKH^P1L(CODE))
 I FLD="PSW" Q $$PSW^P1L(CODE)
 I FLD="PELE" Q $$PELE^P1L(CODE)
 I FLD="STREET" Q $$H2U^%L1FRM($$KTV^P1L(CODE))
 I FLD="HOME" Q $$BAIT^P1L(CODE)
 I FLD="FLAT" Q $$DIRA^P1L(CODE)
 I FLD="ENTRANCE" Q $$H2U^%L1FRM($$CNISA^P1L(CODE))
 I FLD="FLOOR" Q $$H2U^%L1FRM($$KOMA^P1L(CODE))
 I FLD="CITY" Q $$H2U^%L1FRM($$IR^P1L(CODE))
 I FLD="COMMENT" Q $$H2U^%L1FRM($$CMNT^P1L(CODE))
 I FLD="EMAIL" Q $$EMAIL^P1L(CODE)
 I FLD="FAX" Q $$FAX^P1L(CODE)
 I FLD="YOMH" Q $$JOMH^P1L(CODE)
 Q ""
VW ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 W "<table width=100% dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D NMB
 D PELE
 D NAME
 W "</tr><tr>",!
 D STREET
 D HOME
 D FLAT
 D ENTRANCE
 D FLOOR
 W "</tr>",!
 W "</table>",!
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D CITY
 D COMMENT,YOMH
 D EMAIL
 W "</tr>",!
 W "</table>",!
 w "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3ORDVW
W3ORDVW(PC) ; [ 17.06.07 12:06 ] [ 09.06.07 14:19 ] [ 08.06.07 14:53 ]
 K ^TMPORD(JB,"BACK")
 W "<div align=""center"" >",!
 W "<table id=""TblHeadVw"" class=""hdvw"" width="""_$S(PC:"100%",1:"70%")_""" border=""1"">",!
 W "<tr><td dir="""_$$^%W1DIR_""">"_$$^%W1DICT("ORDER")_" "_JB_"</td></tr>",!
 W "</table>",!
 W "<form>",!
 D VW^W3ORDHD
 W "<br>",!
 W "<table width="""_$S(PC:"100%",1:"70%")_""" cellspacing=""0"" class=""vw"" border=""1"" dir="""_$$^%W1DIR_""" id=""TblOrdVw"">",!
 W "<th style=""width:50%"">"_$$^%W1DICT("ITEMNAME")_"</th>",!
 W "<th style=""width:16%"">"_$$^%W1DICT("PRICE")_"</th>",!
 W "<th style=""width:16%"">"_$$^%W1DICT("QUANT")_"</th>",!
 W "<th>"_$$^%W1DICT("SUM")_"</th>",!
 N I F I=1:1 Q:'$D(^TMPORD(JB,I))  D
 .N A S A=$G(^(I))
 .I $P(A,"~")=0 D
 ..W "<tr id=""LV0"_I_""">",!
 ..W "  <td>&nbsp;"_$$NAM(A)_"</td>",!
 ..W "  <td>&nbsp;"_$$MH(A)_"</td>",!
 ..W "  <td>&nbsp;"_$$QN(A)_"</td>",!
 ..W "  <td>&nbsp;"_$$SUM(A)_"</td>",!
 ..W "</tr>",!
 .I $P(A,"~")=1 D
 ..W "<tr style=""color:green"" id=""LV1"_I_""" >",!
 ..W "  <td>&nbsp;&nbsp;&nbsp;&nbsp;"_$$NAM(A)_"</td>",!
 ..W "  <td>&nbsp;"_$$MH(A)_"</td>",!
 ..W "  <td>&nbsp;"_$$QN(A)_"</td>",!
 ..W "  <td>&nbsp;"_$$SUM(A)_"</td>",!
 ..W "</tr>",!
 W "<tr><td></td></tr>"
 ;I '$G(PC) D
 W "<tr><td>&nbsp;</td><td><input type=""button"" value="""_$$^%W1DICT("UPDATE")_""" style=""width:100%;font-size:12pt;background-color:000088;color:yellow"" onClick=""Back2Ord()"" /></td>",!
 W "<td><input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" style=""width:100%;font-size:12pt;background-color:000088;color:yellow"" onClick=""SaveOrd()"" /></td>",!
 W "<td style=""font-size=16pt;background-color:white;color:red"">"_$$TOT_"</td>",!
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 W "<br>",!
 W "</form>",!
 Q
 ;
NAM(A) ;
 N NM
 S NM=$$H2U^%L1FRM($P(A,"~",3))
 I NM="" Q "&nbsp;"
 Q NM
 ;
MH(A) ;
 N MH
 S MH=$P(A,"~",4)
 I MH="" Q "&nbsp;"
 Q MH
 ;
QN(A) ;
 N QN
 S QN=$P(A,"~",5)
 I QN="" Q "&nbsp;"
 Q QN
 ;
SUM(A) Q $J($$QN(A)*$$MH(A),2,2)
 ;
TOT(STAM) ;
 N TOT S TOT=0
 N A,I F I=1:1 Q:'$D(^TMPORD(JB,I))  S A=$G(^(I)) D
 .S TOT=TOT+($P(A,"~",4)*$P(A,"~",5))
 Q $J(TOT,2,2)
 ;
NMTD(SH) ;
 Q "QN"_SH
NMTDI(SH) ;
 Q "QNID"_SH
TERM(STAM) ;
 N (JB)
 I '$D(^TMPORD(JB)) Q -1
 I $D(^TMPORD(JB))'=11 Q -2
 D ^P1IN
 S HZM="ycg",ER=0
 S %SCRN="P1HZ"
 ;
 N WB S WB="JB"_JB
 K ^THZ(WB,HZM),^THZ1(WB)
 I $D(^TMPORD(JB))'=11 S ER=-5 Q ER
 N A,B,C,I S A=^TMPORD(JB)
 S ^THZ(WB,HZM)=$TR($P(A,"~",1,30),"~","\")
 S $P(B,"\\",4)=$$INV^%L1FRM($P(A,"~",31)) ; IR
 S $P(B,"\\",7)=$P(A,"~",32) ; PELE
 S ^THZ(WB,HZM,"HR2")=B
 S I=0
 S N="" F  S N=$O(^TMPORD(JB,N)) Q:N=""  D
 .S C=$G(^(N))
 .I $P(C,"~")=0 D  Q
 ..S I=I+1
 ..S CD=$P(C,"~",2),NM=$P(C,"~",3)
 ..S MH=$P(C,"~",4),CM=$P(C,"~",5)
 ..S TSF=0,SUM=MH*CM
 ..S N1=N F  S N1=$O(^TMPORD(JB,N1)) Q:N1=""  Q:$P(^(N1),"~")=0  D
 ...S D=$G(^(N1))
 ...S TSF=TSF+($P(D,"~",4)*$P(D,"~",5))
 ..S ^THZ1(WB,I)=CD_"\\"_NM_"\"_MH_"\"_CM_"\"_TSF_"\"_(SUM+TSF)
 .I $P(C,"~")=1 D  Q
 ..S CD=$P(C,"~",2),NM=$P(C,"~",3)
 ..S MH=$P(C,"~",4),CM=$P(C,"~",5)
 ..S ^THZ1(WB,I,CD)=NM_"\"_MH_"\"_CM
 ;
 M ^TMPORDA(JB)=^TMPORD(JB)
 K ^TMPORD(JB)
 S %L1SCREF("N")=1
 S %L1SCREF("S")=^THZ(WB,HZM)
 D GET^%L1SCREF
 S %L1SCREF("N")=4
 S %L1SCREF("S")=^THZ(WB,HZM,"HR2")
 D GET^%L1SCREF
 ;
 S P1HZIMP="WEB" N %L3MYDVN S %L3MYDVN=WB
 D PUT^P1HZ S HZM=HZMS I 'HZM S ER=-6 Q ER
 S ^HZLINK(HZM)=JB_"\\\"_$ZD($H,"DD/MM/YEAR 24:60")
 S ^HZLINKI(JB)=HZM_"\"_$H
 S (GLBV,GLBV1)="^P1HZ(HZM)"
 I '$D(^THZ(WB,"NOPC")) D ^P3HZM(HZM)
 Q HZM
ZPRN ;
 N TXT
 S TXT=$G(^W1DICT("PRINT",$$^%W1LNG))_" ?"
 I $$^%W1LNG="E" W TXT Q
 I $$^%W1LNG="H" D  Q
 .S TXT=$$INV^%L1FRM(TXT)
 .W $$^%W1TXTJS(TXT)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3SIDKVZ
W3SIDKVZ ; [ 29.04.07 12:38 ] [ 26.04.07 07:01 ] [ 22.04.07 10:54 ] [
 N N,N1,I S I=0
 I $D(^W3KVZSID)>9 D  Q
 .N NP,KV,MMM S NP="",I=0 F  S NP=$O(^W3KVZSID(NP)) Q:NP=""  D
 ..S KV=$G(^(NP)) Q:KV=""
 ..S I=I+1,^TMPTF(JB,1,I)=$$HBR^%L1FRM($G(^PARSUG(KV)),20)_" "_$J(KV,LCOD)
 ..S MMM(KV)=""
 .S N="" F  S N=$O(@KVZ) Q:N=""  D
 ..S I=$O(^TMPTF(JB,1,99999),-1)+1
 ..S ^TMPTF(JB,1,I)=$$HBR^%L1FRM($G(^PARSUG(N)),20)_" "_$J(N,LCOD)
 ;
 I $G(^P1PRM("HFNUM")) D  Q  ; SEDER NUMERI
 .S N="" F  S N=$O(@KVZ) Q:N=""  S I=I+1,^TMPTF(JB,1,I)=$$HBR^%L1FRM($G(^PARSUG(N)),20)_" "_$J(N,LCOD)
 ;
 I KVZ["^PARCAT" D INV("^PARCAT(JB)","^PARSUG") G ES ; -- SEDER A-B
 I KVZ'["^P1TFRM" D INV($P(KVZ,"("),"^PARSUG") G ES
 I KVZ["^P1TFRM" D INV("^W3TFRM(JB)","^PARSUG")
ES S N="" F  S N=$O(^TMPTF1(JB,N)) Q:N=""  S N1=$G(^(N)) I N1 S I=I+1,^TMPTF(JB,1,I)=$$HBR^%L1FRM($G(^PARSUG(N1)),20)_" "_$J(N1,LCOD)
 K ^TMPTF1(JB)
 Q
INV(KVZ,GL) ;
 K ^TMPTF1(JB)
 N N1,N2,IND S N1="" F  S N1=$O(@KVZ@(N1)) Q:N1=""  D
 .S N2=N1 I KVZ["W3TFR",GL="^PAR" S N2=$P($G(^(N1)),"\")
 .I $L(N2),'$G(^P1PRM("TSF")),GL="^PAR",$D(^P1EZTI(N2))!$D(^P1EZAI(N2))!$D(^P1EZ(N2))!$D(^P1EZK(N2))!$D(^P1EZRI(N2))!$D(^P1SETAI(N2)),'$$MH^P1P(N2) Q
 .I $L(N2),GL="^PAR",$D(^PRTNO(N2)) Q
 .N NM S NM=$P($G(@GL@(N2)),"**"),NM=$E(NM,$L(NM)-9,255)
 .S IND=$$INV^%L1FRM($TR(NM," ",""))
 .S IND=IND_$J("",10-$L(IND))_N2
 .S ^TMPTF1(JB,IND)=N2
 Q
 
 
 
 

W3TIME
W3TIME(H) ; [ 08.05.07 15:21 ] [
 N TM S TM=$P(H,",")_","_($P(H,",",2)+($G(^P1PRM("TIMEHZ"))*60))
 Q TM

W3VLDHD
W3VLDHD ; [ 17.06.07 11:18 ] [ 12.06.07 15:25 ] [ 06.06.07 12:59 ]
 D ^%W2MSG
 W "function ValidateHD()",!
 W "{ var a ",!
 F I="NMB","PELE","NAME","STREET","CITY","HOME","FLOOR","ENTRANCE","COMMENT" D
 .W "a=document.getElementById("""_I_""").value",!
 .W "var "_I_"=a",!
 .W "if ("_I_".charCodeAt(0) == 160 )"
 .W " {",!
 .W "    "_I_"="_I_".substr(1)",!
 .W " }",!
 .;;W "alert('"_I_"='+"_I_"+' LENGTH='+"_I_".length+' CHR='+"_I_".charCodeAt(0))",!
 ;
 W "if (NMB.length<7)",!
 W " {",!
 ;
 D BDIKA("PHONE",7)
 W " }",!
 W "if (PELE.length<10 && PELE.length>1) ",!
 W " {",!
 D BDIKA("PELE",10)
 W " }",!
 W "if (NAME.length<2)",!
 W " {",!
 D BDIKA("NAME",2)
 W " }",!
 W "if (STREET.length<4)",!
 W " {",!
 D BDIKA("STREET",4)
 W " }",!
 W "if (HOME.length<1)",!
 W " {",!
 D BDIKA("HOME",1)
 W " }",!
 W "if (CITY.length<3)",!
 W " {",!
 D BDIKA("CITY",3)
 W " }",!
 W "var trm=parent.ord.document.getElementById(""TERM"")",!
 W "trm.style.visibility=""visible""",!
 W "return true",!
 W "}",!
 Q
SUBMIT ;
 W "<input type=""submit"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" />",!
 Q
BDIKA(FLD,LEN)
 N PRM,MSG S PRM=$G(^W1DICT(FLD,$$^%W1LNG))_";"_LEN
 S MSG=$$^%W1DICT("MINLENGTH",PRM)
 W "  PopMsg('"_MSG_"')",!
 W "   return false",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

W3VLDRG
W3VLDRG ; [ 12.06.07 16:17 ] [ 06.06.07 12:59 ] [ 27.05.07 08:51 ]
 W "function ValidateRG()",!
 W "{ var a ",!
 F I="CODE","PSW","EMAIL","FAX" D
 .W "a=document.getElementById("""_I_""").value",!
 .W "var "_I_"=a",!
 .W "if ("_I_".charCodeAt(0) == 160 )"
 .W " {",!
 .W "    "_I_"="_I_".substr(1)",!
 .W " }",!
 .;;W "alert('"_I_"='+"_I_"+' LENGTH='+"_I_".length+' CHR='+"_I_".charCodeAt(0))",!
 ;
 W "if (CODE.length<4)",!
 W " {",!
 D BDIKA("USERCODE",4)
 W " }",!
 ;
 W "if (PSW.length<4)",!
 W " {",!
 D BDIKA("PASSWORD",4)
 W " }",!
 ;
 W " if (ValidateHD() == false) { return false }",!
 ;
 W "return true",!
 W "}",!
 Q
SUBMIT ;
 W "<input type=""submit"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" />",!
 Q
BDIKA(FLD,LEN)
 N PRM,MSG S PRM=$G(^W1DICT(FLD,$$^%W1LNG))_";"_LEN
 S MSG=$$^%W1DICT("MINLENGTH",PRM)
 W "  PopMsg('"_MSG_"')",!
 W "   return false",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

WORK
WORK ; [ 03.06.05  8:56 AM ] [
 ; Z0-1 ;
 I $G(^P1PRM("CIBUS")),$P($H,",",2)<(17*3600),$P($H,",",2)>(12*3600) S %GETIN=4
 ; Z01
Z01 .S %GET="{}ESC{}d`ivi "_$S($D(^P1HZ(HZM,"CIB")):"{}F7{} oecren,",1:"")
 ;
 .I %S=7,'$D(^P1HZ(HZM,"CIB")) W *7 G Z01
 .I %S=7,$D(^P1HZ(HZM,"CIB")) D  D A^%L1SC,V G Z01
 ..N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,HZM) D ^%L1C
 ..K ^TMPCB($P)
 ..M ^TMPCB($P)=^P1HZ(HZM,"CIB")
 ..S %SCRN="P1CIBML"
 ..F NM="TSHCB","SHULCB","ITRACB","SHULT" D SUM^%L3MBG2(NM,"S"_NM,1)
 ..S %SC("VIEW")=1 D A^%L1SC
 ; ZT+1
 S %GET=%GET_$S($G(^P1PRM("MOADL","CIBUS")):"{}F7{} oecren ,",1:"")
 ; MZ-2
 G MZ:SUGT=1,CH:SUGT=2,CA:SUGT=3,ASR:SUGT=4&$G(^P1PRM("LKH")),TL:SUGT=5&($G(^P1PRM("TL"))),HNH:SUGT=6&('$G(^P1PRM("HNH"))!(HZSCR="P1HZ")),MLCIB:$G(^P1PRM("MOADL","CIBUS")),ZT ;*** LEV
 ; GETV-1
MLCIB I '$$^P1SSM(2) G Z
 D ^P1CIBML(RZN) D V G BG0
 D V I RZN<0.03,RZN>-.03 G P
 G Z
 ; P0
 I LKHN=$G(^P1PRM("CIBUS")) G P01
 ;P01+1
 .I $G(^P1PRM("CIBUS")) S YES=1 Q
 ; TLUSH-2
 I $G(^P1PRM("CIBUS")),$G(ASR),$G(LKHN),LKHN=^P1PRM("CIBUS") G ASR
 ; ASRL
 I LKHN=$G(^P1PRM("CIBUS")),$D(AS) D  D A^%L1SC Q:$D(%SC("ST"))  G ASRL1
 .K %SC("ST")
 .F  S %GET=": {}F3{} - gewl cew mr , {}F2{} - dxag qihxk , {}F1{} - qeaiq qihxk mr dwica " D N^%L1GET S:$E(%TO)="F" %S=$E(%TO,2,3) Q:123[%S&($L(%S)<2)
 .I %S=""!(%TO="END") S %SC("ST")=1 Q
 .D
 ..S CIBVT=%S
 ..I CIBVT=1 S RES=$$^E1PAYC(ASRL) Q
 ..I CIBVT=2 S RES=$$^E1PAYCC(ASRL) Q
 ..I CIBVT=3 S RES=$$^E1PAYK(ASRL) Q
 .I RES S %SAY=" "_$P(RES,"*")_" d`iby " X %XMSGV(1) S %SC("ST")=1 Q
 .S ASR=$P(RES,"*",2)
 .I ASR>0,ASRL<0 S %GET=" ! "_$P(RES,"*",3)_" dpnfd qeaiqa wecal `p .oekp rvea `l lehia" D N^%L1GET S %SC("ST")=1 Q
 .S ASRL=ASR+$G(LKHNH)
 .S CIBCARD=$P(RES,"*",4),CIBCID=$P(RES,"*",5),CIBUID=$P(RES,"*",6),CIBUIC=$P(RES,"*",7)
 .S HZMLK=$P(RES,"*",3)
 .S %GET=" <ENTER> ugl .dglvda drvea dwqr " D N^%L1GET
 D ^P1HNHC11
 ; LKHN0
 I $G(^P1PRM("CIBUS")) S %SAY=" <F2> - qeaiq inelyz zbvd ,<F1> uegll `p ""qeaiq"" gewl lr zxibql ++23,72,HH,I" X %XMSG
 ; LKHN+2
 I %OLDTO="F1",$G(^P1PRM("CIBUS")) S LKHN=^P1PRM("CIBUS"),%OLDTO=""
 I %OLDTO="F2",$G(^P1PRM("CIBUS")) D ^%L1CALL("P1HZGC",%SCRN,"") S %SC("ST")=1 Q
 ;



