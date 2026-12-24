W4HZORD(TXT) ; [ 10.12.26 10:22 ] [ 14.09.26 10:26 ] [ 11.09.26 17:23 ] 
 N (JB,%ARG,TXT,BACK,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$D(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:'$G(JB)
 S MSD=$$GET^%W1PRM("MSD")
 S NMB=$$GET^%W1PRM("NMB")
 ;
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 ;
 I '$$CHNORD D KILL^%W1PRM("CHNORD1")
 I '$$CHNORD^W4PRM D KILL^%W1PRM("CHNORD"),KILL^%W1PRM("CHNORD1")
 ;
 I $G(%ARG("CHNORD"))?1N D
 .D PUT^%W1PRM("CHNORD",%ARG("CHNORD"))
 ;
 S COLSPAN=$S($$ZAG:5,$$^W4AIN:6,$$CONDORD(NMB):7,$$PRMANA1&'$$^W4SMALL:8,1:7)
 ;
 D PUT^%W3DEB("W4HZORD","TXT=TXT & MSD=MSD & %ARG=[%ARG")
 ;
 N W3HZORD S W3HZORD=""
 ;
 I '$$ZAG S ^[$$^W3MAIN]devpi($$^W4MYDVN)=JB
 I $$ZAG D INIT^W4ZAG
 ;
 K TXT
 ;
 S CUR=0
 D TMPORD
 D TMPORD1 K @TMPORD1
 ;
 D PUT^%W1PRM("SHOWORD",1)
 ;
VIEW ;
 D NOSELECT^%W1JS
 S FIRSTADD=-1,OPENADD=$$OPENADD^W4PRM ; WAS 0
 I $$ZAG S OPENADD=1
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 ;
 I HZM>0,$$VVMSK^W4PRM,$$GETP^%W1PRM("CLRORD")=HZM,$$^W4HZMH(HZM) D
 .N N S N="" F  S N=$O(@$$^W4TMPORD@(N)) Q:N=""  K ^(N)
 .S $P(@$$^W4TMPORD,"~",11)=0
 ;
 D KILL^%W1PRM("CLRORD")
 ;
 N TSHL S TSHL=$$TSHL^W4HZMST(HZM)
 ;
 W "<div id=""DivOrd"" align=""center"" ",!
 W ">"
 ;
 ;;W "<br><br>",!
 ;
 I $$ZAG,$G(%ARG("JBFROM")) S JB=$G(%ARG("JBFROM")) ; ***
 ;
 I $$AIN D
 .N STPAR0 S STPAR0=$$^W4RSTPAR
 .D AINMAIN(+$$QNV(STPAR0))
 ;
 I $$DELMAINAI D
 .N SH,QNDEL,MLZ
 .S MLZ=$$GETP^%W1PRM("MLZR")
 .S MN=$$^W4WHOSBM
 .S SH=$$DELMAINAI
 .S QNDEL=$$ITRAST^W3HZMST(JB,SH)
 .D DELNOMOD(SH,QNDEL,MLZ,MN)
 .D KILL^%W1PRM("DELMAINAI")
 ;
HDORD
 I '$$AIN D ^W4HZORHD(HZM) ; --> COLSPAN
 ;
 F J=1:1:$G(W4HZORHDSM) D
 .W "<br><br>",!
 ;
 S BGC="#eaeaea"
 ;
 S WDTBL=100
 I $$1024^W4WDSCR,$$^W4TABLET'=2 S WDTBL=100
 I $$ZAG S WDTBL=98
 ;
 I $G(%ARG("HZMSK")) D
 .N HZMSK S HZMSK=$G(%ARG("HZMSK"))
 .N %ARG
 .W "<p dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(20)_""" >",! 
 . W $$^%W1DICT("WEIGHTORDER",HZMSK)
 .W $$NBSP^%L1FRM(3)
 .D ^W4BCK
 .W "</p>",!
 ;
 ;
 W "<table id=""TblOrd"" border=0 "
   W " width="""_WDTBL_"%"" class=""bgtblord"" "
   I $$^W4TABLET=2 W $$INV^%W1ALIGN
   W " style="""
    W "left:"_($$LEFT^W4HZORHD-1)_";"
    ;;I '$$^W4SMALL W "table-layout:fixed;"
    W "background-color:"_BGC_";"
    W $$RAD^W3CSM_";"
    W $$BOXSHADOW^W3CSM("0px",$$KF(6)_"px",".4")
    W "border:grey "_$$KF(1)_"px solid"
   W """ "
   W " cellspacing=""0"""
   W " dir="""_$$^%W1DIR_""" "
 W ">",!
  ;
  D TRTH(1); -- <tr><th> ...
  ;
 S FLA=0,FLED=0,PRT=""
 ;
 D SETOP
 ;
 S IDMAIN="",AHST="",NOTSFMVC=""
 D MN^W4MANA
 N I,IO,CMST,HNST,HNST1 S (HNST,HNST1,CMST)=""
 ;
 S CURLN=$$GETP^%W1PRM("CURLN")
 N TSHL S TSHL=$$TSHL^W3HZMST(JB)
 N W4AIN S W4AIN=$$^W4AIN
 N QN0,CD0 S (QN0,CD0)=""
 ;
 N RESMVC S RESMVC=$$MVC3
 ;
 K MHVAR
 M MHVAR=^|$$^W3MAIN|TMPORD0(JB)
 K ^|$$^W3MAIN|TMPORD0(JB) ; ***
 ;;I $D(MHVAR) ZWR MHVAR
 ;
 S I="" F  S I=$O(@TMPORD@(I))  Q:I=""  I I?1N.N D  D FIRE(I,COLSPAN)
 .N A S A=$G(^(I))
 .N CD S CD=$$CD(A)
 .S $P(@TMPORD@(I),"~",10)=I
 .
 .I $$LV(A)=0 D  ; --------------------------  ITEMS
 ..S FLA=0,FLED=0,ITRA0=$$ITRAST^W3HZMST(JB,I),QN21=""
 ..S (CMST,HNST,HNST1)=""
 ..S FIRSTADD=-1
 ..S OPENADD=$$OPENADD(I) I $$ZAG S OPENADD=1
 ..I $$EDITLINE(I) S FLED=1
 ..I $$QNV(A)<0&(TSHL'<0!W4AIN),$$^W4BIT(I,TMPORD) Q
 ..D SENDED(I,COLSPAN) ; -- SENDED2PRINT
 ..
 ..S BGC=$$BGCOLOR(I)
 ..
 ..W $$TRLV0(I_"^"_A)
 ..
 ..S PRT=CD,IDMAIN="LV0"_I
 ..N MRG S MRG=$$MRG^W3HZMST(JB,I)
 ..S QN0=$$QNR^W3HZMST(JB,I)
 ..S CD0=$$CDST^W3HZMST(JB,I)
 ..
 ..I '$$ZAG(NMB) D TDCD ; --- CODE
 ..
 ..D TDNAME
 ..
 ..I $$CDSRV(A),$$CDSRV(A)'=12,$$QNV(A)>0 G ETR ; -- IF SERVIS CODE VIEW NAME ONLY
 ..
 ..D TDQN
 ..
 ..D TDMH
 ..
 ..S HNST=$J($$HNST^W3HZMST(JB,I),$$DR,$$DR),AHST=HNST
 ..S NOTSFMVC=$P($G(@$$^W3TMPORD@(JB,I)),"~",8)
 ..I '$$^W4POSMSK(NMB),'$$^W4AIN,'$$NODISCST D TDDISC
 ..
 ..I '$$CONDORD(NMB) D  ; -------------- GLIST
 ...D TDGLIST(0,I)
 ..
 ..I '$$CONDORD(NMB)!$$^W4AIN,$$PRMANA1 D TDMANA
 ..;;I '$$SUPER^W3PRM,$$PRMANA1 D TDMANA
 ..
 ..I $$CONDORD(NMB),'$$^W4AIN D TDSUM ;
 ..
 ..I '$$ZAG D TDIMG
 ..
ETR ..W "</tr>",!
 ..
 ..
 ..I 'OPENADD D  Q
 ...N I1 S I1=I+1
 ...I $$CDCI(I1) D TRCMNT ; --- COMMENT
 ...Q:'$$HASADD(I)
 ...D TRADD
 .
 .
 .I $$LV(A) D  ; -------------- ADDITIONS ---------
 ..N MHT
 ..
 ..I $G(ITRA0)<0 Q
 ..
 ..I $$QN1($$QN(A))<0 Q
 ..I $$QN1^W3HZMST(JB,I)<0 Q
 ..
 ..I 'OPENADD Q
 ..I FIRSTADD=-1 S FIRSTADD=1
 ..
 ..I $$CDA(A) D
 ...S FLA=1
 ...I $$GET^%W1PRM("SHID4")=("LV1"_I) S FLED=2
 ..
 ..W "<tr style=""color:"_$$COLORADD^W4CSS($$LV(A))
 .. D BGC1(I)
 .. W """ height="""_$$KF(40)_"px"" id="""_$S($$CDC(A):"CM1",1:"LV1")_I_""""
 ..W " >",!
 ..
 ..I '$$ZAG(NMB) D TDTCD
 ..D TDTNAME
 ..D TDTQN
 ..D TDTMH
 ..
 ..S HNST1=$J($$HNST^W3HZMST(JB,I),$$DR,$$DR)
 ..I '$$^W4POSMSK(NMB),'$$^W4AIN,'$$NODISCST D DISCCMST(MHT)
 ..
 ..I '$$CONDORD(NMB) D
 ...D TDGLIST(1,I)
 ..
 ..I '$$SUPER^W3PRM,'$$CONDORD(NMB)!$$^W4AIN,$$PRMANA1 D TDTMANA
 ..
 ..I $$CONDORD(NMB),'$$^W4AIN D TDSUM
 ..
 ..I '$$ZAG D TDTIMG
 ..
 ..W "</tr>",!
 ;
 D SENDED(99999,COLSPAN)
 ;
 I $G(%ARG("HZMH")),'$D(@TMPORD@(1)),'$$^W4SMALL,'$$AIN D
 .D INIT^W3PRCOFR(JB)
 ;
 ;
 I '$O(@TMPORD@(99999),-1),'$$^W4SMALL,'$$AIN,'$$ZAG,'$$^W6 D  ; -- TABLE HISTORY
 . W "<tr><td colspan=""8"">"
 .  W "<input type=""button"" "
 .  W "style=""height:"_$$KF(50)_"px;width:100%;text-align:center;color:darkred;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";cursor:pointer"" "
 .  W "value="""_$$^W4DICTHS($$GETP^%W1PRM("NMB"))_""" "
 .  W $$^W4TOUCH_"=""TableHistory()"" >"
 . W "</td></tr>",!
 ;
 I $$^W4TABLET'=2,$$VL^W4SMALL'=2 W "</table>",!
 ;
 W "</div>",!
 ;
 D SCROLLDOWN
 ;
 I $$ZAG S JB=$G(%ARG("JB")) ; ***
 ;
 Q
 ;
 ;
MVC3() ; 
 N (JB,%ARG)
 N GL S GL=$$^W4GL("W4MVC3")
 I $D(@GL)<10 Q 0
 N HZM S HZM=$$GETP^%W1PRM("HZM") 
 ;
 I HZM>0,$$CLOSE^W4HZMST(HZM) Q 0
 I HZM>0,$$^W4HZMH(HZM) Q 0
 I HZM>0,$$DEL^W4DEL(HZM) Q 0
 I HZM>0,$$^W4PIZUL(HZM) Q 0
 ;
 S MVC=3 D PUT^%W1PRM("MVC",MVC)
 ;
 S OK=0
 N N,SET S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .I '$$USVIB^W4SALE(N,MVC) Q
 .S A=$G(@GL@(N,1))
 .S SET2=$$GET^W4SALE("SET2",A,MVC) I SET2="" Q
 .S PRC=$$GET^W4SALE("PRC",A,MVC) I PRC'<0,PRC'["=" Q
 .N GLSET S GLSET=$$^W4GL("P1SETM")
 .N CDSET S CDSET=$O(@GLSET@(SET2,"")) I 'CDSET Q
 .I $O(@GLSET@(SET2,CDSET))'="" Q
 .N IND S IND=N_"-"_CDSET_";"
 .N RES S RES=$$ADDMVC^W4SALE(IND) I RES S OK=1
 ;
 Q OK
 ;
 ;
ZAG(STAM) ;
 Q $$^W4ZAG
 ;
KF(NUM) ;
 Q $$^W4KF(NUM)
 ;
DR(STAM) ;
 Q 2
 I $G(@$$^W4PRM@("ORDDR2")) Q 2
 Q 1
 ;
TRLV0(PRM) ;
 N I,A
 S I=$P(PRM,"^")
 S A=$P(PRM,"^",2)
 ;
 N BGC S BGC=$$BGCOLOR(I)
 N HG S HG=$$KF(40)
 N ST
 S ST="<tr id=""LV0"_I_""" "
 I I'=+$$GETP^%W1PRM("TOAI") S ST=ST_" class="""_$S($$NOMOD(I):"wasprinted",1:"forecolor")_""" "
 S ST=ST_" style=""height:"_HG_"px"
 I $$HZMSKONL^W4MENU S ST=ST_";font-size:"_$$^W3FSZ(16)
 N CLRBG S CLRBG=BGC
 I I=+$$GETP^%W1PRM("TOAI") S CLRBG="yellow"
 I $$TOAICD^W4PRM,$$TOAICD^W4PRM=$$CD(A) S CLRBG="lightblue"
 I $$CDSRV(A),$$QNV(A)>0 S CLRBG="lightblue"
 K PRMVL
 I $D(@$$^W4TMPORD@(I,"MVL")) D
 .S CLRBG=$$BGCMVL
 .K @$$^W4TMPORD@(I,"MVL")
 .S PRMVL=""
 ; 
TRLV01 S ST=ST_"; background-color:"_CLRBG
 I $$CHNORD,'$$NOMOD^W3HZMST(JB,I) D
 .S ST=ST_";cursor:pointer"
 S ST=ST_""""
 ;
 I $$CHNORD,'$$NOMOD^W3HZMST(JB,I) D
 .S ST=ST_" "_$$^W4TOUCH_"=""ClickChnLine('"_I_"')"" "
 S ST=ST_">"
TRLV0E Q ST
 ;
 ;
IFMRG(I) ;
 Q 1
 ;
AINMAIN(QN) ;
 N STPAR0,CD S STPAR0=$$^W4RSTPAR
 S OPENADD=1
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr><td class=""sheetheader"" style=""border:solid 2px brown"" >"
  S CD=$$CD(STPAR0)
  W "&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(CD))_"&nbsp;"
  W "</td>",!
  W "<td>&nbsp;</td>"
  W "<td class=""hdaiqnb"">"
  W $$^%W1DICT("QUANTITY")_"&nbsp;"
  W " <span id=""qnpar0"" style=""color:green"">"_QN_"</span>"
  W "</td>"
  ;
  W "<td class=""hdaiqnb"">&nbsp;"
  W $$^%W1DICT("PRICE")_"&nbsp;"
  I $G(NMB) S PRMHNMB=NMB
  S MH=$$MH^W4P(CD)
  W " <span id=""mhpar0"" style=""color:green"">"_$J(MH,$$DR,$$DR)_"</span>"
  W "</td>",!
  D
  .W "<td class=""hdaiqnb"">&nbsp;"
  .W $$^%W1DICT("TOTAL")_"&nbsp;"
  .W " <span id=""totpar0"" style=""color:green"">"_$J(QN*MH,$$DR,$$DR)_"</span>"
  .W "</td>",!
AINMAINE ;
 W "</tr>",!
 W "</table>",!
 W "<br>",!
 Q
 ;
TRTH(VSBL) ;
 D TRTH^W4HZORHD(VSBL)
 Q
 ;
SETOP ;--------------------- SET TMPOP --------------------
 D TMPOP
 N N S N="" F  S N=$O(@TMPOP@(N)) Q:N=""  I N,N>$$LASTI0^W3HZMST(JB) K @TMPOP@(N)
 ;
 N I S I="" F  S I=$O(@TMPORD@(I))  Q:I=""  I I?1N.N D
 .I $$LVI(I)=0,I=$$LASTI0^W3HZMST(JB),'$$NOMOD(I) S @TMPOP@(I)=9 Q
 .I $$LVI(I)=0,I<$$LASTI0^W3HZMST(JB),$$OPENADD(I)=9 S @TMPOP@(I)=0 Q
 .I $$LVI(I)=0,'$D(@TMPOP@(I)) S @TMPOP@(I)=0
 Q
 ;
VWCD(CD) ;
 N CD1 S CD1=$G(CD)
 I $L(CD1)>4 D
 .N LCD S LCD=$L(CD1)
 .N FSZ S FSZ=$S(LCD=5:10,LCD=6:8,1:7)
 .S CD1="<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(FSZ)_""">"_CD1_"</span>"
 Q CD1
 ;
 ;
TDCD ;
 W "  <td style=""text-align:center"" "
 N CD S CD=$$CD(A)
 N CD1 S CD1=$$SMB^W4BLNMVC(CD)_CD
 N VL,VL0 S VL0=$$VWCD(CD1),VL=VL0
 ;
 I $$CDSRV(A) G TDCDE
 ;
 I $$CDA(A) S VL="&nbsp;" G TDCDE
 ;
 I 'MRG,'$$EDIT,'$$NOIMG,'$$OTH,'$$CHNORD,'$$NOMOD(I),'$$PREZAT(A),'$$MSK^W4P($$CD(A)) D
 .S VL="<span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(16)_";font-weight:bold"
 .D
 ..I $$CDMVC3(CD)!$$CDMVC4(CD)!$$USMVC5(CD) S VL=VL_""">"_$$H2U^%L1FRM("n") Q
 ..S VL=VL_";cursor:pointer""> -"
 .S VL=VL_"</span><br>"_VL0
 .Q:$$CDMVC3(CD)!$$CDMVC4(CD)!$$USMVC5(CD)
 .W " "_$$^W4TOUCH_"=""Plus('"_$$QNTDI(I)_"',-1)"""
 ;
TDCDE ;
 W " >"_VL_"</td>",!
 Q
 ;
 ;
TDINS(PRM)
 N I,A,ZAG
 ;;S ^AA("W4HZORD-TDINS","PRM")=PRM
 S I=$P(PRM,"^")
 S ZAG=$P(PRM,"^",2)
 S %ARG("ZAG")=ZAG
 S A=$P(PRM,"^",3,200)
 N NMB S NMB=$$GET^%W1PRM("NMB")
 ;
 N CD S CD=$$CD(A)
 N CD1 S CD1=$$SMB^W4BLNMVC(CD)_CD
 N VL S VL=$$VWCD(CD1)
 ;
 I ZAG S ST="" G TDINS2
 ;
 S ST="<td style=""text-align:center"" "
 ;
 I $$CDSRV(A) G TDINS1
 ;
 I $$CDA(A) S VL="&nbsp;"
 ;
 I '$$CDA(A) D
 .I $$CDMVC3(CD)!$$CDMVC4(CD)!$$USMVC5(CD) S VL="<span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(16)_";font-weight:bold;cursor:pointer"">"_$$H2U^%L1FRM("n")_"</span><br>"_VL Q
 .S VL="<span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(16)_";font-weight:bold;cursor:pointer"">-</span><br>"_VL
 .S ST=ST_" "_$$^W4TOUCH_"=""Plus('"_$$QNTDI(I)_"',-1)"" "
 ;
TDINS1
 S ST=ST_">"_VL_"</td>"
 ;
TDINS2 ; 
 S ST=ST_$$TDNAMEST(A,I)
 ;
 I $$CDSRV(A),$$QNV(A)>0 G TDINSE
 ;
 S ST=ST_$$TDQNST(JB,A,I)
 S ST=ST_$$TDMHST(A,I)
 ;
 N HNST,AHST S HNST=$J($$HNST^W3HZMST(JB,I),$$DR,$$DR),AHST=HNST
 N NOTSFMVC
 S NOTSFMVC=$P($G(@$$^W3TMPORD@(JB,I)),"~",8)
 ;
 I '$$^W4SMALL,'$$^W4POSMSK(NMB),'$$NODISCST D
 .N TDDISCST S TDDISCST=$$TDDISCST(A,I)
 .S ST=ST_TDDISCST
 ;
 D MN^W4MANA
 I '$$CONDORD(NMB) D  ; -------------- DISCOUNT, GLIST , MANA
 .S ST=ST_$$TDGLISTST(0,A,I)
 ;
 I '$$CONDORD(NMB)!$$^W4AIN,$$PRMANA1 S ST=ST_$$TDMANAST(A,I)
 ;;I '$$SUPER^W3PRM,$$PRMANA1 S ST=ST_$$TDMANAST(A,I)
 ;
 I $$CONDORD(NMB),'$$^W4AIN S ST=ST_$$TDSUMST(JB,A,I)
 ;
 I 'ZAG S ST=ST_$$TDIMGST(JB,A,I)
TDINSE ;
 N A S A=I_"<>"_$$^W4GETSUM(JB,1)_"<>"_ST
 ;;S ^AA("W4HZORD-TDINS","A")=A
 Q A
 ;
 ;
TDNAME ;
 W $$TDNAMEST(A,I)
 Q
 ;
TDNAMEST(A,I)
 ;;S ^AA("W4HZORD-TDNAMEST","A")=A
 ;;S ^AA("W4HZORD-TDNAMEST","I")=I
 N ST S ST="  <td "
   I $$CDSRV(A),$$CDSRV(A)'=12,$$QNV(A)>0 S ST=ST_" colspan=""6"" "
   ;
   I '$$NOEDITMOD(I) D
   .I $$DD^W4EZA($$CD(A)),$$MANA^W4PRM=1,'$$^W4AIN Q
   .;;S ST=ST_" style="""_$$CMNTBORDER(I,$$BGCOLOR^W4CSS)_""" " ; -- 23/01/24 - STYLE
   ;
   I '$$ZAG,'$$^W4AIN,$$CUR(I) D
   .D KILL^%W1PRM("CURLN")
   .S ST=ST_" class=""cur"" style=""text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")_""" "
   ; 
   I $$CDA(A) S ST=ST_" class=""hdgr"" "
   ;
   S ST=ST_"><table width=""100%""><tr>"
   ;
   I '$$ZAG,$$DD^W4EZA($$CD(A)),'$$^W4AIN,$$^W4MULTY,'$$NOMAM^W4PRM D
   .I $$PAPJ^W4PRM,$$NOMOD(I) S ST=ST_"<td>&nbsp;</td>" Q  ; -- 25/11/25
   .S ST=ST_"<td><img src=""w4del20.png"" "
   .S ST=ST_"height="""_$$^W4KF(30)_"px"" " 
   .S ST=ST_"width="""_$$^W4KF(30)_"px"" " 
   .S ST=ST_"alt="""_$$^%W1DICT("DELETE")_""" "
   .I $$NOEDITMOD(I) S ST=ST_" "_$$^W4TOUCH_"=""DelRowOrd('LV0"_I_"','1')""> "
   .I '$$NOEDITMOD(I) S ST=ST_" "_$$^W4TOUCH_"=""DelYesNo('LV0"_I_"')"" >"
   .S ST=ST_"</td>"
   ;
   S ST=ST_"<td "
   I '$$NOEDITMOD(I) D
   .I $$DD^W4EZA($$CD(A)),$$MANA^W4PRM=1,'$$^W4AIN Q
   .S ST=ST_" "_$$^W4TOUCH_"=""Comment('LV0"_I_"')"""
   ;
   N FSZNM S FSZNM=12 I $$HZMSKONL^W4MENU S FSZNM=16
   S ST=ST_" style=""font-size:"_$$^W3FSZ(FSZNM)
   I $$1700^W4WDSCR S ST=ST_";font-weight:bold"
    I $$CDA(A) S ST=ST_";color:brown;font-weight:bold"
   S ST=ST_""">"
   S ST=ST_$$NAM(A)_"</td></tr></table>"
   ;
 S ST=ST_"  </td>"
 ;;S ^AA("W4HZORD-TDNAMEST","ST")=ST
 Q ST
 ;
CUR(I) ;
 N CURLN S CURLN=$$GETP^%W1PRM("CURLN")
 I $L(CURLN),CURLN=("LV0"_I) S WASCUR=1 Q 1
 ;;N LASTI0 S LASTI0=$$LASTI0^W3HZMST(JB) ; *** 23/01/24
 ;;I LASTI0=I,'$G(WASCUR) Q 1  ; -- 23/01/24
 Q 0
 ;
TDQN ;
 W $$TDQNST(JB,A,I)
 Q
 ;
 ;
TDQNST(JB,A,I) ;
 N ST
 S ST="  <td style=""width:15%;text-align:center;vertical-align:middle"" "
  I $$MULTYPOSSIBLE(I) D
  . S ST=ST_" "_$$^W4TOUCH_"=""MultyLine('LV0"_I_"')"" "
 S ST=ST_">"
 ;
 N MRG S MRG=$$MRG^W3HZMST(JB,I)
 I $$CDSRV(A)=12 S ST=ST_$$QN^W3HZMST(A) G TDQNE
 I $$CDA(A)!$$CDC(A)!$$CDSRV(A) S ST=ST_"&nbsp;" G TDQNE
 ;
 I $$MVC^W3HZMST(JB,I)["MVC"!$$USMVC5($$CD^W3HZMST(A)) D  G TDQNE
 .N VL S VL=$$QN^W3HZMST(A)
 .S ST=ST_"  <span dir=""LTR"" style=""font-size:"_$$^W3FSZ(14)_";color:"_$S(VL<0:"red",1:"black")_""">"_VL_"</span>"
 ;
 I 'MRG,'$$EDIT,'$$NOIMG,'$$OTH,'$$CHNORD,'$$CDA(A) D QNINP
 ;
 I MRG,'$$EDIT,'$$NOIMG,'$$OTH,'$$CHNORD,'$$CDA(A) D
 . S ST=ST_" <table dir=""LTR"" width=""100%"" height=""100%"" cellpadding=""0"" cellspacing=""0"" >"
 . N HG S HG=$$KF(30)
 . S ST=ST_"  <tr height="""_HG_"px""><td>" D QNINP S ST=ST_"</td></tr>"
 . S ST=ST_"  <tr><td"
 .   S ST=ST_" style=""background-color:white;color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(8)
 .   S ST=ST_";text-align:right"">"_+$$QNV(A)_"-"_MRG_"="_$G(ITRA0)_"</td></tr>"
 . S ST=ST_" </table>"
 ;
 I $$EDIT!$$NOIMG!$$OTH!$$CHNORD,'$$CDA(A) D
 .N VL S VL=$$ITRAST^W3HZMST(JB,I)
 .S ST=ST_"  <span dir=""LTR"" style=""font-size:"_$$^W3FSZ(14)_";color:"_$S(VL<0:"red",1:"black")_""">"_VL_"</span>"
 ;
TDQNE ;
 S ST=ST_"  </td>"
 Q ST
 ;
 ;
TDMH ;
 W $$TDMHST(A,I)
 Q
 ;
 ;
TDMHST(A,I) ;
 S MRG=$G(MRG)
 N VL S VL=$$MH(A)
 I VL<0 S VL="<span dir=""LTR"" style=""color:red"">"_VL_"</span>"
 N ST S ST="  <td style=""text-align:center"""
 ;
 I $$CDSRV(A)=12 G TDMHE
 I $$CDA(A)!$$CDC(A)!$$CDSRV(A),($$CDSRV(A)'=3) S VL="&nbsp;" G TDMHE
 ;
 I 'MRG,'$$EDIT,'$$NOIMG,'$$OTH,'$$CHNORD,'$$NOMOD(I),'$$PREZAT(A),'$$MSK^W4P($$CD(A)),'$$CDMVC3($$CD(A)),'$$CDMVC4($$CD(A)),'$$USMVC5(CD) D
 .S ST=ST_" "_$$^W4TOUCH_"=""Plus('"_$$QNTDI(I)_"',1)"""
 .S VL="<span style=""color:green;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";cursor:pointer"">+</span><br>"_VL
 ;
 I '$$AIN,'MRG,'$$EDIT,'$$NOIMG,'$$OTH,'$$CHNORD,$$NOMOD(I),'$$PREZAT(A),$$CD(A),'$$CDSRV(A) D
 .I $$SUPER^W3PRM!$$TAW^W4PRM Q
 .S ST=ST_" "_$$^W4TOUCH_"=""Associate('"_I_"')"""
 .S VL=VL_"<br><span style=""font-size:"_$$^W3FSZ(7)_";color:green"">"_$$^%W1DICT("TOASCPRESSHERE")_"</span>"
 ;
TDMHE ;
 S ST=ST_">"_VL_"</td>"
 Q ST
 ;
 ;
TDSUM ;
 W $$TDSUMST(JB,A,I)
 Q
TDSUMST(JB,A,I) ;
 N ST
 N VL S VL=$J($$MH(A)*$$QNMH^W3HZMST(A)*(100-$$HNST^W3HZMST(JB,I))*.01,2,2)
 I $$LV(A),'NOTSFMVC S VL=$J(VL*(100-AHST)*.01,2,2)
 I $$CDA(A)!$$CDC(A) S VL="&nbsp;"
 S ST="  <td id=""idsum"_I_""" style=""width:14%;text-align:center"
 I VL<0 S ST=ST_";color:red"
 S ST=ST_""""
 S ST=ST_" dir=""LTR"" "
 S ST=ST_">"_VL_"</td>"
 Q ST
 ;
TDDISC ;---- ITEM DISCOUNT
 W $$TDDISCST(A,I)
 Q
 ;
TDDISCST(A,I) ;
  N ST S ST="<td id='LV0"_I_"disc' class=""disc"""
  ;
  I $$CDA(A)!$$CDSRV(A) S ST=ST_">&nbsp;" G TDDISCE
  N CD S CD=$$CD(A)
  I CD'="",$$^W4PRTBH(CD) S ST=ST_">&nbsp;" G TDDISCE
  ;
  S ST=ST_" dir=""LTR"" "
  I '$$TS(I) S ST=ST_$$^W4TOUCH_"=""ClickDiscSt('LV0"_I_"')"" "
  S ST=ST_" >"
  ;
  N HNST1 S HNST1=""
  I HNST S HNST1=HNST
  ;
  I '$$MHA($G(A)) S HNST1=""
  ;
  S ST=ST_$S($G(HNST1):HNST1,1:"&nbsp;")
  ;
  S CMST=$P($G(@$$^W3TMPORD@(JB,I)),"~",7)
  ;
  I $$LVI(I)=0,$D(@TMPORD@("HNH",I)) D
  .N SB1 S SB1=$P($G(^(I)),"*",4) Q:$TR(SB1," ","")=""
  .I '$$MHA($G(A)) S SB1=""
  .S CMST=$S($L(CMST):CMST_";",1:"")_SB1
  ;
TDDISC1 ;
  I $L(CMST) D
  . I HNST1 S ST=ST_"<br>"
  . S ST=ST_"<span class=""disccmst"">"_$$H2U^%L1FRM(CMST)_"</span>"
  ;
TDDISCE ;
 S ST=ST_"</td>"
 Q ST
 ;
 ;
TDSP W "<td>&nbsp;</td>",! Q
 ;
TDGLIST(UR,I) ;
 I $$LVI(I)>1 D TDSP Q
 I $$^W4AIN D TDSP Q
 I $$LVI(I),'$$EZAT^W3HZMST(JB,I) D TDSP Q
 ;
 W $$TDGLISTST(UR,A,I)
 Q
 ;
TDGLISTST(UR,A,I)
 N ST
 S ST="<td id='LV"_UR_I_"glist' class=""glist"" " ;---- GUESTS LIST
 I '$$NOMOD(I) S ST=ST_" dir=""LTR"" "_$$^W4TOUCH_"=""ClickGList('LV"_UR_I_"')"" "
 S ST=ST_">"
  S GLIST=$$GLIST^W3HZMST(JB,I)
  S ST=ST_$S(GLIST:GLIST,GLIST="*":$$^%W1DICT("ALL"),1:"&nbsp;")
 S ST=ST_"</td>"
 Q ST
 ;
TDMANA ;
 W $$TDMANAST(A,I)
 Q
 ;
TDMANAST(A,I) ;
 N ST
 S ST="<td id='LV0"_I_"mana' class=""mana"" " ;---- MANA
 I $$CDA(A)!$$CDSRV(A) S ST=ST_">&nbsp;" G TDMANAE
 I '$$NOMOD(I),$$PRMANA1 D
 .S ST=ST_" dir=""LTR"" "_$$^W4TOUCH_"=""ClickMana('LV0"_I_"')"" "
 S ST=ST_">"
  S MANA=$$MANA^W3HZMST(JB,I)
  S ST=ST_$S(MANA:$G(MN(MANA)),1:"&nbsp;")
TDMANAE ;
 S ST=ST_"</td>"
 Q ST
 ;
 ;
TDIMG ;
 W $$TDIMGST(JB,A,I)
 Q
 ;
TDIMGST(JB,A,I) ;
 N ST S ST=""
 I $$CDI(I),$$^W4CDSRV($$CDI(I)) S ST="<td>&nbsp;</td>" Q ST
 I $$MVC^W3HZMST(JB,I)["MVC" S ST="<td>&nbsp;</td>" Q ST
 I $$CHNORD S ST="<td>&nbsp;</td>" Q ST
 ;
 I $$OTH,'$$TS(I) D  Q ST
  .S ST="   <td align=""center"">"
  .I +$$HNST^W3HZMST(JB,I)=100!(+$$ITRAST^W3HZMST(JB,I)=0) S ST=ST_"&nbsp;</td>" Q
  .
  .S ST=ST_"    <input type=""checkbox"" name=""chk"" id=""chk"_I_""" "
  .        I $$MOTH(I) D
  ..         S ST=ST_" checked=""checked"" "
  .S ST=ST_"     onClick=""ClickOTH('chk"_I_"','lb"_I_"','lbnm"_I_"','chk',false)"" >"
  .
  .S ST=ST_"    <label for=""chk"_I_""" id=""lb"_I_""" name=""lb"" "
  .;;S ST=ST_"     class=""bgbtn"" "
  .S ST=ST_"     style=""cursor:pointer"">"
  . D
  . .;;I $$MOTH(I) S ST=ST_$$SHOWV^W3CSM Q
  . .;;S ST=ST_$$SHOWO^W3CSM
  . . N IMGV S IMGV="w4bonrnd.png"
  . . I $$MOTH(I) S IMGV="w4bonrndfull.png"
  . . S ST=ST_"<img src="""_IMGV_""" >"
  .S ST=ST_"    </label>"
  .S ST=ST_"</td>"
 ;
 I $$EDIT,'$$CONDORD(NMB) D  Q ST
 .S ST="  <td align=""center"" style=""width:15%"" >"
 .S ST=ST_"&nbsp;"
 .S ST=ST_"  </td>"
 ;
 I '$D(GORD) D GORD
 N A S A=$G(@GORD@(I))
 ;
 I '$$EDIT,$$ITRAST^W3HZMST(JB,I) D  Q ST
 .S ST="  <td id=""IMG"_I_""" align=""center"" >"
 .D
 ..I $$CDA(A)!$$CDH(A) S ST=ST_"&nbsp;" Q
 ..I $$DELETED(I) S ST=ST_"&nbsp;" Q
 ..I $$TS(I)>0 D  Q
 ...N SUBBILL S SUBBILL=""
 ...N J S J="" F  S J=$O(@GORD@("TS",I,J)) Q:J=""  S SUBBILL=SUBBILL_J_","
 ...S ST=ST_"<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(7)_""">"
 ... S ST=ST_$$^%W1DICT("SUBBILL")_" "_$E(SUBBILL,1,$L(SUBBILL)-1)
 ...S ST=ST_"</span>"
 ..I $$ITRAST^W3HZMST(JB,I,"",1)'>0 S ST=ST_"&nbsp;" Q
 ..I $$QNV(A)<0 S ST=ST_"&nbsp;" Q
 ..D IMGED(I) Q
 .S ST=ST_"  </td>"
 ;
 S ST=ST_"<td>&nbsp;</td>"
 Q ST
 ;
 ;
TRCMNT ;
 W "<tr style=""color:red"
 I $L($G(BGC)) W ";background-color:"_BGC
 W """ id=""CM1"_(I1)_""" height="""_$$KF(40)_"px"">"
  W "<td>&nbsp;</td>"
  W "<td style=""font-weight:bold"" >"
   N NM S NM=$$NAMI(I1)
   W $$^W4CLRCMN(NM,1)
  W "</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  ;
  I '$$^W4SMALL D
  .W "<td>&nbsp;</td>"
  ;
  I $$CONDORD(NMB),'$$^W4AIN D
  .W "<td>&nbsp;</td>"
  ;
  I '$$CONDORD(NMB) D
  .W "<td>&nbsp;</td>"
  I '$$CONDORD(NMB)!$$^W4SMALL,$$PRMANA1 D
  .W "<td>&nbsp;</td>"
  ;
  W "<td>&nbsp;</td>"
 W "</tr>",!
 S I1=I1+1
 Q
 ;
 ;
BGC1(I) ;
 N A S A=$G(@$$^W4TMPORD@(I))
 I $D(PRMVL) W ";background-color:"_$$BGCMVL G BGC1E
 N CD1 S CD1=$$CD(A)
 I $$EZAT^W3HZMST(JB,I),'$$^W4AIN W ";background-color:"_$$BGCOLOR(I) Q
 I $$LV(A)>0,$$QNIT1^W3HZMST(JB,I)=0,'$$CDA(A),'$$CDC(A) D  Q
 .W ";background-color:pink"
 I $L($G(BGC)) W ";background-color:"_BGC
BGC1E Q
 ;
 ;
TRADD ;----------- TOSAFOT BE ZURA MERUKEZET
 N SUMADD S SUMADD=$J($$SUMADD(I1),$$DR,$$DR)
 W "<tr style=""color:green"
 I $L($G(BGC)) W ";background-color:"_BGC
 ;
 W """ id=""AD1"_I1_""" height="""_$$KF(40)_"px"">"
  I '$$ZAG(NMB) W "<td>&nbsp;</td>"
  W "<td>"_$$^%W1DICT("ADDITIONS")_"</td>"
  W "<td>&nbsp;</td>"
  I '$$^W4AIN D
  .W "<td style=""text-align:center"">"_SUMADD_"</td>"
  I '$$^W4SMALL,'$$NODISCST D
  .N CMST S CMST=""
  .D DISCCMST(SUMADD)
  ;
  I $$CONDORD(NMB),'$$^W4AIN D
  .W "<td>"_SUMADD_"</td>"
  ;
  I '$$CONDORD(NMB) D
  .W "<td>&nbsp;</td>",! ; -- mishbezet soadim
  I '$$CONDORD(NMB)!$$^W4SMALL,$$PRMANA1 D
  .W "<td>&nbsp;</td>",! ; -- mishbezet MANA
  ;
  I '$$ZAG W "<td align=""center"">"_$$IMGOPENADD(I)_"</td>"
 W "</tr>",!
 Q
 ;
 ;
TDTCD ;
 W "  <td>"_$S($$CDA(A)!$$CDH(A)!$$CDC(A):"&nbsp;",1:$$VWCD(CD))_"</td>",!
 Q
 ;
TDTNAME ;
 W "<td"_$S($$CDA(A):" class='hdgr'",$$CDC(A):" style=""color:red;font-weight:bold""",I=CUR:" class='cur'",1:"")
      I $$CDA(A) W " id='"_$G(IDMAIN)_$$CD(A)_"'"
      I '$$NOEDITMOD(I) D
       .W " "_$$^W4TOUCH_"=""Comment('LV1"_I_"')"" "
       .W " style="""_$$CMNTBORDER(I,"green")
       .I $$1700^W4WDSCR W ";font-weight:bold"
       .W """ "
 W " >"
         W $S(I=CUR:"<span>*</span>",1:"&nbsp;")
         W $$NAM(A)
     D
     .N QN S QN=$$QN2(A)
     .W "<br>"_$$^W4SHOWPZ(QN)
 W "</td>",!
 Q
 ;
MULTY(PRT)
 I $$^W4MULTY Q 1
 Q 0
 ;
 ;
TDTQN ;
 I $$CDC(A)!$$CDA(A) W "<td>&nbsp;</td>" Q
 ;
 N QN2 S QN2=$$QN2(A)
 I QN2[":" S QN2=$P(QN2,":")
 I QN2["|" S QN2=$P(QN2,"|")
 ;
 N MRG S MRG=$$MRG^W3HZMST(JB,I)
 N QNV S QNV=$$QNV(A)
 ;
 I QN2,$$LV(A)=1 D
 .S QN21=QN2
 .I QNV["*" D  S QN21=QN2 Q
 ..I QNV["*" D  Q
 ...S QN2=+$G(ITRA0)_"*"_QN2
 .I $$^W4MULTY,$G(ITRA0) D
 ..S QN2=+$G(ITRA0)_"*"_QN2
 ..S QN21=$$^W4QNR(QN2)
 .Q
 ;
 I $$LV(A)=2 D
 .N QNIT1
 .S QNIT1=$$QNIT1^W3HZMST(JB,I)
 .N QNST S QNST=$$QNST^W3HZMST(JB,I)
 .I $$MULTY D  Q
 ..I $L(QNST,"*")>2,$G(QN21) S QN2=QN21_"*"_$P(QNST,"*",3) Q
 ..I $L(QNST,"*")=2,$G(QN21) S QN2=QN21_"*"_$P(QNST,"*",2) Q
 ..S QN2=QN21_"*"_QNST Q
 .
 .S QN2=QNIT1_"*"_QN2 Q
 ;
 N QN2R S QN2R=$$^W4QNR(QN2)
 N QNVR S QNVR=$$^W4QNR($$QNV(A))
 W "  <td dir=""LTR"" align=""center"""
 W ">"_$S(QN2R&'MRG:$P(QN2,"|"),QN2R&MRG:QNVR-MRG,1:"&nbsp;")
 ;
 I MRG D
  .W "<span style=""background-color:white;color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(8)
  .W ";text-align:right"">"_"="_QNVR_"-"_MRG_"</span>"
 W "</td>",!
 Q
 ;
 ;
TDTMH ;
 S MHT=$S($$CDH(A)!$$CDC(A)!$$CDA(A):"&nbsp;",1:$$MH(A))
 I MHT<0 S MHT="<span dir=""LTR"" style=""color:red"">"_MHT_"</span>"
 ;
 W "  <td align=""center"">"_MHT_"</td>",!
 Q
 ;
TDTMANA ;
 W "<td id='LV1"_I_"mana' class=""mana"" " ;---- MANA
  W " dir=""LTR"" "_$$^W4TOUCH_"=""ClickMana('LV1"_I_"')"" "
  I '$$NOMOD(I) W " dir=""LTR"" "
 W ">"
  S MANA=$$MANA^W3HZMST(JB,I)
  W $S(MANA:$G(MN(MANA)),1:"&nbsp;")
 W "</td>",!
 Q
 ;
TDTIMG ;-- ICON + OR -
 W "  <td align=""center"""
 W ">"
  I '$$EDIT,'$$^W4AIN,'$$OTH,'$$CHNORD D
 . I $G(FIRSTADD)=1,$$CDCI(I)!$$CDHI(I) W "&nbsp;" Q
 . I $G(FIRSTADD)=1,$$CDCI(I-1)!$$CDHI(I-1) W $$IMGOPENADD(I-2) S FIRSTADD=0 Q
 . I $G(FIRSTADD)=1,'$$CDCI(I),'$$CDHI(I),$$LVI(I-1)=0 W $$IMGOPENADD(I-1) S FIRSTADD=0 Q
 W "&nbsp;"
 W "  </td>",!
 Q
 ;
 ;
SCROLLDOWN ;
 W "<script>",!
 W " ScrollDown()",!
 W "</script>",!
 Q
 ;
 ;
TMPORD S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
TMPORD1 S TMPORD1="^[$$^W3MAIN]TMPORD1(JB)"
 Q
 ;
TMPOP S TMPOP=$$^W4MAIN("TMPOP")
 Q
 ;
CMNTBORDER(I,COLOR)
 I '$$ZAG,'$$NOEDITMOD(I),'$$EDIT Q "border:"_$G(COLOR,$$BGCOLOR^W4CSS)_" solid 2px;cursor:pointer"
 Q ""
 ;
BGCOLOR(I) ;
 N BGC,A D TMPORD,TMPOP S A=$G(@TMPORD@(I))
 S BGC="#e5e5e5"
 ;;S BGC="rgb(191,191,191,0.2)"
 I $$OPENADD(I)=2 S @TMPOP@(I)=1 Q "lightyellow"
 I $G(FLED) Q "lightyellow"
 I $$NOMOD(I) S BGC="white"
 I $$DELETED(I) Q "pink"
 I $$QNV(A)>0,$$ITRAST^W3HZMST(JB,I)<$$QNV(A) Q "#FFE8E8" ; -- PINK
 N CDPAR S CDPAR=$$CD($$GETP^%W1PRM("STPAR"))
 Q BGC
 ;
DELETED(I) ;
 N A D TMPORD S A=$G(@TMPORD@(I))
 I $$QN1(A)<0 Q 1
 I $$QN1(A)>0,$$ITRAST^W3HZMST(JB,I)'>0,'$$CDC(A),'$$CDA(A) Q 1
 Q 0
 ;
TSF(I) ;
 N CD S CD=$$CDI(I)
 I $$TSF^W4HZPRTN(CD) Q 1
 I $$LVI(I)=0&($$LVI(I+1)=1&'$$CDCI(I+1)) Q 1
 I $$LVI(I)=0&($$LVI(I+2)=1&$$CDCI(I+1)) Q 1
 I $$LVI(I)=1&($$LVI(I+1)>1&'$$CDCI(I+1)) Q 1
 I $$LVI(I)=1&($$LVI(I+2)>1&$$CDCI(I+1)) Q 1
 Q 0
 ;
NOIMG(STAM) ;
 I $$ZAG Q 1
 I $G(%ARG("NOIMG")) Q 1
 Q 0
 ;
OTH(STAM) ;
 I $$GETP^%W1PRM("MOTH") Q 1
 Q 0
 ;
MOTH(N) ;
 I $D(@$$^W4MAIN("TMPOTH")@(N)) Q 1
 Q 0
 ;
SETOTH(I) ;
 I '$D(@$$^W4MAIN("TMPOTH")@(I)) S ^(I)="" Q 1
 K @$$^W4MAIN("TMPOTH")@(I)
 Q 0
 ;
CHNORD(STAM) ;
 Q $$CHNORDOPT^W4HZORHD
 ;
EDIT(STAM) ;
 I $$GETP^%W1PRM("SHID")["LV" Q 1
 Q 0
 ;
EDITLINE(I) ;
 I $$GETP^%W1PRM("SHID")=("LV0"_I) Q 1
 Q 0
 ;
IMGED(I) ;
 S ST=$G(ST)
 I $$NOIMG S ST=ST_"&nbsp;" Q
 I $$MRGMULTY(I) S ST=ST_"&nbsp;" Q
 ;;I $$PAPJ^W4PRM,$$NOMOD(I) S ST=ST_"&nbsp;" Q; -- 25/11/25
 D TMPORD
 I $$BSLPAR($$CDI(I)) S ST=ST_"&nbsp;" Q
 ;
 N WD,HG S WD=$$KF($$SZIMG),HG=$$KF($$SZIMG)
 ;
 I $$SMALL^W3FSZ S WD=90,HG=90
 ;
 N IMG S IMG="w4del20.png"
 I $$SMALL^W3FSZ S IMG="w4del21.png"
 ;
 I $$USEDIT(I) D
 .S IMG="w4edit.jpg"
 .I $$SMALL^W3FSZ S IMG="w4edit1.jpg"
 ;
 D IMGED1(I,IMG,WD,HG)
 Q
 ;
IMGED1(I,IMG,WD,HG) ;
 I $$PAPJ^W4PRM,$$NOMOD(I),IMG["w4del" S ST=ST_"&nbsp;" Q  ; -- 25/11/25
 S ST=$G(ST)_"    <img src="""_IMG_"""  style=""width:"_WD_"px;height:"_HG_"px"" "
 S ST=ST_"alt="""_$$^%W1DICT("EDIT")_"""  "_$$^W4TOUCH_"=""EditRowOrd('LV0"_I_"')"" >"
 Q
 ;
SZIMG(STAM)
 I $$^W4SMALL Q 25
 I $$1024^W4WDSCR Q 30
 Q 35
 ;
USEDIT(I) ;
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 I $$^W4MSD(NMB),$$TSF(I),$$NOTSFMSD^W4PRM Q 0
 I $$^W4MSD(NMB),$$EZATI(I),$$NOTSFMSD^W4PRM=1 Q 0
 I $$MRGMULTY(I) Q 0
 I '$$^W4SMALL,'$$NOMOD(I)!($$EZATI(I)&'$$^W4AIN),$$TSF(I)!$$EZATI(I) Q 1
 I $$^W4SMALL,$$EZATI(I),'$$^W4AIN Q 1
 Q 0
 ;
MRGMULTY(I) ;
 I $$NOMOD(I),$$EZATI(I),'$$^W4AIN,$$^W4MULTY,$$MRG^W3HZMST(JB,I) Q 1
 Q 0
 ;
CDMVC3(CD) ;
 N OK,N,N1,STM,SET,DZ,DT1,DT2 S OK=0
 S DZ=$$^W4DZ
 S N="" F  S N=$O(@$$^W4GL("W4MVC3")@(N)) Q:N=""  D  Q:OK
 .S STM=$G(@$$^W4GL("W4MVC3")@(N,1))
 .S DT1=$$^%L1DC($P(STM,"\",5),3)
 .S DT2=$$^%L1DC($P(STM,"\",6),3)
 .I DZ<DT1!(DZ>DT2) Q
 .S SET=$P(STM,"\") Q:SET=""
 .I $D(@$$^W4GL("P1SETM")@(SET,CD)) S OK=1
 Q OK
 ;
CDMVC4(CD)
 I $G(CD)="" Q 0
 N GL S GL=$$^W4GL("W4MVC4")
 I '$D(@GL@(CD)),'$D(@GL@(+CD)) Q 0
 N A S A=$G(@GL@(CD))
 N MEDAT,ADDAT
 ;
 N MAX S MAX=$P(A,"\") I 'MAX Q 0
 S MEDAT=$P(A,"\",2),MEDT=$$^%L1DC(MEDAT,3)
 S ADDAT=$P(A,"\",3),ADDT=$$^%L1DC(ADDAT,3)
 N DZ S DZ=$$^W4DZ
 I DZ<MEDT!(DZ>ADDT) Q 0
 Q MAX
 ;
 ;
CDMVC5(CD)
 I $G(CD)="" Q 0
 N GL S GL=$$^W4GL("W4MVC5")
 N OK S OK=0
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:OK
 .N A S A=$G(^(N))
 .N NSET S NSET=$P(A,"\",2) Q:'NSET
 .I '$D(@$$^W4GL("P1SETM")@(NSET,CD)) Q
 .N MH S MH=$P(A,"\",3)
 .N MEDAT,ADDAT
 .N MAX S MAX=$P(A,"\",4) I 'MAX Q
 .S MEDAT=$P(A,"\",5),MEDT=$$^%L1DC(MEDAT,3)
 .S ADDAT=$P(A,"\",6),ADDT=$$^%L1DC(ADDAT,3)
 .N DZ S DZ=$$^W4DZ
 .I DZ<MEDT!(DZ>ADDT) Q
 .S OK=MAX_"\"_NSET_"\"_MH
 Q OK
 ;
 ;
USMVC5(CD) ;
 I $$CDMVC5(CD)&($$SQN5("0~"_CD)["MH") Q 1
 Q 0
 ;
EZATI(I) ;
 D:'$D(TMPORD) TMPORD
 N A S A=$G(@TMPORD@(I))
 I $$^W4AIN Q 0
 Q $$EZAT(A)
 ;
EZAT(A) ;
 I $$LV(A) Q 0
 S CD=$$CD(A)
 I $$^W4EZAT(CD) Q 1
 Q 0
 ;
HASADD(I) ;
 D:'$D(TMPORD) TMPORD
 N A S A=$G(@TMPORD@(I+1))
 I A="" Q 0
 I $$LV(A)=0 Q 0
 I $$CDC(A)!$$CDH(A),'$$LVI(I+2) Q 0
 Q 1
 ;
OPENADD(I) ;
 I $$OPENADD^W4PRM Q 1
 I $$^W4AIN Q 1
 I '$$NOMOD^W3HZMST(JB,I) Q 1
 I $G(CURLN)'="",+$E(CURLN,3,7)=I Q 1
 Q +$G(@$$^W4MAIN("TMPOP")@(I))
 ;
SUMADD(I) ;
 N QNIT0,COMPDEL
 S COMPRDEL=1
 Q $$MHADD^W4ORDVW(I,1)
 ;
IMGOPENADD(I) ;
 I $$EDIT Q "&nbsp;"
 I I=$$LASTI0^W3HZMST(JB),'$$NOMOD(I) Q "&nbsp;"
 N HG,WD
 S HG=$$KF($$SZIMG),WD=$$KF($$SZIMG)
 I '$$OPENADD(I) Q "<img src=""w4openadd.jpg"" height="""_HG_"px"" width="""_WD_"px"" onClick=""OpenAdd('LV0"_I_"')"" />"
 Q "<img src=""w4closeadd.jpg"" height="""_HG_"px"" width="""_WD_"px"" onClick=""CloseAdd('LV0"_I_"')"" />"
 ;
LV(A) ;
 N LV
 S LV=$P(A,"~",1)
 Q LV
 ;
LVI(I) ;
 N LV,A D:'$D(TMPORD) TMPORD
 S A=$G(@TMPORD@(I))
 Q $$LV(A)
 ;
CODE(STID) ;
 N CD S CD=$P($$TXT(STID),"~",2)
 Q CD
 ;
TXT(STID)
 N SH S SH=$$FINDSH(STID)
 I SH="" Q "NOK"
 D TMPORD
 Q $G(@TMPORD@(SH))
 ;
TXTNEXT(STID)
 N SH S SH=$$FINDSH(STID)
 I SH="" Q "NOK"
 D TMPORD
 Q $G(@TMPORD@(SH+1))
 ;
CD(A) ;
 N CD
 S CD=$P(A,"~",2)
 I CD="" Q "&nbsp;"
 Q CD
 ;
CDI(I) ;
 N LV,A D:'$D(TMPORD) TMPORD
 S A=$G(@TMPORD@(I))
 Q $$CD(A)
 ;
CDA(A) ;
 I $E($$CD(A))="A" Q 1
 Q 0
 ;
CDSRV(A) ;
 N CD S CD=$$CD(A) I 'CD Q 0
 Q $$^W4CDSRV(CD)
 ;
CDH(A) ;
 I $E($$CD(A))="H" Q 1
 Q 0
 ;
CDHI(I) ;
 N LV,A D:'$D(TMPORD) TMPORD
 S A=$G(@TMPORD@(I))
 Q $$CDH(A)
 ;
CDC(A) ;
 I $$CD(A)["-C" Q 1
 Q 0
 ;
CDCI(I) ;
 N LV,A D:'$D(TMPORD) TMPORD
 S A=$G(@TMPORD@(I))
 Q $$CDC(A)
 ;
NAM(A) ;
 N NM S NM=$$CNWEB^%L1FRM($P(A,"~",3))
 I NM["{{" S NM=$$^W4CLRCMN(NM)
 S NM=$$IT^W4NM($$CD(A),NM,1)
 S NM=$$RPL^%L1FRM(NM,"))",")")
 S NM=$$RPL^%L1FRM(NM,"((","(")
 I NM="" Q "&nbsp;"
 Q NM
 ;
NAMI(I)
 N A D:'$D(TMPORD) TMPORD
 S A=$G(@TMPORD@(I))
 Q $$NAM(A)
 ;
MH(A) ;
 N MH
 S MH=$$MHA(A)
 I MH="" Q "&nbsp;"
 Q $J(MH,$$DR,$$DR)
 ;
 ;
MHA(A) ;
 N CD S CD=$P(A,"~",2)
 N MH S MH=$P(A,"~",4)
 I CD,$G(I),$D(@$$^W4GL("P1BLRD")@(CD)) D
 .N B S B=$G(MHVAR(I)) Q:B=""
 .I $P(B,"~",2)'=CD Q
 .S MH=$P(B,"~",4)
 .S $P(@$$^W4TMPORD@(I),"~",4)=MH
 Q MH
 ;
QN(A) ;
 I $$CDC(A) Q "&nbsp;"
 I $$CDH(A) Q "&nbsp;"
 N QN
 S QN=$$QNV(A)
 I QN["*",$P(QN,"*")=1 S QN=$P(QN,"*",2)
 I 'QN Q "&nbsp;"
 Q QN
 ;
QN1(QN) ;
 I QN["*" Q QN*$P(QN,"*",2)
 Q +QN
 ;
QN2(A) N QNV S QNV=$$QNV(A)
 I QNV["*" Q $P(QNV,"*",$L(QNV,"*"))
 Q QNV
 ;
TS(I) ;
 N OK S OK=0
 I '$D(GORD) D GORD
 N N S N="" F  S N=$O(@GORD@("TS",I,N)) Q:N=""  I $G(^(N)) S OK=1 Q
 Q OK
 ;
QNV(A) Q $P(A,"~",5)
 ;
QNDIF(A) Q $P(A,"~",11)
 ;
 ;
QNINP ;
 N VL S VL=$$ITRAST^W3HZMST(JB,I)
 ;;W "I="_I_"  VL="_VL,! ; ***
 I VL?1"."1N.N S VL="0"_VL
 N CDST S CDST=$$CDST^W3HZMST(JB,I)
 ;
 I $$CDMVC4(CDST) D  Q
 .S ST=ST_"<span style=""text-align:center;font-weight:bold"" >"
 . S ST=ST_VL
 .S ST=ST_"</span>"
 ;
 I $$MULTYPOSSIBLE(I) D  Q
 .S ST=ST_"<span style=""text-align:center;font-weight:bold"" "_$$^W4TOUCH_"=""MultyLine('LV0"_I_"')"" >"
 . S ST=ST_VL
 .S ST=ST_"</span><br>"
 .S ST=ST_"<span style=""font-size:"_$$^W3FSZ(7)_";color:darkblue;font-weight:bold;text-decorated:underline"">"
 . S ST=ST_$$^%W1DICT("FORMULTYPRESSHERE")
 .S ST=ST_"</span>"
 ;
 I $$MSK(I,VL)!$$VVMSK^W4PRM S VL=$J(VL,3,3)
 ;
 S ST=ST_"<input type=""text"" dir=""LTR"" "
 ;
 I '$$MSK(I,VL) D
 .S ST=ST_"size=""3"" maxlength=""3"""
 ; 
 I $$MSK(I,VL) D
 .S ST=ST_"size=""6"" maxlength=""6"""
 ;
 S ST=ST_" name="""_$$QNTD(I)_""""
 N HG,WD
 S HG=$$KF(35),WD=$$KF(35)
 I $$MSK(I,VL) S WD=$$KF(70)
 I $$^W4SMALL S (HG,WD)=40
 ;
 S ST=ST_" style=""font-size:"_$$^W3FSZ($S($$MSK(I,VL):10,1:14))_";text-align:center;"
   S ST=ST_"height:"_HG_"px;width:"_WD_"px"
   I $$1024^W4WDSCR S ST=ST_";position:relative;top:2px;"
   I $$PREZAT(A)!$$NOMOD(I),VL>0 S ST=ST_";color:grey"
   I VL<0 S ST=ST_";color:red"
   I '$$NOMOD(I),'$$PREZAT(A),'$$^W4AIN S ST=ST_";cursor:pointer"
 S ST=ST_""""
 ;
 S ST=ST_" id="""_$$QNTDI(I)_""""
 S ST=ST_" onFocus=""this.style.background-color:lightyellow;"
 S ST=ST_""" "
 I $$^W4SMALL!$$^W4TABLET!$$PREZAT(A)!$$NOMOD(I) D
 .S ST=ST_" readonly=""readonly"" "
 S ST=ST_" value="""_VL_""" "
 ;
 I '$$PREZAT(A),'$$^W4SMALL D
 .I VL>0,'$$NOMOD(I),'$$^W4AIN D
 ..S ST=ST_" "_$$^W4TOUCH_"=""Click('"_$$QNTDI(I)_"')"""
 ;
 S ST=ST_" />&nbsp;"
 Q
 ;
 ;
MSK(I,VL) ;
 I $$MSKI(I) Q 1
 I $$GETP^%W1PRM("STAGE")=1 Q 1
 I VL["." Q 1
 Q 0
 ;
MSKI(I) ;
 I $$MSK^W4P($$CDI(I)) Q 1
 Q 0
 ;
QNTD(SH) ;
 Q "QN"_SH
 ;
QNTDI(SH) ;
 Q "QNID"_SH
 ;
MULTYPOSSIBLE(I) ;
 I $$SUPER^W3PRM Q 0
 N A D:'$D(TMPORD) TMPORD
 S A=$G(@TMPORD@(I))
 I $$CDA(A)!$$CDSRV(A) Q 0
 I $$ITRAST^W3HZMST(JB,I)'>0 Q 0
 I $$EDIT Q 0
 I $$NOIMG Q 0
 I $$CHNORD Q 0
 I $$OTH Q 0
 I $G(@$$^W4PRM@("NOMULTYPOSSIBLE")) Q 0
 I $$NOMOD(I),$$LVI(I)=0,'$$^W4AIN,'$$MSKI(I),'$$^W4SMALL Q 1
 Q 0
 ;
NMTDD(SH) ;
 Q "DL"_SH
 ;
NMTDDI(SH) ;
 Q "DLID"_SH
 ;
 ;
HASCMNT(PRM) ;
 N GORD D GORD
 N OKC S OKC=0
 S SH=$$FINDSH(PRM) I SH="" Q "0;ROWNUMBERISWRONG"
 I $$LVI(SH)'=0 Q "0;ISNOTMAINITEM"
 N N S N=SH F  S N=$O(@GORD@(N)) Q:N=""  I N Q:$$LVI(N)=0  D  Q:OKC
 .I $$CDI(N)["-C" S OKC=1
 Q OKC
 ;
 ;
MULTYROW(PRM) ;
 N PRL,A,LV,I S PRL=0
 D PUT^%W3DEB("W4HZORD-MULTYROW","PRM=PRM")
 I '$D(GORD) D GORD
 N CMN S CMN=$P(PRM,";",2)
 N PRDEL S PRDEL=$P(PRM,";",3)
 S PRM=$P(PRM,";")
 S SH=$$FINDSH(PRM) I SH="" Q "0;ROWNUMBERISWRONG"
 ;
 N LAST S LAST=$O(@GORD@(9999),-1)
 I SH=LAST S PRL=1 ; LAST LINE
 ;
 I $$LV($G(@GORD@(SH)))'=0 Q "0;ISNOTMAINITEM"
 ;
 N MULTYROW S MULTYROW=1
 I CMN S MULTYROW=2
 N I1,I2 S I2=0
 D GREST K @GREST
 ;
 N LV,QNO,A,ITRA,ITRA1,QN,QNO,QN1,QN2
 S QN1=""
 N CD0 S CD0=$$CDI(SH)
 N ITRA0 S ITRA0=$$ITRAST^W3HZMST(JB,SH) ;;I ITRA0'>0 Q
 N QN0 S QN0=$$QNR^W3HZMST(JB,SH) I QN0'>0 Q
 ;
 F I1=SH:1:LAST Q:'$D(@GORD@(I1))  S A=$G(^(I1)) S LV=$$LV(A) Q:LV=0&(I1>SH)  D
 .I $$CDCI(I1),'CMN Q
 .
 .S ITRA=$$ITRAST^W3HZMST(JB,I1)
 .I ITRA<0 Q
 .I 'ITRA,'$$CDC(A),'$$CDA(A),$G(PRDEL) Q
 .N QNST S QNST=$$QNST^W3HZMST(JB,I1)
 .S I2=I2+1
 .M @GREST@(I2)=@GORD@(I1)
 .
 .N QNREST S QNREST=1
 .I PRDEL S QNREST=-ITRA0
 .
 .I LV=0 S $P(@GREST@(I2),"~",5)=QNREST
 .
 .I LV=1 D
 ..S QN1=$$^W4QNR(ITRA)
 ..
 ..I '$$^W4EZAT(CD0)!$$^W4MULTY!($$DLVMOUSE^W4PRM&$$^W4DLVCSR) D  Q
 ...I ITRA0 D
 ....S QN=QN1\ITRA0
 ....S QN1=ITRA
 ....S $P(@GREST@(I2),"~",5)=$S('PRDEL:"1*"_QN,QNST["*":QNREST_"*"_$P(QNST,"*",2),1:QNREST_"*"_QN)
 ..
 ..S $P(@GREST@(I2),"~",5)=QNREST
 .
 .
 .I LV=2 D
 ..I $G(QN1) S QN=ITRA\QN1
 ..I 'PRDEL S $P(@GREST@(I2),"~",5)="1*"_QN
 ..I PRDEL S $P(@GREST@(I2),"~",5)=QNREST_"*"_$P(QNST,"*",$L(QNST,"*"))
 .
 .D CLRMOD(GREST,I2) ; --- UBRAT NOMOD V NOV STR ( BIT)
 .D CLRQNDIF(GREST,I2) ; --- ZA4ISTIT QNDIF V NOV STR
 ;
 D RESTNOMOD(SH,1,LAST)
 ;
 I PRDEL D
 .N N1 S N1=LAST F  S N1=$O(@GORD@(N1)) Q:N1=""  I N1 D
 ..;;S $P(^(N1),"~",5)=-$P(^(N1),"~",5)
 ..I $P(^(N1),"~",1)=0 D
 ...S @GORD@("FROM",N1)=SH
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 N PORTDISP S PORTDISP=$$DISP^W4PLUK(MYDVN)
 N A S A=$G(@TMPORD@(LAST))
 I PORTDISP D PCPAR^W4TX2DSP(PORTDISP,A)
MULTYROWE ;
 D KILL^%W1PRM("CMNT")
 D KILL^%W1PRM("CDCMNT")
 D KILL3^W4MENU
 Q 1
 ;
 ;
DELROW(PRM) ; DELETE ITEM ROW WITH SETS (PRM=ID LV0) OR SET (PRM=ID LV1)
 N PRL,A,LV,I S PRL=0
 D PUT^%W3DEB("W4HZORD-DELROW","PRM=PRM")
 ;
 I PRM="BSL" D  G DELROWE
 .N HZM S HZM=$$GETP^%W1PRM("HZM")
 .I $$^W4ISORD(HZM),$D(@$$^W4ORD@(HZM,"BSL","NKDPAY"))!$D(@$$^W4ORD@(HZM,"BSL","NKD"))!$$^WBISBON(HZM,$$^W4TMPORD) D
 ..D CANINV^WBFUNC(HZM)
 .D ^WBCLRINV($$GETP^%W1PRM("HZM"),$$^W4TMPORD,1)
 .K @$$^W4TMPORD@("BSL")
 ;
 D PUT^%W1PRM("DELROW",1)
 ;
 N GORD D GORD
 N QNDEL
 ;
 I PRM[";" S QNDEL=$P(PRM,";",2),PRM=$P(PRM,";")
 ;
 S SH=$$FINDSH(PRM) I SH="" D PUT^%W1PRM("DELROW",-.5) Q
 ;
 N LAST S LAST=$O(@GORD@(9999),-1)
 I SH=LAST S PRL=1 ; LAST LINE
 ;
 I PRM["LV0",$$LV($G(@GORD@(SH)))'=0 D PUT^%W1PRM("DELROW",-1) G DELROWE
 I PRM["LV1",$$LV($G(@GORD@(SH)))'=1 D PUT^%W1PRM("DELROW",-2) G DELROWE
 ;
 I '$G(QNDEL) S QNDEL=$$ITRAST^W3HZMST(JB,SH)
 ;
 N DELERR S DELERR=0
 ;
 N NPMVC S NPMVC=""
 I PRM["LV0" D  I DELERR,$$NOMOD(SH) D PUT^%W1PRM("DELROW",DELERR) G DELROWE
 .S NPMVC=$$ITWASMVC^W4SALE(SH) ;;I NPMVC S DELERR=-6 ; -- 01/07/23 - > COMMENT
 ;
 I PRM["LV0" D DEL^W4SET11(SH)
 ;
 ;
 I $$NOMOD(SH),PRM["LV0" D  G DELROWE  ; -- DELETE ITEM WAS PRINTED
 .D DELNOMOD(SH,QNDEL,$$GET^%W1PRM("MLZR"),$$^W4WHODEL)
 .
 .Q:$$GET^%W1PRM("DELROW")<1
 .
 .I $$SHIHZUR D
 ..D RESTNOMOD(SH,QNDEL,LAST) ;- BATEL & SHAHZER
 ;
 ; ----------- NO NOMOD
 I PRM["LV0" D  D DELSEQ(GORD,SH) ; -- DEL MAIN
 .I NPMVC D DELMVC(GORD,NPMVC)
 .D SETSH^W4ITEND(SH,"-")
 ;
 F  Q:$G(@GORD@(SH))=""  Q:$P($G(@GORD@(SH)),"~")=0  D  ; -- DEL ADDONS
 .D SETSH^W4ITEND(SH,"-")
 .D DELSEQ(GORD,SH)
 ;
DELROWE ;
 D KILL^%W1PRM("CMNT")
 D KILL^%W1PRM("CDCMNT")
 D SAVE1^W4TMPORD
 Q
 ;
 ;
DELSEQ(GORD,SH)
 N MYDVN S MYDVN=$$^W4MYDVN
 N A S A=$G(@GORD@(SH))
 S $P(A,"~",5)=-$P(A,"~",5)
 N PORTDISP S PORTDISP=$$DISP^W4PLUK(MYDVN)
 I PORTDISP D PCPAR^W4TX2DSP(PORTDISP,A)
 D ^W4DELST(GORD,SH)
 Q
 ;
SETQN(GLREF,IND,VL)
 S $P(@GLREF@(IND),"~",5)=VL
 Q
 ;
 ;
SQN4(ST) ;
 N A,CDST,LVST,SQ S CD=$$CD(ST) I 'CD Q 0
 N MAX S MAX=$$CDMVC4(CD) Q:'MAX 0
 ;
 N LVST,CDST,QNST
 S SQ=0
 N N S N="" F  S N=$O(@$$^W4TMPORD@(N)) Q:N=""  I N D
 .S A=$G(^(N)),LVST=$$LV(A),CDST=$$CD(A)
 .I CDST'=CD,CDST'=+CD Q
 .I LVST=0 S QNST=$$QN(A),SQ=SQ+QNST
 ;
 I SQ>MAX Q "MAX:"_MAX_":"_CD_":"_$$SHEM^W4P(CD)_":"_SQ
 Q SQ
 ;
 ;
SQN5(ST) ;
 N A,CDST,LVST,SQ S CD=$$CD(ST) I 'CD Q 0
 N A S A=$$CDMVC5(CD) Q:'A 0
 N MAX,NSET,MH
 S MAX=$P(A,"\"),NSET=$P(A,"\",2),MH=$P(A,"\",3)
 I 'MAX!'NSET Q 0
 ;
 N LVST,CDST,QNST
 S SQ=0
 N N S N="" F  S N=$O(@$$^W4TMPORD@(N)) Q:N=""  I N D
 .N A S A=$G(^(N)),LVST=$$LV(A),CDST=$$CD(A) Q:'CDST
 .I '$D(@$$^W4GL("P1SETM")@(NSET,CDST)) Q
 .I LVST=0 S QNST=$$QN(A),SQ=SQ+QNST
 ;
 I SQ'>MAX D  Q "MH:"_$J(MH,2,2)
 .N LAST S LAST=$O(@$$^W4TMPORD@(99999),-1) Q:'LAST
 .S $P(@$$^W4TMPORD@(LAST),"~",4)=$J(MH,2,2)
 ;
 Q SQ
 ;
 ;
DELNOMOD(SH,QNDEL,MLZ,MN,MV) ; - "DELROW" - DELETE ERROR CODE
 ; SH - IND STR LV=0
 D PUT^%W3DEB("W4HZORD-DELNOMOD","SH=SH&QNDEL=QNDEL&MLZ=MLZ&MN=MN&MV=MV&W4ITDEL=W4ITDEL")
 N TMPORD,GORD,SUG,LV D TMPORD
 ;
 N TMPORDD S TMPORDD=$$^W4MAIN("TMPORDD") K @TMPORDD
 M @TMPORDD=@TMPORD
 N LAST S LAST=$O(@TMPORD@(99999),-1)
 ;
 S SUG=$$GET^W4TMPANS("DEL","EXIT2KITCHEN?")
 S SUG=$P(SUG,"::") ; -- VYSHEL S MITB
 ;
 N HZM S HZM=$$GET^%W1PRM("HZM")
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 D
 .N A S A=$G(@TMPORD@(SH))
 .S LV=$P(A,"~")
 .S $P(A,"~",5)=-QNDEL
 .N PORTDISP S PORTDISP=$$DISP^W4PLUK(MYDVN)
 .I PORTDISP D PCPAR^W4TX2DSP(PORTDISP,A)
 ;
 N PREZA
 ;
 S PREZA=$$PREZATI^W3HZMST(JB,SH,QNDEL)
 D PUT^%W3DEB("W4HZORD-DELNOMOD","PREZA=PREZA")
 I $$^W4AIN S PREZA=0
 ;
 N OK S OK=1,SUM=0
 I HZM,$$^W4HZFULL(HZM),'$$SHIHZUR D CHKDEL
 ;
 I OK'=1 D PUT^%W1PRM("DELROW",OK) G DELNOMODEND
 ;
 N ITRA0 S ITRA0=$$ITRAST^W3HZMST(JB,SH)
 N MRG0 S MRG0=$$MRG^W3HZMST(JB,SH)
 N CD0 S CD0=$$CDST^W3HZMST(JB,SH)
 ;
 I ITRA0'>0,$$^W4BIT(SH,TMPORD) Q
 ;
 N QN0 S QN0=$$QNR^W3HZMST(JB,SH,TMPORDD)
 ;
 I QN0<0,$$^W4BIT(SH,TMPORDD) Q
 ;
 D DELNOMODMAIN
 I $G(SH1) D DELNOMODADD
 ;
DELNOMODEND ;
 I '$$SHIHZUR K @TMPORDD
 Q
 ;
 ;
CHKDEL ;--> OK,SUM
 N ITRA,AHST,NOTSFMVC,SUMST
 ;
 S ITRA=$$CURTSHL^W4HZMST(HZM)-$$SHUL^W4HZMST(HZM)-$$SHULA^W4HZMST(HZM)
 S SUM=0,AHST=0
 ;
 I $$LVST^W3HZMST(JB,SH)=0 S AHST=$$AHST^W3HZMST(JB,SH) D
 .N SUMST S SUMST=QNDEL*$$MHST^W3HZMST(JB,SH)*(100-$$AHUZ^W3HZMST(JB))*.01
 .S NOTSFMVC=$$NOTSFMVC^W3HZMST(JB,SH)
 .S SUMST=SUMST*(100-AHST)*.01
 .S SUM=SUM+SUMST
 ;
 N SH1,A
 S SH1=SH F  S SH1=$O(@TMPORD@(SH1)) Q:SH1=""  I SH1 S A=$G(@TMPORD@(SH1)) Q:'$$LV(A)  D
 .N SUMST S SUMST=$S($$QNV(A)["*":QNDEL*$$QN2(A),1:QNDEL)
 .S SUMST=SUMST*$$MHST^W3HZMST(JB,SH1)*(100-$$AHUZ^W3HZMST(JB))*.01
 .I '$G(NOTSFMVC) S SUMST=SUMST*(100-AHST)*.01
 .S SUM=SUM+SUMST
 ;W "SUM="_SUM_" ITRA="_ITRA,!
 D PUT^%W3DEB("W4HZORD-DELNOMOD","SUM=SUM & ITRA=ITRA")
 D PUT^%W1PRM("DELROW","1:"_SUM)
 Q
 ;
 ;
DELNOMODMAIN ;
 N SIBA,SIBA1,I
 S SIBA=$$GET^W4TMPANS("DEL","CAUSEDEL")
 S SIBA1=""
 S:SIBA["::" SIBA1=$P(SIBA,"::",2),SIBA=$P(SIBA,"::")
 ;
 D PUT^%W3DEB("W4HZORD-DELNOMODMAIN","SH=SH & QNDEL=QNDEL & SIBA=SIBA & SIBA1=SIBA1 & SUG=SUG")
 ;
 D GORD,GMOVE,GREST K @GREST S SHREST=0
 ;
 I $$MYCHECK^W4PRM,$$CDST^W3HZMST(JB,SH)=$$MYCHECK^W4PRM D ^WMCCLDEL(SH,$$GETP^%W1PRM("HZM")) S SH1=0 Q
 ;
 S LAST=$O(@GORD@(99999),-1)
 S SHL=LAST+1
 N SHMV S SHMV=$O(@GMOVE@(99999),-1)+1
 ;
 I $G(MV) D
 .I $$BSLPAR($$CDST^W3HZMST(JB,SH)) Q
 .S @GMOVE@(SHMV)=$G(@GORD@(SH))
 ;
 I $$SHIHZUR D
 .S SHREST=SHREST+1
 .S @GREST@(SHREST)=$G(@GORD@(SH))
 ;
 I $$^W4QNR(QNDEL)=0 S QNDEL=0
 ;
 I '$$W4TS,'$$^W4CP D
 .S @GORD@(SHL)=$G(@GORD@(SH)) ; --- COPY MAIN ITEM
 .D SETQN(GORD,SHL,-QNDEL) ; -- MINUS MAIN ITEM IN NEW LINE
 .I 'SUG,'$G(MV) D SET^W4ITEND($$CD($G(@GORD@(SH))),-QNDEL) ; -- VERN V POOL ESLI NE VYSH S MITB I NE HAAVARA
 .D CLRMOD(GORD,SHL) ; --- UBRAT NOMOD V NOV STR ( BIT)
 .D CLRQNDIF(GORD,SHL) ; --- ZA4ISTIT QNDIF V NOV STR
 ;
 I $G(MV) D
 .D SETQN(GMOVE,SHMV,+QNDEL) ; -- NEW QN IN GMOVE
 .D CLRMODMV(GMOVE,SHMV)
 .D CLRQNDIF(GMOVE,SHMV)
 ;
 I $$SHIHZUR D
 .D SETQN(GREST,SHREST,+QNDEL) ; -- NEW QN IN GMOVE
 .D CLRMOD(GREST,SHREST)
 .D CLRQNDIF(GREST,SHREST)
 ;
 D BITMRG(SH,SHL,QNDEL)
 S SH1=SH+1
 I $$CDSTC^W3HZMST(JB,SH1) D CPCMNT
 ;
 N NPMVC
 S NPMVC=$$ITWASMVC^W4SALE(SH)
 I NPMVC D DELMVC(GORD,NPMVC)
 ;
 D CLRMVC2^W3MVC; -- 08/09/25
 D CLRMVC^WLMSALE; -- 08/09/25
 Q
 ;
 ;
W4TS(STAM) ;
 Q $G(W4ITDEL)
 ;
 ;
CPCMNT ;
 I '$$W4TS D
 .S SHL=SHL+1
 .S @GORD@(SHL)=$G(@GORD@(SH1)) ; --- COPY MAIN ITEM
 .D SETNOMOD(GORD,SHL,"")
 ;
 I $G(MV) D
 .S SHMV=SHMV+1
 .S @GMOVE@(SHMV)=$G(@GORD@(SH1))
 .D CLRMODMV(GMOVE,SHMV)
 .D CLRQNDIF(GMOVE,SHMV)
 ;
 I $$SHIHZUR D
 .S SHREST=SHREST+1
 .S @GREST@(SHREST)=$G(@GORD@(SH1))
 .D CLRMOD(GREST,SHREST)
 .D CLRQNDIF(GREST,SHREST)
 ;
 S SH1=SH1+1
 Q
 ;
 ;
SH1NEXT ;
 N SH2 F SH2=SH1+1:1:LAST Q:$$LVST^W3HZMST(JB,SH2)<2&'$$CDSTC^W3HZMST(JB,SH2)
 S SH1=SH2
 Q
 ;
 ;
DELNOMODADD ;
 ;------------------------- DEL ADDONS ----------------------------
 ; INPUT :
 ;      PREZA=2 - MOVE OR DEL PART OF MAIN ITEMS ( NOMULTY )
 ;      PREZA=1 - MOVE OR DEL MAIN ALL MAIN ITEMS
 ;      PREZA=0 - MULTY
 ;      SH - DELETED LINE NUMBER, SH1 - DELETED LINE ADDONS COUNTER
 ;      MV - MOVING ORDER
 ;      W4ITDEL - FROM ^W4ITDEL ( CHOICED ITEMS )
 ;         IF DELETING ALL AI ( PREZA=1 ) QNDIF NOT !
 ;-----------------------------------------------------------------
 ;
 D PUT^%W3DEB("W4HZORD-DELNOMODADD","PREZA=PREZA & SH=SH & SH1=SH1 & MV=MV & W4ITDEL=W4ITDEL ")
 D GORD,GMOVE,GREST
 N QNDIF,QNDIF1,QNDELT S (QNDIF1,QNDELT)=""
 ;
 N SHL S SHL=$O(@GORD@(99999),-1)
 N SHMV S SHMV=$O(@GMOVE@(99999),-1)
 N SHREST S SHREST=$O(@GREST@(99999),-1)
 ; ---- QNDIF - IF ITEM CHOICED FOR DELETING
 ; ---- IF NOT W4ITDEL ( CHOICED ITEMS ) NO LEVEL 2 ! ( W4AIN: 0 & 1 )
 N A
 ;
 F  Q:'($D(@GORD@(SH1))#2)  S A=$G(^(SH1)) Q:SH1>LAST  Q:$$LVST^W3HZMST(JB,SH1)=0  D  ; - TOSAFOT TO DELETED LINE
 .I $$CDC(A) S SH1=SH1+1 Q
 .N LVA S LVA=$$LV(A)
 .;
 .S QNDIF=$$QNDIF(A) ; --- QNDIF < 0 ;-- HOW MUCH ADDONS TO BE DEL (W4ITDEL)
 .;
 .I $D(W4ITDEL),$$EZI($G(CD0),SH)=1,QNDIF="" S PREZA=1
 .I $D(W4ITDEL),'QNDIF,PREZA'=1 D SH1NEXT Q  ; -- 24/11/18 LEV
 .;
 .N ITRA1 S ITRA1=$$ITRAST^W3HZMST(JB,SH1,TMPORDD)
 .;
 .I $$^W4QNR(ITRA1)'>0 S SH1=SH1+1 Q
 .I $$QNR^W3HZMST(JB,SH1,TMPORDD)'>0 S SH1=SH1+1 Q
 .
 .;;I $$LV(A)=1,'$$^W4AIN S QNDELT=$$ITRAST^W3HZMST(JB,SH1,TMPORDD) ; - ???
 .
 .I LVA=1 S QNDIF1=QNDIF
 .I LVA=2 S SH1=SH1+1 Q
 .
 .I $D(W4ITDEL),PREZA=2,QNDIF1'<0 S SH1=SH1+1 Q
 .
 .I '$$W4TS D
 ..S SHL=SHL+1
 ..S @GORD@(SHL)=$G(@GORD@(SH1)) ; -- COPY ADDONS LINE TO END
 .
 .I $G(MV) D
 ..S SHMV=SHMV+1
 ..S @GMOVE@(SHMV)=$G(@GORD@(SH1))
 ..D CLRMODMV(GMOVE,SHMV)
 ..D CLRQNDIF(GMOVE,SHMV)
 .I $$SHIHZUR D
 ..S SHREST=SHREST+1
 ..S @GREST@(SHREST)=$G(@GORD@(SH1))
 ..D CLRMOD(GREST,SHREST)
 ..D CLRQNDIF(GREST,SHREST)
 .;
 .N QNL S QNL=$$QNV($G(@GORD@(SHL))) ; - ADDONS QN BEFORE DEL
 .N QND S QND=QNDEL ; -- DEL UR 0
 .N MRG S MRG=$G(@GORD@("MRG",SH1))
 .;
 .I $$^W4EZI(CD0) D
 ..I QNL["*" S MRG=$G(MRG0)*$P(QNL,"*",2) Q
 ..S MRG=$G(MRG0)*(QNL\QN0) ; -- WAS \ITRA0
 .;
 .S QNL=$$^W4QNR(QNL)
 .;
 .I $G(ITRA0) S QNL=QND*((QNL-MRG)\ITRA0)
 .
 .I '$D(W4ITDEL) S QNDIF=$S(QNL>0:-QNL,Q:QNL)
 .
 .;
 .I '$$W4TS D
 ..D CLRMOD(GORD,SHL) ;-- DELETE @@ IN NEW LINE
 ..D CLRQNDIF(GORD,SHL) ;--- CLEAR QNDIF IN NEW LINE
 .
 .D DELNOMODEZA D SH1NEXT Q  ;-- DEL ALL ADDONS ^W4ITDEL
 Q
 ;
 ;
DELNOMODEZA ;--- UD-E ADDONS TO AI
 ; INPUT : SH1,
 ;         SHL
 ;----------------------------------------------------------------------------
 N A1
 ;
 I PREZA=2!(PREZA=0) D  Q  ; -- CHAST UD-E
 .N QNA S QNA=+QNDIF
 .;;S ^AA("W4HZOD-DELNOMODEZA","QNA")=QNA
 .;;S ^AA("W4HZOD-DELNOMODEZA","QND")=QND
 .N QNMV S QNMV=-QNA
 .;
 .N QNAR S QNAR=$$^W4QNR(QNA)
 .I QNAR=0 S QNA=0,QNMV=0
 .
 .I '$$W4TS D
 ..D SETQN(GORD,SHL,QNA) ; -- VSTAV MIN QN ( QNDIF < 0 )
 ..I $G(MV) D SETQN(GMOVE,SHMV,QNMV)
 ..I $$SHIHZUR D SETQN(GREST,SHREST,QNMV)
 ..I 'SUG,'$G(MV),'$$SHIHZUR D
 ...D SET^W4ITEND($$CD($G(@GORD@(SH1))),QNAR) ; -- VOZVR V POOL
 ..D CLRQNDIF(GORD,SHL)
 .
 .I '$$SHIHZUR D
 ..D CLRQNDIF(GORD,SH1)
 .I $G(CD0),'$$^W4EZAT(CD0)!$$^W4AIN Q
 .I QNAR<0 S QNAR=-QNAR
 .D BITMRG(SH1,SHL,QNAR)
 .I $$CDCI(SH1+1) D CPCMNT1 ; -- COMMENT
 .D DELNOMODC2(SH1,QNA) ; -- DEL SONS
 ;
 ;
 I PREZA=1 D  Q  ; -- DEL / MOVE ALL ADDONS
 .N ITRAT S ITRAT=$$ITRAST^W3HZMST(JB,SH1,TMPORDD)
 .I '$$^W4QNR(ITRAT) S ITRAT=0
 .I '$$W4TS D
 ..D SETQN(GORD,SHL,-ITRAT) ; --- ZAMINUSOVAT V NEW
 ..I $G(MV) D SETQN(GMOVE,SHMV,ITRAT)
 ..I $$SHIHZUR D SETQN(GREST,SHREST,ITRAT)
 ..I 'SUG,'$G(MV),'$$SHIHZUR D
 ...D SET^W4ITEND($$CD($G(@GORD@(SH1))),-ITRAT) ; -- VOZVR V POOL
 ..D CLRQNDIF(GORD,SHL)
 .
 .I $$CDCI(SH1+1) D CPCMNT1 ; -- COMMENT
 .I $G(CD0),'$$^W4EZAT(CD0)!$$^W4AIN Q
 .
 .D BITMRG(SH1,SHL,ITRAT)
 .D DELNOMODC2(SH1,ITRAT)
 Q
 ;
 ;
PROCQN2(SH2,A2,QNDELT) ;
 ; -- QND,QNDEL - QN DEL LV=0
 N QN2,QN20,QN21
 S QN2=$$QNV(A2),QN20=QN2
 I '$$^W4QNR(QN2) Q 0
 ;
 I QN20["*" S QN2=$P(QN20,"*",$L(QN20,"*"))
 ;
 I QN20'["*" D
 .N I1 S I1=$$PREVSH1^W3HZMST(JB,SH2,GORD)
 .N QN1 S QN1=$$QNST^W3HZMST(JB,I1,GORD)
 .I QN2\QN1*QN1=+QN2 S QN2=QN2\QN1
 ;
 S QN21=QNDELT_"*"_QN2
 I $E(QNDELT)'="-",$E(QN2)'="-",$E($P(QN2,"*",2))'="-" D
 .S QN21="-"_QN21
 ;
 I '$$^W4QNR(QN21) Q 0
 Q QN21
 ;
 ;
CPCMNT1 ;
 S SHL=SHL+1
 S @GORD@(SHL)=$G(@GORD@(SH1+1))
 D CLRQNDIF(GORD,SHL) ;--- CLEAR QNDIF
 D CLRMOD(GORD,SHL) ;-- DELETE @@
 ;
 I $G(MV) D
 .S SHMV=SHMV+1
 .S @GMOVE@(SHMV)=$G(@GORD@(SH1+1))
 .D CLRMODMV(GMOVE,SHMV) ;-- DELETE @@
 .D CLRQNDIF(GMOVE,SHMV) ;--- CLEAR QNDIF
 ;
 I $$SHIHZUR D
 .S SHREST=SHREST+1
 .S @GREST@(SHMV)=$G(@GREST@(SH1+1))
 .D CLRMOD(GREST,SHREST) ;-- DELETE @@
 .D CLRQNDIF(GREST,SHREST) ;--- CLEAR QNDIF
 ;
 S SH1=SH1+1
 Q
 ;
 ;
DELNOMODC2(SH1,QNDELT) ;--- DEL LEVEL 2 & COMMENTS
 N SH10 S SH10=SH1
 ;
 N SH2,QN2,QN20,QN21,A2
 ;
 S SH2=SH1 F  S SH2=$O(@GORD@(SH2)) Q:SH2=""  I SH2 S A2=$G(@GORD@(SH2)) Q:$$LV(A2)<2&'$$CDC(A2)  D
 .Q:$$LV(A2)<2
 .I $$QNR^W3HZMST(JB,SH2)'>0 S SH1=SH1+1 Q
 .
 .I '$$W4TS D
 ..S SHL=SHL+1
 ..S @GORD@(SHL)=$G(@GORD@(SH2))
 ..D CLRMOD(GORD,SHL) ;-- DELETE @@
 ..D CLRQNDIF(GORD,SHL) ;--- CLEAR QNDIF
 ..;
 ..S QN21=$$PROCQN2(SH2,A2,QNDELT)
 ..
 ..I '$$CDC(A2),'$$CDA(A2) D
 ...D SETQN(GORD,SHL,QN21)
 .
 .S SH1=SH1+1
 ;
 ;
 I $G(MV) D
 .I $$QNR^W3HZMST(JB,SH10)'>0 Q
 .
 .S SH2=SH10 F  S SH2=$O(@GORD@(SH2)) Q:SH2=""  I SH2 S A2=$G(@GORD@(SH2)) Q:$$LV(A2)<2&'$$CDC(A2)  D
 ..S SHMV=SHMV+1
 ..S @GMOVE@(SHMV)=$G(@GORD@(SH2))
 ..D CLRMODMV(GMOVE,SHMV) ;-- DELETE @@
 ..D CLRQNDIF(GMOVE,SHMV) ;--- CLEAR QNDIF
 ..S QN21=$$PROCQN2(SH2,A2,QNDELT)
 ..S QN21=$TR(QN21,"-","")
 ..I '$$CDC(A2),'$$CDA(A2) D
 ...D SETQN(GMOVE,SHMV,QN21)
 ;
 I $$SHIHZUR D
 .I $$QNR^W3HZMST(JB,SH10)'>0 Q
 .
 .S SH2=SH10 F  S SH2=$O(@GORD@(SH2)) Q:SH2=""  I SH2 S A2=$G(@GORD@(SH2)) Q:$$LV(A2)<2&'$$CDC(A2)  D
 ..S SHREST=SHREST+1
 ..S @GREST@(SHREST)=$G(@GORD@(SH2))
 ..D CLRMOD(GREST,SHREST) ;-- DELETE @@
 ..D CLRQNDIF(GREST,SHREST) ;--- CLEAR QNDIF
 ..S QN21=$$PROCQN2(SH2,A2,QNDELT)
 ..S QN21=$TR(QN21,"-","")
 ..I '$$CDC(A2),'$$CDA(A2) D
 ...D SETQN(GREST,SHREST,QN21)
 Q
 ;
 ;
BITMRG(SH,SHL,QNDEL)
 Q:'$G(QNDEL)
 N TS S TS=$$W4TS
 ;;W "SH="_SH_"  SHL="_SHL_"  QNDEL="_QNDEL ; ***
 I TS D  Q
 .S @GORD@("TS",SH,TS)=$G(@GORD@("TS",SH,TS))+QNDEL
 .S @GORD@("TS",SH)=$G(@GORD@("TS",SH))+QNDEL
 ;
 I '$$^W4CP D
 .S @GORD@("MRG",SH)=$G(@GORD@("MRG",SH))+QNDEL
 .S @GORD@("BIT",SHL)=$S($G(MN):$G(MLZ)_"*"_MN,1:$G(MLZ)_"*"_$G(MLZ))_"*"_$G(SIBA)_"*"_$$CNWEB^%L1FRM($G(SIBA1))_"*"_$H_"*"_$G(SUG)_"*"_$$^W4MYDVN_"*"_SH_":"_@GORD@("MRG",SH)
 Q
 ;
 ;
RESTNOMOD(SH,QNDEL,LAST) ;
 D PUT^%W3DEB("W4HZORD-RESTNOMOD","SH=SH & QNDEL=QNDEL & LAST=LAST")
 D GREST
 N SHL S SHL=$O(@GORD@(99999),-1)
 N I S I="" F  S I=$O(@GREST@(I)) Q:I=""  I I D
 .S SHL=SHL+1
 .M @GORD@(SHL)=@GREST@(I)
 K @GREST
 Q
 ;
 ;
EDITROW(SH) ;
 N PRL,A,LV,I S PRL=0
 D PUT^%W3DEB("W4HZORD-EDITROW","SH=SH")
 ;
 N GORD D GORD
 S SH=$$FINDSH(SH) Q:SH=""
 I SH=$O(@GORD@(9999),-1) S PRL=1
 I $P($G(@GORD@(SH)),"~")'=0 Q
 ;
 N GT S GT="^[$$^W3MAIN]TMPTF($$^%W1JB,3)"
 K @GT
 Q
 ;
 ;
CHANGE(SHCM) ;
 D TMPORD
 N SH,SH1,CM
 S SH=$P(SHCM,"~")
 S CM=$P(SHCM,"~",2) ; -- !!
 ;
 S SH=$$FINDSH(SH) Q:SH="" ""
 D PUT^%W3DEB("W4HZORD-CHANGE","SH=SH & CM=CM")
 ;
 N QNO S QNO=$$QNST^W3HZMST(JB,SH)
 D SETSH^W4ITEND(SH,CM)
 D SETQN(TMPORD,SH,CM) ; CM --> ST UR 0
 ;
 N CDM S CDM=$$CDI(SH)
 ;
 I $$LVI(SH)=0 D  ; --- HAZAGAT PARIT AL DISPLAY
 .N A S A=$G(@TMPORD@(SH))
 .N MYDVN S MYDVN=$$^W4MYDVN
 .N PORTDISP S PORTDISP=$$DISP^W4PLUK(MYDVN)
 .Q:'PORTDISP
 .D PCPAR^W4TX2DSP(PORTDISP,A)
 ;
 I $$LVI(SH)=0 D
 .N CD,LVI,CM1OLD S CD=$$CDI(SH),CM1OLD=""
 .
 .S SH1=SH F  S SH1=$O(@TMPORD@(SH1)) Q:SH1=""  I SH1 S LVI=$$LVI(SH1) Q:LVI=0  D
 ..N A S A=$G(^(SH1))
 ..I $$CDA(A) Q
 ..I $$CDC(A) Q
 ..I $$CDH(A) Q
 ..
 ..N CM1 S CM1=$$QNST^W3HZMST(JB,SH1)
 ..D
 ...I CM1["*" S CM1=CM_"*"_$P(CM1,"*",2,3) Q
 ...I CM1'["*" D  Q
 ....I LVI=1,'$$^W4EZAT(CD),'$$^W4AIN,$G(QNO) S CM1=CM_"*"_(CM1\QNO) Q
 ....S CM1=CM
 ..
 ..I LVI=1 S CM1OLD=CM1
 ..
 ..N MAIN S MAIN=$$MAIN^W4ITM(A)
 ..D PUT^W4ITM("QNM",CM,"A")
 ..S @TMPORD@(SH1)=A
 ..D SETSH^W4ITEND(SH1,CM1)
 ..D SETQN(TMPORD,SH1,CM1)
 ;
 N ST S ST=$G(@TMPORD@(SH))
 Q $J($$MH(ST)*$$QN1($$QNV(ST)),2,2)
 ;
 ;
CDIT(NS)
 D TMPORD
 N SH,CD,IT
 S SH=$$FINDSH(NS) Q:SH="" ";"
 S CD=$$CDI(SH) I CD="" Q ";"
 S IT=$$^W4ITEND(CD)
 Q CD_";"_IT
 ;
LAST0(STAM) ;
 D TMPORD
 N N S N=$O(@TMPORD@(9999),-1) I N="" Q ""
 I $P($G(^(N)),"~")=0 Q ^(N)
 F  S N=$O(@TMPORD@(N),-1) Q:N=""  Q:$P(^(N),"~")=0
 I N="" Q ""
 Q $G(@TMPORD@(N))
 ;
 ;
LASTAI(STAM)
 N TX S TX=$$LAST0 I TX="" Q 0
 N CD S CD=$P(TX,"~",2) I CD="" Q 0
 I $$DD^W4EZA(CD)!$$DD^W4EZT(CD) Q 1
 Q 0
 ;
 ;
BDIKA(TXT) ;
 Q:'$G(JB) 1
 N LI
 N STPAR S STPAR=$$LAST0^W3HZMST(JB) I STPAR="" Q 1
 S LI=$$LI^W3HZMST(JB) Q:'LI 1
 ;
 N VA
 I $P(TXT,"~")=0 S VA=$$^W3VLDADD(TXT) S:VA="" VA=0 I 'VA Q VA
 Q 1
 ;
 ;
STADD(TXT) ;
 Q $$STADD^W4STADD($G(TXT))
 ;
GETQN(STID)
 N IND S IND=$$FINDSH(STID) I 'IND Q "NOK"
 Q $$QNR^W3HZMST(JB,IND)
 ;
FINDSH(STID) ; -- STID = LV...
 ;;D PUT^%W3DEB("W4HZORD-FINDSH","STID=STID")
 D TMPORD
 N SH S SH=$E(STID,4,8) I SH="" Q "NOK"
 Q $$SHORD(SH)
 ;
SHORD(SH)
 N N S N=SH
 I $P($G(@TMPORD@(SH)),"~",10)="" Q SH
 I $P($G(@TMPORD@(SH)),"~",10)'=SH D
 .S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N Q:$P($G(^(N)),"~",10)=SH
 Q N
 ;
NOMOD(I) ;
 D TMPORD
 N A S A=$G(@TMPORD@(I))
 Q $$NOMODST(A)
 ;
NOMODST(A) ;
 I $$GETNOMOD(A)["@@" Q 1
 Q 0
 ;
CLRMOD(GORD,SHL) ;
 N CLR S CLR=""
 I $G(MV) S CLR=$S($$PCMV:"",1:"HZ")
 D SETNOMOD(GORD,SHL,CLR) ; --- UBRAT NOMOD V NOV STR ( BIT)
 Q
 ;
PCMV(STAM) ;
 I $$^W4CP Q 1
 I $G(@$$^W4PRM@("HZMHV"))=1 Q 1
 I $G(@$$^W4PRM@("HZMHV"))=3,$$GETP^%W1PRM("PCMV") Q 1
 Q 0
 ;
CLRMODMV(GMOVE,SHMV)
 N CLR S CLR="HZ"
 D SETNOMOD(GMOVE,SHMV,CLR)
 Q
 ;
SETNOMOD(GL,SH,VL)
 S VL=$G(VL)
 I $G(VL)'="HZ" S $P(@GL@(SH),"~",12)=VL
 I VL=""!(VL="HZ") S $P(@GL@(SH),"~",13)=""
 Q
 ;
GETNOMOD(A)
 Q $P(A,"~",12)
 ;
NOLASTMOD(STAM)
 N STPAR
 I $$^W4AIN D  Q $$NOMODST(STPAR)
 .S STPAR=$$GETP^%W1PRM("STPAR0")
 ;
 N LAST S LAST=$O(@$$^W4TMPORD@(99999),-1) I 'LAST Q 0
 Q $$NOMOD(LAST)
 ;
NOMODADD(PRM) ;
 D PUT^%W3DEB("W4HZORD-NOMODADD","PRM=PRM")
 N NST,CDADD
 S CDADD=$P($P(PRM,";",2),"~",2)
 I CDADD="" Q "NOK"
 S NST=$P(PRM,";")
 N NOM S NOM=$$FINDSH(NST) I 'NOM Q "NOK"
 N OK S OK=0
 N I F I=NOM+1:1 Q:'$$LVI(I)  I $$CDI(I)=CDADD S OK=I Q
 I 'OK Q "NOK"
 Q $$NOMOD(I)
 ;
CLRQNDIF(GLREF,IND) ;
 S $P(@GLREF@(IND),"~",11)=""
 Q
 ;
NOEDITMOD(I) ;
 N RES S RES=0
 N NOMOD S NOMOD=$$NOMOD(I) I NOMOD S RES=1
 I $$OTH S RES=1
 I $$CHNORD S RES=1
 I $$QNST^W3HZMST(JB,I)<0 S RES=2+NOMOD
 I $$ITRAST^W3HZMST(JB,I)'>0 S RES=4+NOMOD
 I $G(@$$^W4PRM@("EDMIN")),RES>1 S RES=0
 I 'RES,$$ZAG S RES=1
 Q RES
 ;
SVCMNT(PRM) ;
 N CD,CDCMNT
 S CDCMNT=$P(PRM,"-C",2)
 S CD=$P(PRM,"-")
 I CDCMNT="" Q
 I CD="" Q
 D PUT^%W1PRM("CDCMNT",CDCMNT_";;0;"_CD)
 Q
 ;
EZH(CD) ;
 I $G(CD)="" Q 0
 I $$D^W4EZH(CD) Q 1
 Q 0
 ;
PARENT(ID) ;
 I $G(ID)="" Q " "
 D TMPORD
 N SH S SH=$$FINDSH(ID)
 I 'SH Q " "
 N I F I=SH:-1:0 Q:$$LV($G(@TMPORD@(I)))=0
 I I=0 Q " "
 N A
 S A=$G(@TMPORD@(I))
 Q $P(A,"~",2)_";"_I_";"_$P(A,"~",10)
 ;
PARENTSET(ID) ;
 I $G(ID)="" Q " "
 I ID'["LV1" Q " "
 D TMPORD
 N SH S SH=$$FINDSH(ID)
 I 'SH Q " "
 N I F I=SH:-1:0 Q:$$LV($G(@TMPORD@(I)))=0  Q:$$CDA($G(@TMPORD@(I)))
 I I=0 Q " "
 I '$$CDA($G(@TMPORD@(I))) Q " "
 N A
 S A=$G(@TMPORD@(I))
 Q $P(A,"~",2)_";"_I_";"_$P(A,"~",10)
 ;
HNH(STAM) ;
 Q $$HNH^W4GETSUM(JB)
 ;
 N HZM S HZM=$$GET^%W1PRM("HZM")
 I '$$^W4ISORD(HZM) Q $J($$TOTHN*$$AHUZ^W3HZMST(JB)*.01,$$DR,$$DR)
 I $$D^W3TMPORD(JB)<11 Q $$HNH^W4HZMST(HZM)
 ;
 N HNHAH,HNH,HNH0
 I $$^W4ISORD(HZM) S HNHAH=$$AHUZ^W3HZMST(JB)
 I $G(HNHAH)="" S HNHAH=$$AHUZ^W4MENUBT
 ;
 S HNH=$$TOTHN*HNHAH*.01
 I $$^W4ISORD(HZM) D
 .S HNH=HNH+$$SLKHNH^W4PAYVW(HZM)+$$SHNH1^W4PAYVW(HZM) ;+$$HNH2^W4HZMST(HZM)
 Q $J(HNH,2,2)
 ;
TOTHN(STAM) ;
 Q $$TOTORD^W3HZMST(JB,"D")
 ;
GORD ;
 S GORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
 ;
GORDD ;
 S GORDD=$$^W4MAIN("TMPORDD")
 Q
 ;
GMOVE ;
 S GMOVE=$$^W4MAIN("TMPMV")
 Q
 ;
GREST ;
 S GREST=$$^W4MAIN("TMPRS")
 Q
 ;
HNHSHAA(CD) ;
 N NMB
 S HNHSHAA=""
 I '$G(CD) Q ""
 S NMB=$$GET^%W1PRM("NMB") Q:'NMB ""
 N ZMANK S ZMANK=$$DATCB^W3HZMST(JB)
 N LKHN S LKHN=$$LKHN^W3HZMST(JB)
 Q $$^W4HNHSHA(CD,NMB)
 ;
DISCCMST(MHT) ;
 W "<td class=""disccmst"">"
  D
  .I $L($G(A)),$$CDA(A)!$$CDH(A)!$$CDC(A) W "&nbsp;" Q
  .I $$^W4PRTBH($$CD(A)) W "&nbsp;" Q
  .I $G(HNST)!$G(HNST1) D
  ..N HNST0 S HNST0=HNST I $G(NOTSFMVC) S HNST0=""
  ..W $S($G(HNST0)&$G(HNST1):HNST0_"*"_HNST1,$G(HNST1):HNST1,$G(HNST0):HNST,1:"&nbsp;")
  ..W "<br>",!
  .W $S('$G(NOTSFMVC)&$L($G(CMST))&MHT:$$H2U^%L1FRM(CMST),1:"&nbsp;")
 W "</td>",! ; --- DISCOUNT PLACE
 Q
 ;
 ;
NODISCST()
 Q +$G(@$$^W4PRM@("NODISCST"))
 ;
PREPEDIT(NS) ;
 N NST
 S NST=+$$FINDSH^W4HZORD(NS)
 N TMPORD S TMPORD=$$^W4TMPORD
 N ST S ST=$G(@TMPORD@(NST))
 D PUT^%W1PRM("STPAR",ST)
 N CD S CD=$$CD(ST)
 ;
 D PUT^%W1PRM("SHID",NS)
 ;
 I $$^W4AIN&$$TSF(NST) D  Q
 .N STA,A S STA="",A=""
 .F I=NST-1:-1:1 S A=$G(@$$^W4TMPORD@(I)) Q:$$CDA(A)
 .I $$CDA(A) S STA=$$CD(A)_";"_$$CD($$^W4RSTPAR)_";"_$$QNV(A)_";"_$$MH(A)
 .I STA'="" D PUT^%W1PRM("STPAR40",STA)
 .D INITUR^W4MENU(5)  ; -- EDIT INTO AI ITEM+ADDONS
 ;
 I $$^W4AIN D  Q
 .D INITUR^W4MENU(4)  ; -- EDIT ITEM INTO AI
 ;
 I $$^W4EZAT(CD),$$LV(ST)=0,'$$^W4AIN D
 .D PUT^%W1PRM("STPAR00",ST)
 ;
 I $$^W4EZAT(CD) D  Q
 .D PUT^%W1PRM("SHID0",NS)
 .D KILL^%W1PRM("SHID")
 .D INITUR^W4MENU(3)
 .I $$SAVEIT^W4HZTSF(ST) ; -- !!!
 ;
 I $$TSF^W4HZORD(NST) D
 .D INITUR^W4MENU(3)
 ;
 Q
 ;
 ;
SHIHZUR(STAM) ;
 I +$$GET^W4TMPANS("DEL","DELETE?")=2 Q 1
 Q 0
 ;
MV(STAM) ;
 I $G(MV) Q 1
 I $$SHIHZUR Q 1
 Q 0
 ;
SENDED(I,COL) ;
 I '$G(COL) S COL=7
 D TMPORD
 N DATO,TIMEO,TIMEN,TIMEFIRE,I0
 N IO S IO=$O(@TMPORD@(I),-1) Q:'IO
 F I0=IO:-1:0 Q:'$$LVI(I0)
 I 'I0 Q
 I '$$NOMOD(I0),$$ZAHI^W4PRM'=2 Q
 S TIMEO=$P($G(@TMPORD@("ST",I0)),"\",2)
 S DATO=$P($G(@TMPORD@("ST",I0)),"\",5)
 I DATO S DATO=$ZD(DATO,"DD.MM.YY")
 N MLZRO S MLZRO=$P($G(@TMPORD@("ST",I0)),"\",1)
 S TIMEN=""
 I I D
 .S TIMEN=$P($G(@TMPORD@("ST",I)),"\",2)
 .S TIMEFIRE=$P($G(@TMPORD@("ST",I)),"\",3)
 ;
 ;
 I $L(TIMEO),TIMEO'=TIMEN D
 .W "<tr style=""text-align:center;background-color:grey;color:white;font-weight:bold"" >"
 . W "<td colspan="""_COL_""">"_$$^%W1DICT("SENDED2PRINT",TIMEO_" "_DATO)_$$NBSP^%L1FRM(3)
 . W "<span style=""font-size:"_$$^W3FSZ(10)_""">"_$$H2U^%L1FRM($$^W4NAME(MLZRO))_"</span>"
 .W "</tr>",!
 Q
 ;
 ;
FIRE(I,COL) ;
 I '$G(COL) S COL=7
 D TMPORD
 N A S A=$G(@TMPORD@("FIRE","SH",I))
 N TIMEFIRE S TIMEFIRE=$P(A,";")
 N FIREIND S FIREIND=$P(A,";",2)
 S A=$G(@TMPORD@("NOFIRE","SH",I))
 N NOTIMEFIRE S NOTIMEFIRE=$P(A,";")
 N NOFIREIND S NOFIREIND=$P(A,";",2)
 ;
 I FIREIND,FIREIND<NOFIREIND!'NOFIREIND D PRINTFIRE I NOFIREIND D PRINTNOFIRE
 I NOFIREIND,NOFIREIND<FIREIND!'FIREIND D PRINTNOFIRE I FIREIND D PRINTFIRE
 ;
 Q
 ;
 ;
NAMEMDP(MDP) ;
 Q $P($G(@$$^W4PRM@("MDP",MDP)),"\",4)
 ;
PRINTFIRE ;
 I TIMEFIRE'="" D
 .W "<tr style=""text-align:center;background-color:red;color:white;font-weight:bold"" >"
 . W "<td colspan="""_COL_""">"_$$^%W1DICT("FIRE",TIMEFIRE)
 . I FIREIND S MDPL=$$SPA^%L1FRM($G(@TMPORD@("FIRE","TIME",FIREIND))) I $L(MDPL) D
 ..N J F J=1:1:$L(MDPL,",") D
 ...N MDP S MDP=$P(MDPL,",",J) Q:MDP=""
 ...W "&nbsp;&nbsp;&nbsp;" ; W "<br>"
 ...W "<span style=""font-size:"_$$^W3FSZ(8)_""" >"_$$H2U^%L1FRM($$NAMEMDP(MDP))_"</span>"
 . W "</td>",!
 .W "</tr>",!
 Q
 ;
PRINTNOFIRE ;
 I NOTIMEFIRE'="" D
 .W "<tr style=""text-align:center;background-color:black;color:yellow;font-weight:bold"" >"
 . W "<td colspan="""_COL_""">"_$$^%W1DICT("NOFIRE",NOTIMEFIRE)
 . I NOFIREIND S MDPL=$$SPA^%L1FRM($G(@TMPORD@("NOFIRE","TIME",NOFIREIND))) I $L(MDPL) D
 ..N J F J=1:1:$L(MDPL,",") D
 ...N MDP S MDP=$P(MDPL,",",J) Q:MDP=""
 ...W "&nbsp;&nbsp;&nbsp;" ; W "<br>"
 ...W "<span style=""font-size:"_$$^W3FSZ(8)_""" >"_$$H2U^%L1FRM($$NAMEMDP(MDP))_"</span>"
 . W "</td>",!
 .W "</tr>",!
 Q
 ;
FIRSTNEW(STAM) ;
 I $$GET^%W1PRM("FIRSTNEW") Q 1
 Q 0
 ;
CONDORD(NMB)
 Q $$CONDORD^W4HZORHD(NMB)
 ;
PRMANA1(STAM) ;
 Q $$PRMANA1^W4HZORHD
 ;
AIN(STAM) ;
 Q $$^W4AIN
 ;
PREZAT(A) ;
 I $$PREZAT^W3HZMST(A),'$$^W4AIN Q 1
 Q 0
 ;
DELMAINAI(STAM) ;
 N PRM S PRM=$$GETP^%W1PRM("DELMAINAI")
 Q +PRM
 ;
BSLPAR(PAR) ;
 Q $$BSLPAR^W4CDSRV(PAR)
 ;
SETCHNLINE(I) ; 
 N (JB,%ARG,I)
 N RES
 I $$GETP^%W1PRM("CHNORD1")="" D  Q 1
 .D PUT^%W1PRM("CHNORD1",I)
 ; 
 S MVLN=$$GETP^%W1PRM("CHNORD1")
 S RES=$$SWAP^W4MVLINE("LV0"_I_";LV0"_MVLN)
 D KILL^%W1PRM("CHNORD1")
 Q 2
 ;
BGCMVL(STAM) ;
 Q "#FFFB88" 
 ;
EZI(CD,SH) ; 
 N EZI S EZI=$$^W4EZI(CD)
 I EZI Q EZI
 N LV S LV=$P($G(@$$^W4TMPORD@(SH)),"~")
 N NXST S NXST=$G(@$$^W4TMPORD@(SH+1)) 
 N NXLV S NXLV=$P(NXST,"~")
 N NXCD S NXCD=$P(NXST,"~",2)
 N NXST2 S NXST2=$G(@$$^W4TMPORD@(SH+2)) 
 N NXLV2 S NXLV2=$P(NXST2,"~")
 I NXLV>LV,NXCD'["-C" Q 1
 I NXLV>LV,NXCD["-C",NXLV2>LV Q 1
 Q 0
 ;
 ;
CHNQNMVC(PRM)
 N QNNEW S QNNEW=1 
 I PRM[";" S QNNEW=$P(PRM,";",2)
 S PRM=$P(PRM,";")
 ;
 N LAST,IND,SH,ST
 S SH=$$FINDSH(PRM) I SH="" Q -.5
 S ST=$G(@TMPORD@(SH))
 ;
 ;;S ^AA("W4HZORD-CHNQNMVC","PRM")=PRM
 ;;S ^AA("W4HZORD-CHNQNMVC","SH")=SH
 ;
 I PRM["LV0" D
 .N GORD D GORD
 .N NPMVC S NPMVC=$$ITWASMVC^W4SALE(SH)
 .S ^AA("W4HZORD-CHNQNMVC","NPMVC")=NPMVC
 .I NPMVC D DELMVC(GORD,NPMVC)
 .
 .I '$$NOMOD^W3HZMST(JB,SH) D  Q
 ..S $P(@GORD@(SH),"~",5)=QNNEW
 ..D SETSH^W4ITEND(SH,"-")
 .
 .D DELROW(PRM)
 .D NEWST^W4HZTSF(ST,QNNEW)
 Q 1
 ;
 ; 
DELMVC(GORD,NPMVC)
DELMVC1 N A1 S A1=$G(@GORD@(NPMVC+1))
 I $$CDC(A1) D DELSEQ(GORD,NPMVC+1)
 D DELSEQ(GORD,NPMVC)
 K @GORD@("MVC"_$$GETP^%W1PRM("MVC"))
 S NPMVC=$$ITWASMVC^W4SALE(NPMVC)
 I 'NPMVC Q 
 G DELMVC1
 ;
QNSTG(NS) ;
 I '$$GETP^%W1PRM("STAGE") Q 0
 D TMPORD
 N IND I $E(NS,1,2)="LV" S IND=+$E(NS,4,8)
 I $E(NS,1,2)="QN" S IND=+$E(NS,5,9)
 N SH S SH=$$SHORD(IND)
 ;;S ^AA("W4HZORD-QNSTG","SH")=SH
 I 'SH Q 0
 N STGIT S STGIT=$$STGIT^W3HZMST(JB,SH)
 ;;S ^AA("W4HZORD-QNSTG","STGIT")=STGIT
 I 'STGIT Q 0
 Q $J(STGIT,3,3)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

