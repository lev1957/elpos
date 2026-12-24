W3HZORD(TXT) ; [ 02.04.26 10:40 ] [ 18.03.26 15:46 ] [ 17.03.26 08:26 ] 
 N (JB,%ARG,TXT,BACK)
 I '$D(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:'$G(JB)
 ;
 K @$$^W4MAIN("TMPPAY")
 ;
 S MSD=$$GET^%W1PRM("MSD")
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 D PUT^%W3DEB("W3HZORD","TXT=TXT & MSD=MSD & BACK=BACK & %ARG=[%ARG")
 ;
 I $$^W4ELPOS,$$LMAM^W4PRM,$$LMAM="" D PUT^%W1PRM("LMAM",1)
 ;
 N W3HZORD S W3HZORD=""
 ;
 K TXT
 ;
 S CUR=0
 ;
 D TMPORD,TMPORD1
 ;
 D TESTCOUP^W3MVC ; -- BDIKAT KUPONIM
 ;
 I $G(@TMPORD@("BACK"))=2 D COPYOLD ; -- ? COPY FROM OLD ORDER
 ;
 I $D(@$$^W4TMPORD)<10,$$^W6,$$GETP^%W1PRM("HZM")>0 D
 .S A=$$^W4GETHZ($$GETP^%W1PRM("HZM"))
 ;
 D PUT^%W1PRM("SHOWORD",1)
 ;
VIEW ;
 N CD0,CD1
 W "<form>",!
 W "<div align=""center"" id=""divord"" "
 ;;W " dir="""_$$^%W1DIR_""""
 W " style=""height:98%;overflow:auto;"
 W """"
 W ">",!
 ;
 I $$^W4SMALL D SMALLBUT W "<br>",!
 ;
 I $$^W4ELPOS,'$$^W6 D
 .I $$LMAM^W4PRM D SHOWPRMAM
 .W "<br>"
 .W "<span dir="""_$$^%W1DIR_""" style=""color:red"">"_$$^%W1DICT("TOMOVELINECLICKCODE")_"</span>"
 ;
 N MKRPZM S MKRPZM=0
 S MKRPZM=$$MAGIAPIZUIM^W4HZORHD
 I MKRPZM D SHOWPIZUIM^W4HZORHD(MKRPZM)
 ;
 W "<table id=""TblOrd"" width=""98%"" border=""0"""
 W " class=""bgtblord"""
 W " cellspacing="""_$S($$^W4SMALL:0,1:1)_""""
   W " dir="""_$$^%W1DIR_""" "
 W ">",!
 ;
 D THKOT
 ;
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 ;
 I $$^W4MSD(NMB),'$O(@TMPORD@(99999),-1),'$$^W4SMALL,'$$^W6 D  ; -- TABLE HISTORY
 . W "<tr><td colspan=""8"">"
 .  W "<input type=""button"" "
 .  W "style=""height:"_$$^W4KF(50)_"px;width:100%;text-align:center;color:darkred;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";cursor:pointer"" "
 .  W "value="""_$$^W4DICTHS(NMB)_""" "
 .  W $$^W4TOUCH_"=""TableHistory()"" >"
 . W "</td></tr>",!
 ;
 S FLA=0,FLED=0,CD0="",ST0="" ;
 ;
 N I F I=1:1 Q:'$D(@TMPORD@(I))  D
 .N A S A=$G(^(I))
 .N CD S CD=$$CD(A)
 .S $P(@TMPORD@(I),"~",10)=I
 .
 .I $$LV(A)=0 D STLV0(A,I) ; --------------------------  ITEMS
 .
 .I $$LV(A) D STLV1(A,I) ; -------------- ADDITIONS ---------
 ;
 I $$^W4SMALL D SMALLTOT
 ;
 W "</table>",!
 W "<br>",!
 ;
 I '$$ONLINE^W4DLVCSR,$$ISPRTBH D
 .W "<span style=""color:red"
 . I $$^W4SMALL W ";font-size:"_$$^W3FSZ
 .W """ dir="""_$$^%W1DIR_""">"
 . W $$^%W1DICT("SIGNEDITEMSNODISCOUNT")
 .W "</span><br>",!
 ;
 I $$^W4SMALL D
 .W "<br>",!
 .D SMALLBUT
 ;
 W "</div>",!
 W "</form>",!
 ;
 D SCRIPTDOWN
 ;
 K BACK,%ARG("BACK")
 Q
 ;----------------------- END BODY ------------------
 ;
TMPORD S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
TMPORD1 S TMPORD1="^[$$^W3MAIN]TMPORD1(JB)"
 Q
 ;
BGED(SH) ;
 N LV,CD
 S LV=$$LVST^W3HZMST(JB,SH)
 S CD=$$CDST^W3HZMST(JB,SH)
 I LV=0,CD,$$DELIM^W4P(CD) Q $$^W4DLMSTL
 I LV=0,CD,$$DLM^W4P(CD) Q $$DLM^W4DLMSTL
 I $$MVC2^W3HZMST(JB,SH) Q " style=""background-color:magenta;color:orange"""
 I $$COUP^W3HZMST(JB,SH) Q " style=""background-color:magenta;color:orange"""
 I $$QNST^W3HZMST(JB,SH)<0 Q " style=""background-color:pink"""
 I $$NOMOD^W3HZMST(JB,SH) Q " style=""background-color:white"" "
 I $G(FLED) Q " style=""background-color:yellow;color:black"""
 Q ""
 ;
TDBG(STAM) ;
 N LV,CD,QN
 S LV=$$LVST^W3HZMST(JB,+$G(I))
 S CD=$$CDST^W3HZMST(JB,+$G(I))
 S QN=$$QNST^W3HZMST(JB,+$G(I))
 I LV=0,CD,$$DELIM^W4P(CD) Q $$^W4DLMSTL
 I LV=0,CD,$$DLM^W4P(CD) Q $$DLM^W4DLMSTL
 I QN<0 Q " style=""background-color:pink"" "
 I $$NOMOD^W3HZMST(JB,+$G(I)) Q " class=""tdnomod"" "
 I '$G(FLED) Q " class=""tdbgord"""
 Q ""
 ;
TDBG1(STAM) ;
 I $$NOMOD^W3HZMST(JB,+$G(I)) Q " class=""tdnomod"" "
 I '$G(FLED) Q " class=""tdbgord"""
 Q ""
 ;
STYLEMVC2(I) ;
 I '$G(FLED),$$MVC2^W3HZMST(JB,I)!$$COUP^W3HZMST(JB,I) D  Q
 .W ";background-color:pink"
 ;
 I $G(FLED),$$MVC2^W3HZMST(JB,I) W ";background-color:yellow"
 Q
 ;
 ;
IMGED(I) ;
 D TMPORD
 I $$COUP^W3HZMST(JB,I) Q
 N CD S CD=$P($G(@TMPORD@(I)),"~",2)
 I $$^W4CDSRV(CD) Q
 I $$NOMOD^W3HZMST(JB,I) Q
 I $$QNST^W3HZMST(JB,I)<0 Q
 ;
 N STP,NMB
 S STP=$$^W4CLWTXT($P($G(@TMPORD@(I)),"~",2,25))
 S NMB=$$GETP^%W1PRM("NMB")
 ;
 W " <img src="""_$S($$^W6:"w4edit.jpg",$$SFC^W3CSS!($$COLOR^W3CSS="RW"):"w3edit.jpg",1:"w3editb.jpg")_""" "
 W "alt="""_$$^%W1DICT("EDIT")_""" "
 D
 .I $$^W6 W " width=""40"" height=""40"" " Q
 .I $$^W4SMALL W " width=""35"" height=""35"" "
 W "onClick="""_$$EDITLINE(NMB,I)_""" />"
 Q
 ;
EDITLINE(NMB,I) ;
 Q "EditRowOrd('LV0"_I_"','"_I_"','"_NMB_"')"
 ; 
LV(A) ;
 N LV
 S LV=$$H2U^%L1FRM($P(A,"~",1))
 I LV="" Q "&nbsp;"
 Q LV
 ;
CD(A) ;
 N CD
 S CD=$P(A,"~",2)
 I CD="" Q "&nbsp;"
 Q CD
 ;
CDA(A) ;
 I $E($$CD(A))="A" Q 1
 Q 0
 ;
CDH(A) ;
 I $E($$CD(A))="H" Q 1
 Q 0
 ;
CDC(A) ;
 I $$CD(A)["-C" Q 1
 Q 0
 ;
NAM(A) ;
 N NM
 S NM=$$CNWEB^%L1FRM($P(A,"~",3))
 I $$^%W1LNG="E" S NM=$$VWENG^%L1FRM(NM)
 S NM=$$H2U^%L1FRM(NM)
 I NM="" Q "&nbsp;"
 Q NM
 ;
SHOWMH(A)
 I $$^W4CDSRV($$CD(A)) Q "&nbsp;"
 N MH S MH=$$MHL(A)
 I $$PRTBH(A),'$$^W4SMALL S MH=MH_"<span style=""color:red"">*</span>"
 Q MH
 ;
MH(A) ;
 N MH
 S MH=$P(A,"~",4)
 I MH="" Q "&nbsp;"
 Q MH
 ;
MHL(A) ;
 N AHMAM,MH S MH=$$MH(A)
 S AHMAM=$$GETP^%W1PRM("AHMAM")
 I $$LMAM S MH=$J(MH*100/(100+AHMAM),2,2)
 Q MH
 ;
PRTBH(A) ;
 N CD S CD=$$CD(A) I CD="" Q 0
 I $$^W4PRTBH(CD) Q 1
 Q 0
 ;
ISPRTBH(STAM)
 N I,A,OK S OK=0
 F I=1:1 Q:'$D(^[$$^W3MAIN]TMPORD(JB,I))  D  Q:OK
 .S A=$G(^(I))
 .I $$PRTBH(A) S OK=1
 Q OK
 ;
QN(A) ;
 I $$CDC(A) Q "&nbsp;"
 I $$CDH(A) Q "&nbsp;"
 N QN
 S QN=$P(A,"~",5)
 I QN["*",$P(QN,"*")=1 S QN=$P(QN,"*",2)
 I QN="" Q "&nbsp;"
 Q QN
 ;
CMNT(A) ;
 N CMNT
 S CMNT=$$H2U^%L1FRM($$CNWEB^%L1FRM($P(A,"~",7)))
 I CMNT="" Q "&nbsp;"
 Q CMNT
 ;
TIP(T)
 N CT
 S CT=$P(T,"~")
 I CT'["-",$E(CT)="A" Q "A"
 I CT["-" S CT=$P(CT,"-",2) I $E(CT)="C" Q "C"
 Q ""
 ;
QNTD(SH) ;
 Q "QN"_SH
 ;
QNTDI(SH) ;
 Q "QNID"_SH
 ;
NMTDD(SH) ;
 Q "DL"_SH
 ;
NMTDDI(SH) ;
 Q "DLID"_SH
 ;
NOMOD(SH) ;
 N GORD S GORD="^[$$^W3MAIN]TMPORD(JB)"
 S SH=$$FINDSH(SH) I 'SH  Q 0
 Q +$$NOMOD^W3HZMST(JB,SH)
 ;                        
 ;
DELROW(SH) ; ---- BITUL SHURAT PARIT KOLEL TOSAFOT
 N PRL,A,LV,I S PRL=0
 D PUT^%W3DEB("W3HZORD","DELROW-SH=SH")
 ;
 N GORD S GORD="^[$$^W3MAIN]TMPORD(JB)"
 S SH=$$FINDSH(SH) Q:SH=""
 I SH=$O(@GORD@(9999),-1) S PRL=1
 I $P($G(@GORD@(SH)),"~")'=0 Q
 ;
 I $$MVC2^W3HZMST(JB,SH) K @GORD@("MVC2")
 D CLRCOUP
 ;
 D DEL^%L1GSEQ(GORD,SH)
 D SET^W4ITEND($$CDST^W3HZMST(JB,SH),-$$QNR^W3HZMST(JB,SH))
 ;
 F  Q:'$D(@GORD@(SH))  Q:$P($G(@GORD@(SH)),"~")=0  D
 .D DEL^%L1GSEQ(GORD,SH)
 .D SET^W4ITEND($$CDST^W3HZMST(JB,SH),-$$QNR^W3HZMST(JB,SH))
 ;
 S A=$G(@GORD@(SH))
 ;
 S A0=$G(@GORD@(SH-1))
 I $$CD(A0)="A",$E(A)="A",SH>1 D DEL^%L1GSEQ(GORD,SH-1) S SH=SH-1
 Q
 ;
 ;
EDITROW(SH) ;
 N PRL,A,LV,I S PRL=0
 D PUT^%W3DEB("W3HZORD","EDIT-SH=SH")
 ;
 N GORD S GORD="^[$$^W3MAIN]TMPORD(JB)"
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
 N SH,SH1,CM,CMOLD,CM1OLD
 ;
 S SH=$P(SHCM,"~"),CM=$P(SHCM,"~",2)
 S SH=$$FINDSH(SH) Q:SH=""
 D PUT^%W3DEB("W3HZORD","CHANGE-SH=SH & CHANGE-CM=CM")
 ;
 N CMOLD S CMOLD=$$QNR^W3HZMST(JB,SH)
 ;
 S $P(@TMPORD@(SH),"~",5)=CM
 ;
 I $P(@TMPORD@(SH),"~")=0 D
 .N A
 .F SH1=SH+1:1 Q:'$D(@TMPORD@(SH1))  S A=$G(^(SH1)) Q:$P(A,"~")=0  D
 ..I $$CDA(A) Q
 ..N CM1,CM1OLD S CM1OLD=$$QNST^W3HZMST(JB,SH1),CM1=CM1OLD
 ..I CM1OLD["*" S CM1=CM_"*"_$P(CM1OLD,"*",2)
 ..I CM1OLD'["*" S CM1=CM_"*"_CM1OLD
 ..I CM1["*",$P(CM1,"*",2),$P(CM1,"*")=1 S CM1=$P(CM1,"*",2)
 ..S $P(@TMPORD@(SH1),"~",5)=CM1
 Q
 ;
 ;
CHANGEDISC(SHDS) ;
 N TMPORD D TMPORD
 N SH,SH1
 S SH=$P(SHDS,"~") Q:'SH
 Q:'$D(@TMPORD@(SH))
 ;
 S DISC=$P(SHDS,"~",2)
 ;
 S $P(@TMPORD@(SH),"~",6)=DISC
 Q
 ;
 I $P(@TMPORD@(SH),"~")=0 D
 .N A
 .F SH1=SH+1:1 Q:'$D(@TMPORD@(SH1))  S A=$G(^(SH1)) Q:$P(A,"~")=0  D
 ..I $$NOCD(A) Q
 ..S CD=$$CD(A)
 ..I $D(@$$^W4GL("PRTBH")@(CD)) Q
 ..S $P(@TMPORD@(SH1),"~",6)=DISC
 Q
 ;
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
 I $D(@$$^W4GL("P1EZA")@(CD))!$D(@$$^W4GL("P1EZT")@(CD)) Q 1
 Q 0
 ;
 ;
BDIKA(TXT) ;
 Q:'$G(JB) 1
 ;;Q:$$^W3MENU 1
 N LI
 N STPAR S STPAR=$$LAST0^W3HZMST(JB) I STPAR="" Q 1
 S LI=$$LI^W3HZMST(JB) Q:'LI 1
 ;
 N VA
 I $P(TXT,"~")=0 S VA=$$^W3VLDADD(TXT) S:VA="" VA=0 I 'VA Q VA
 Q 1
 ;
 ;
SEDERKV ;
 D TMPORD
 N I,J,N,K S J=0
 N LI S LI=$$LI^W3HZMST(JB) I 'LI Q
 I $$LVST^W3HZMST(JB,LI)=0 Q
 N N0 S N0=$$LASTI0^W3HZMST(JB) Q:'N0
 N GR,GR1
 F I=N0+1:1 Q:'$D(@TMPORD@(I))  D
 .S J=J+1,GR(J)=^(I)
 ;
 S GR($O(GR(999),-1),"LAST")=""
 ;
 Q:$D(^[$$^W3MAIN]TMPTF($$^%W1JB,3))<10
 N PAR S PAR=$$CDST^W3HZMST(JB,N0)
 Q:$G(^[$$^W3MAIN]TMPTF($$^%W1JB,3))'=PAR
 N BGA,STA
 S BGA=0,STA=""
 S N="" F  S N=$O(^[$$^W3MAIN]TMPTF($$^%W1JB,3,N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S CDTF=$$CD^W3TMPTF(A)
 .I $E(CDTF)="A" S BGA=N,STA=A Q
 .F J=1:1 Q:'$D(GR(J))  D
 ..N OK S OK=0
 ..I $P(GR(J),"~",2)=CDTF D  Q:OK
 ...M GR1(N)=GR(J) S OK=1
 ...I BGA S GR1(N,"A")=STA S BGA=0,STA=""
 ;
 D PUT^%W3DEB("W3HZORD","GR1=[GR1")
 ;
 F I=N0+1:1 Q:'$D(@TMPORD@(I))  K ^(I)
 S K=0
 ;
 S N="" F  S N=$O(GR1(N)) Q:N=""  D
 .I $D(GR1(N,"A")) S K=K+1,@TMPORD@(N0+K)="1~"_GR1(N,"A")
 .S K=K+1,@TMPORD@(N0+K)=GR1(N)
 .I $D(GR1(N,"LAST")) S CUR=N0+K
 Q
 ;
 ;
STADD(TXT) ;
 I $P(TXT,"~",2),$P(TXT,"~",4),$P(TXT,"~",5) D CLRCOUP
 D TMPORD
 D PUT^%W3DEB("W3HZORD","STADD-TXT=TXT")
 N CD S CD=$P(TXT,"~",2) Q:CD=""
 N OK S OK=0
 ;
 S $P(TXT,"~",3)=$$CNWEB^%L1FRM($P(TXT,"~",3)) ; -- NAME
 ;
 N ST S ST=$P(TXT,"~",1,4)_"~"
 S ST=ST_$S($$TIP(CD)="C":"",$P(TXT,"~",5):$P(TXT,"~",5),1:1)
 I $P(TXT,"~",7)'="" S $P(ST,"~",7)=$P(TXT,"~",7)
 ;
 I $$MVC^W3ST(TXT)="MVC2"!($$MVC^W3ST(TXT)["COUP") D
 .D SETMVC^W3ST("ST",$$MVC^W3ST(TXT))
 ;
 N HRKV S HRKV=$$SPA^%L1FRM($$HRA^W4P(CD))
 I HRKV'?.P S $P(ST,"~",7)=HRKV
 ;
 N HN S HN=$$^W4HNHSHA(CD,$$NMB^W3HZMST(JB))
 I HN S $P(ST,"~",6)=HN
 ;
 I $$PRCVAR^W4P(CD) D PUT^%W1PRM("STPAR",ST) Q
 S @TMPORD@($O(@TMPORD@(99999),-1)+1)=ST
 Q
 ;
 ;
FINDSH(SH) ;
 D TMPORD
 S SH=$E(SH,4,8) I 'SH Q 0
 N N S N=SH
 I $P($G(@TMPORD@(SH)),"~",10)'=SH D
 .S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  Q:$P($G(^(N)),"~",10)=SH
 Q N
 ;
COPY(JB) ;
 D TMPORD
 K @TMPORD@("S")
 N NMB S NMB=$P(@TMPORD,"~",1)
 N LKHN S LKHN=$P(@TMPORD,"~",27)
 I NMB["!" D
 .S $P(@TMPORD,"~",1)=$TR(NMB,"-! ","")
 I LKHN["!" D
 .S LKHN=$TR(LKHN,"!-, ","")
 .S $P(@TMPORD,"~",27)=LKHN
 I $G(CODE)=""!($G(CODE)["!") S CODE=LKHN D PUT^%W1PRM("CODE",CODE)
 S $P(@TMPORD,"~",4)=""
 S $P(@TMPORD,"~",5)=""
 S $P(@TMPORD,"~",6)=""
 S $P(@TMPORD,"~",7)=""
 S $P(@TMPORD,"~",8)=""
 S $P(@TMPORD,"~",9)=""
 S $P(@TMPORD,"~",11)=""
 S $P(@TMPORD,"~",21)=""
 S $P(@TMPORD,"~",35)=""
 S $P(@TMPORD,"~",38)=""
 N I
 S PAR0=""
 F I=1:1 Q:'$D(@TMPORD@(I))  D
 .N UR S UR=$P($G(^(I)),"~",1)
 .N PAR S PAR=$P($G(^(I)),"~",2)
 .S $P(@TMPORD@(I),"~",3)=$$SHEM^W4P(PAR)
 .I UR=0 S $P(@TMPORD@(I),"~",4)=$$MH^W4P(PAR),PAR0=PAR
 .I UR=1,$D(@$$^W4GL("P1EZA")@(PAR0))!$D(@$$^W4GL("P1EZT")@(PAR0))'="",$D(@$$^W4GL("MHT")@(PAR0,PAR)) D  Q
 ..N MH S MH=^(PAR) S $P(@TMPORD@(I),"~",4)=MH
 .I UR=1,$D(@$$^W4GL("P1EZA")@(PAR0))!$D(@$$^W4GL("P1EZT")@(PAR0))'="",'$D(@$$^W4GL("MHT")@(PAR0,PAR)) D  Q
 ..S $P(@TMPORD@(I),"~",4)=0
 .I UR=1,$D(@$$^W4GL("P1EZR")@(PAR0)) D  Q
 ..S $P(@TMPORD@(I),"~",4)=0
 .I UR=1,$D(@$$^W4GL("P1EZI")@(PAR0)) D  Q
 ..S $P(@TMPORD@(I),"~",4)=$$MH^W4P(PAR)
 F I=1:1 Q:'$D(@TMPORD@(I))  D
 .S $P(@TMPORD@(I),"~",4)=$J($P($G(@TMPORD@(I)),"~",4),2,2)
 Q
CLASSTH(STAM) ;
 Q " class=""tblordhd"" style=""font-size:"_$$^W3FSZ(12)_""""
 ;
 ;
CLRCOUP ;
 N I,MVC
 F I=1:1 Q:'$D(@$$^W3TMPORD@(JB,I))  D
 .S MVC=$$MVC^W3HZMST(JB,I)
 .I MVC["COUP" D
 ..D DEL^%L1GSEQ($$^W3TMPORD_"(JB)",I)
 ..K @$$^W3TMPORD@(JB,MVC)
 Q
 ;
W3DEL(STAM) ;
 N BG
 S BG=$$BGTBLORD^W3CSS
 ;
 I $$WW^W6 Q "w4del20.png"
 I $$FUNC^%LCASE(BG)="background-color:black" Q "w3del1.png"
 Q "w3delsmall.png"
 ;
W3COPY(STAM) ;
 N BG
 S BG=$$BGTBLORD^W3CSS
 I $$FUNC^%LCASE(BG)="background-color:black" Q "w3copy1.png"
 Q "w3copy.png"
 ;
DMSH(JB) ;
 N CITY
 I $P($G(@$$^W3TMPORD@(JB)),"~",9)="" D  Q $$DMSH^W3HZTFR(CITY,$$TOTORD^W3HZMST(JB))
 .N CODE S CODE=$$GET^%W1PRM("CODE")
 .S CITY=$$CITY^W3HZMST(JB)
 .I CITY="",CODE,CODE'["!" S CITY=$$IR^W3L(CODE)
 Q $$DMSH^W3HZMST(JB)
 ;
SMALLBUT ;
 W "<table width=""100%"" dir="""_$$^%W1DIR_""">",!
  W "<tr align=""center"" >",!
   W "<td>",!
   W " <input type=""button"" class=""btnsmall"" style=""color:red"" value="""_$$^%W1DICT("BACK2MENU")_""" onClick=""Back2MnP()"" />"
   W "</td>",!
   I $$FULLORD D
   .D TDSP
   .W "<td>",!
   . W " <input type=""button"" class=""btnsmall"" style=""color:green"" value="""_$$^%W1DICT("TERMORD")_""" onClick=""TermOrd()"" />"
   .W "</td>"
   ; 
   I '$$FULLORD D
   .W "<td>",!
   .W " &nbsp;"
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
CDSPACE ;
 I $$CODE D TDSP
 Q
 ;
TOTEND ;
 D TDSP,TDSP
 Q
 ;
FULLORD(STAM) ;
 I $$TOTORD^W3HZMST(JB)>0 Q 1
 Q 0
 ;
BORDER(STAM) ;
 I $$^%W1LNG="H" Q "border-right:1px ridge grey"
 Q "border-left:1px ridge grey"
 ;
COPYOLD ; 
 N I,PRDEL,PAR0 S I=0,PRDEL=0,PAR0=""
 N N S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .I N'?1N.N Q
 .N PAR S PAR=$P(A,"~",2) Q:PAR=""
 .I $$LV(A)=0 S PAR0=PAR
 .N SUG S SUG=$$SUG^W4P(PAR)
 .I $$NOPAR^W4PRTVW(PAR) S:$$LV(A)=0 PRDEL=1 Q
 .I SUG,'$$^W4VWGR(SUG),$$LV(A)=0 S:$$LV(A)=0 PRDEL=1 Q
 .I $$LV(A)>0,PRDEL Q
 .S I=I+1
 .M @TMPORD1@(I)=@TMPORD@(N)
 .I $$LV(A)=0 S PRDEL=0,$P(@TMPORD1@(N),"~",4)=$$MH^W3HZPRTN($$GET^%W1PRM("NMB"),PAR) Q
 .I $$LV(A)=1,PAR0 S $P(@TMPORD1@(N),"~",4)=$$MHT^W3HZTSF(PAR0,PAR) Q
 ;
 K @TMPORD M @TMPORD=@TMPORD1 K @TMPORD1
 
 ;N J F J=4:1:12,17,21,23,26,30,33,34,38,45,46,48,49,50 D
 .S $P(@TMPORD,"~",J)=""
 Q
 ;
THKOT ;
 W "<tr " ; ----------------- TABLE HEADER
 W ">",!
  I $$CODE W " <th "_$$CLASSTH_" >"_$$^%W1DICT("ITEMCODE")_"</th>",!
  W " <th "_$$CLASSTH_">"_$$^%W1DICT("ITEMNAME")_"</th>",!
  W " <th "_$$CLASSTH_">"_$$^%W1DICT("PRICE")_"</th>",!
  W " <th "_$$CLASSTH_">"_$$^%W1DICT("QUANT")_"</th>",!
  I $$CSR,'$$W6 D
  .W " <th "_$$CLASSTH_">"_$$^%W1DICT("DISCPERCENT")_"</th>",!
  I $$CSR!$$^W6 D
  .W " <th "_$$CLASSTH_">"_$$^%W1DICT("SUM")_"</th>",!
  ;
  I $$W6EDORD D
  .W " <th "_$$CLASSTH_">"_$$^%W1DICT("UPDATE")_"</th>",! ; ***01/11/23
 W "</tr>",!
 ;
 Q
 ;
 ;
STLV0(A,I) ;
 N CD S CD=$$CD(A),ST0=A
 S FLA=0,FLED=0,CD0=CD,DISC0=0
 I $$SHID=("LV0"_I) S FLED=1
 ;
 W "<tr id=""LV0"_I_""" class=""forecolor"""
  I $$^W6 W "height=""50px"" "
  W $$BGED(I)
 W ">",!
 ;
 I $$CODE D  ; -- CODE
 .W "  <td "_$$TDBG_" style=""width:10%;color:"_$$FGORDCD^W3CSS_""" "
 . I $$SHID="" D
 . . W " onClick=""MoveLine('LV0"_I_"')"" "
 .W "  >"
 .D 
 .. I $$^W4CDSRV(CD)=10!($$^W4CDSRV(CD)=11) W "&nbsp;" Q
 .. W CD
 .. N MSDPRT S MSDPRT=$G(@$$^W4GL("W4MSDPRT")@(CD))
 .. I CD,MSDPRT D
 .. .W "<br><span style=""color:red;font-size:"_$$^W3FSZ(8)_""">"_MSDPRT_"</span>"
 .W "</td>",!
 
 D TDNAME
 ;
 D TDMH
 ;
 D TDQN
 ;
 I $$CSR,'$$W6 D TDDISC
 ;
 I $$CSR!$$^W6 D TDSUM
 ;------------------------ REPAIR IMAGE ------------------------
 ;
 I $$W6EDORD D
 .D TDC
 .D IMGED(I)
 .W "</td>",!
 ;
 W "</tr>",!
 ;
 ; ----------------------- COMMENT -----------------------------
 I $$CMNT(A)'=""&($$CMNT(A)'="&nbsp;") D
 .W "<tr id=""LV1"_I_"C"""_$$BGED(I)_" "_$$TDBG_" >",!
 . I $$CODE D TDSP
 . W "<td class=""hdordcmn"" >"_$$CMNT(A)_"</td>",!
 . D TDSP,TDSP,TDSP
 . I '$$^W6,'$G(%ARG("W6")),$$CSR D TDSP
 .
 .W "</tr>",!
 Q
 ;
 ;
TDNAME ;
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 W "  <td id=""tdnm"_I_""" " ; ---------------------- NAME -----------------------
   D
   .I $G(CD),$$DELIM^W4P(CD) W $$^W4DLMSTL
   .I $G(CD),$$DLM^W4P(CD) W $$DLM^W4DLMSTL
   .I I=$O(@TMPORD@(99999),-1),'$G(FLED) W " class="""_$S($$NOMOD^W3HZMST(JB,I):"tdnomod",1:"bgcur")_""" "
   .E  W $$TDBG
   .N WD S WD=40 I $$W1^W6ARG S WD=50
   .W " style=""width:"_WD_"%;font-weight:bold"
   .I $D(@TMPORD@(I,"MVL")) D
   ..W ";background-color:lightyellow"
   ..K @TMPORD@(I,"MVL")
   .; 
   .W ";padding-right:3px;padding-left:3px"
   .D STYLEMVC2(I)
   .W """"
 W " >"
    W "<div class=""tdflex"">",! 
    D
    .S IMGSZ=" width=""14px"" height=""14px"" "
    .I $$^W6 S IMGSZ=" width=""35px"" height=""35px"" " Q
    .I $$^W4SMALL!$$W1^W6ARG S IMGSZ=" width=""25px"" height=""25px"" "
    ;
    I '$$^W4CDSRV(CD)!($$^W4CDSRV(CD)=11) D
    .D
    ..I $$ITRAST^W3HZMST(JB,I)>0!($$QNST^W3HZMST(JB,I)<0&('$$NOMOD^W3HZMST(JB,I))) D  Q
    ...W "<img src="""_$$W3DEL_""" "_IMGSZ_" alt=""Del"" "
    ... W "onClick=""AskDel('TblOrd','LV0"_I_"')"" "
    ... W "style=""cursor:pointer"
    ... W """ "
    ...W "/>"
    .. W $$NBSP^%L1FRM(3)
    .
    .I $$^W4CDSRV(CD) Q
    .
    .W "&nbsp;"
    .I '$$^W4SMALL,$$QNST^W3HZMST(JB,I)'<0,'$$^W6 D
    .. W "<img src="""_$$W3COPY_""" "_IMGSZ_" alt=""Copy"" onClick=""CopyItem('TblOrd','LV0"_I_"')"" style=""cursor:pointer"" />"
    ;
    W "<span class=""forecolorflex"" style=""font-size:"_$$^W3FSZ(12)_$S($$^W4SMALL:"",1:";cursor:pointer")
     W $S(FLED:";color:black",$$^W4CDSRV(CD):";color:brown",1:"")_""" "
      I '$$^W4SMALL,'$$NOMOD^W3HZMST(JB,I),$$QNST^W3HZMST(JB,I)>0 D
      .W "onClick="""_$$EDITLINE(NMB,I)_""" " 
    W ">" 
     W " &nbsp;"_$$NAM(A)
    W "</span>"
    ;
    I $$MVC2^W3HZMST(JB,I) D
    .W " <span style=""color:red;font-size:"_$$^W3FSZ(9)_""">"
    . W $$^%W1DICT("SALE!")
    .W "</span>",!
    W "</div>",!
 W "  </td>",!
 Q
 ;
 ;
TDMH ;
 ; --------------------------- PRICE ---------------------
 W "  <td "_$$TDBG_" dir=""LTR"" id=""mh"_I_""" "
 W "   style=""width:14%;text-align:center;color:"_$$FGORDMH^W3CSS
       D STYLEMVC2(I)
 W """>"_$$SHOWMH(A)_"</td>",!
 Q
 ;
 ;
TDQN ;
 ;----------------------------- QUANT ---------------------
 D TDC
 ;
 I '$$^W4CDSRV(CD),$E(CD)'="A" D
 .  N QNA S QNA=$$QN(A)
 .
 .  I $$NOMOD^W3HZMST(JB,I) D  Q
 .  .N ITR S ITR=$$ITRAST^W3HZMST(JB,I)
 .  .W QNA
 .  .I ITR<QNA D
 .  ..W "<span style=""font-size:"_$$^W3FSZ(8)_";color:red"">"
 .  ..W "&nbsp;["_ITR_"]";;_"="_QNA_"-"_(QNA-ITR)
 .  ..W "</span>"
 .
 .  N MAXL S MAXL=4
 .  I $$QNDR^W3PRM S MAXL=6
 .  N KOLMAX S KOLMAX=$$KOLMAX^W4PRM S:'KOLMAX KOLMAX=99
 .
 .  I KOLMAX<100 D  Q
 .  .S:QNA="" QNA=1
 .  .W "<select name="""_$$QNTD(I)_""" id="""_$$QNTDI(I)_""" "
 .  .D
 .  ..I $G(%ARG("AFTMV")) W " style=""visibility:hidden"" " Q
 .  ..I $$^W6 W "style=""font-size:"_$$^W3FSZ(18)_""" "
 .  ..I $$MVC2^W3HZMST(JB,I)!$$COUP^W3HZMST(JB,I) W " readonly=""readonly"" " Q
 .  .W " onChange=""Change('TblOrd','LV0"_I_"',this.value,event,this)"""
 .  .W ">" 
 .  .N JJ
 .  . 
 .  .I QNA'<0 F JJ=1:1:KOLMAX D
 .  .. W "<option value="""_JJ_""" " I JJ=+QNA W " selected=""selected"" "
 .  .. W ">"
 .  ..  W JJ,!
 .  .. W "</option>",!
 .  .
 .  .I QNA<0 F JJ=-1:-1:QNA D
 .  .. W "<option value="""_JJ_""" " I JJ=+QNA W " selected=""selected"" "
 .  .. W ">"
 .  ..  W JJ,!
 .  .. W "</option>",!
 .  .W "</select>",!
 .
 .  W "<input type=""text"" dir=""LTR"" size="""_(MAXL-2)_""" "
 .  W " maxlength="""_MAXL_""" name="""_$$QNTD(I)_""" id="""_$$QNTDI(I)_""""
 .  I '$$^W4SMALL W " style=""text-align:right;"
 .  I $$^W4SMALL W " readonly=""readonly"" style=""width:90%;text-align:right;"
 .  I $G(%ARG("AFTMV")) W ";visibility:hidden"
 .  W """"
 .  W " value="""_$$QN(A)_""" "
 .  I $$MVC2^W3HZMST(JB,I)!$$COUP^W3HZMST(JB,I) W " readonly=""readonly"" />" Q
 .  W " onKeyUp=""Change('TblOrd','LV0"_I_"',this.value,event,this)"""
 .  W " onClick=""Click('"_$$QNTDI(I)_"')"" />"
 W "</td>",!
 Q
 ;
 ;
TDDISC ;
 D TDC ; ------------------ DISC -------------------
 S DISC0=$$AHST^W3HZMST(JB,I)
 D
 .I $$^W4CDSRV(CD)!$$PRTBH(A) W "&nbsp;" Q
 .I $$NOMOD^W3HZMST(JB,I)!($$QN(A)<0) W $J(DISC0,2,2)_"%" Q
 .W "<select id=""discprc"_I_""" "
 .W " onChange=""ChangeDisc('TblOrd','LV0"_I_"',this.value)"" "
 .W ">"
 . N I,AH S I="" F  S I=$O(@$$^W4GL("P1HNH")@(I)) Q:I=""  D
 . .S AH=$G(^(I)) 
 . .W "<option value="""_+AH_""" ",!
 . .  I +AH=+DISC0 W " selected=""selected"" "
 . .W ">"
 . . W AH
 . .W "</option>",!
 .W "</select>",! 
 W "  </td>",!
 Q
 ;
 ;
TDSUM ;
 ; -------------------------- SUM --------------------
 W "  <td "_$$TDBG_" id=""sum"_I_""" align=""center"" "
 W ">"
 D
  .I $$^W4CDSRV(CD) W "&nbsp;" Q
  .N SUM S SUM=$J($$QN(A)*$$MHL(A)*(100-DISC0)*.01,2,2)
  .W SUM 
 W "</td>",!
 Q
 ;
 ;
STLV1(A,I) ;---------------------- ADDITIONS ---------
 I $$CDA(A) S FLA=1 ; - SET
 ;
 I $$LV(A)=1,'$$CDC(A),'$$CDA(A) S CD1=$$CD(A)
 ;
 W "<tr "
  W "style="""
  ;
  I FLED D
  .I $$CDC(A) W "background-color:yellow;color:brown;font-weight:bold" Q
  .W "background-color:yellow;color:green;"
  ;
  I 'FLED D
  .W $$BGTDORD^W3CSS_";color:"_$$FGORDADD^W3CSS
  W """"
  W " id="""_$S($$CDC(A):"CM1",1:"LV"_$$LV(A))_I_""""
 W " >",!
 ;
 I $$CODE D  ; -- CODE
 .W " <td "_$$TDBG_" style=""color:"_$$FGORDCD^W3CSS_""" >"
 . W $S($$NOCD(A):"&nbsp;",1:CD)
 .W "</td>",!
 ;
 D TDNMT
 ;
 D TDMHT
 ;
 D TDQNT
 ;
 N DISC1 S DISC1=0
 ;
 I $$CSR,'$$W6 D
 .S DISC1=$G(DISC0) I $$^W4PRTBH($$CD(A)) S DISC1=0
 .D TDDISCT
 ;
 I $$CSR!$$^W6 D
 .D TDSUMT
 ;
 I $$W6EDORD D
 .W "<td "_$$TDBG_" >&nbsp;</td>"
 ;
 W "</tr>",!
 Q
 ;
 ;
CODE(STAM) ;
 I $$CODE^W3PRM,'$$^W4SMALL Q 1
 Q 0
 ;
TDNMT ;
 ; -------- NAME ----------
 N BG S BG=""
 W "  <td "
      D
       .I $$CDC(A)&'$G(FLED)  S BG=" class='hdordcmn'" Q
       .S BG=$$TDBG
       W BG
       D
       .N BGC S BGC="" D
       ..I $$NOMOD^W3HZMST(JB,I) S BGC="white"
       ..I $$CDC(A)!$$CDA(A),$$QNST^W3HZMST(JB,I-1)<0 S BGC="pink"
       .W " style="""
       .I $L(BGC) W "background-color:"_BGC
       .D 
       ..I $$CDA(A) W ";color:brown;font-weight:bold" Q
       ..I $$LV(A)=2 W ";color:brown" Q
       .W """ "
       W ">"
       W $S(I=CUR:"<span>*</span>",1:"&nbsp;")
       W $$NAM(A)
 W "  </td>",!
 Q
 ;
 ;
TDMHT ;
 ; --------- MH -----------
 W "  <td "_$$TDBG_" align=""center"" id=""mh"_I_""" "
   W " dir=""LTR"" "
   N MH S MH=$$SHOWMH(A)
   I MH W " style=""color:"_$$FGORDMH^W3CSS_""""
 W "  >"
   W $S($$CDH(A)!$$CDC(A)!$$CDH(A):"&nbsp;",1:MH)
 W "</td>",!
 Q
 ;
 ;
TDQNT ;
 ; ---------- QN ------------
 W "<td "_$$TDBG_" dir=""LTR"" align=""center"""
 ;
 I $$CDA(A)!$$CDC(A)!$$CDH(A) W ">&nbsp;</td>" Q
 ;
 I $$LV(A)=1&'$$^W4PIZZA($G(CD0))!($$LV(A)=2&'$$^W4PIZZA($G(CD1))) D  Q
 .N QNT S QNT=$$QN(A)
 .N QN0 S QN0=+$$QN($G(ST0))
 .I QN0,QNT'["*" S QNT=QN0_"*"_(QNT\QN0)
 .W ">",QNT,"</td>"
 .I $$CDA(A) S FLA=1
 ;
 I $$LV(A)=1&$$^W4PIZZA($G(CD0))!($$LV(A)=2&$$^W4PIZZA($G(CD1))) D
 .W ">"
 . N QN S QN=$$QN(A)
 . I QN["*" W +QN_" * " S QN=$P(QN,"*",2)
 . W $$^W4SHOWPZ(QN)
 .W "</td>",!
 Q
 ;
 ;
TDDISCT ;
 W "<td "_$$TDBG_">"
 D 
 . I $$^W4PRTBH($$CD(A)) W $S($$MH(A):"0%",1:"&nbsp;") Q
 . W $S($G(DISC1)&$$MH(A):DISC1_"%",1:"") ; -- DISC
 W "</td>"
 Q
 ;
 ;
TDSUMT ;
 I $$CDA(A)!$$CDC(A)!$$CDH(A) D  Q
 .W "<td "_$$TDBG_" dir=""LTR"" align=""center"""
 .W ">&nbsp;</td>"
 ;
 N QNT S QNT=$$QN(A) I QNT["*" S QNT=QNT*$P(QNT,"*",2) 
 N KFD S KFD=(100-DISC1)*.01
 
 N SUMT S SUMT=QNT*$$MHL(A)*KFD
 
 W "<td "_$$TDBG_" id=""sum"_I_""">"_$J(SUMT,2,2)_"</td>" ; -- SUM
 Q
 ;
 ;
SMALLTOT ;
 W "<tr class=""smalltot"" >",!
  D CDSPACE
  W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
  W "<td id=""idtotord"">"_$J($$TOTORD^W3HZMST(JB),2,2)_"</td>",!
  D TOTEND
 W "</tr>",!
 
 N AHUZ S AHUZ=$J($$AHUZ^W3HZMST(JB),2,2)
 I AHUZ D
 .W "<tr class=""smalltot"" >",!
 . D CDSPACE
 . W " <td>"_$$^%W1DICT("DISCOUNTNET",AHUZ)_"</td>"
 . W " <td id=""iddiscont"" style=""color:red"">"_$J($$HNH^W3HZMST(JB),2,2)_"</td>",!
 . D TOTEND
 .W "</tr>",!
 
 W "<tr class=""smalltot"" >",!
  D CDSPACE
  W "<td>"_$$^%W1DICT("DLVPAY")_"</td>"
  W "<td id=""iddlvpay"" >"_$J($$DMSH^W3HZMST(JB),2,2)_"</td>",!
  D TOTEND
 W "</tr>",!
 ;
 W "<tr class=""smalltot"" >",!
  D CDSPACE
  W "<td>"_$$^%W1DICT("TOPAY")_"</td>"
  W "<td id=""idsum"" >"_$J($$TSHL^W3HZMST(JB),2,2)_"</td>",!
  D TOTEND
 W "</tr>",!
 Q
 ;
 ;
CSR(STAM) ;
 Q $$GETP^%W1PRM("ELPOS")!$$DLVWEB^W4DLVCSR
 ;
SCRIPTDOWN ;
 W "<script>",!
  I '$D(@TMPORD@("SCRY")) D
  .W " x=100",!
  .W " var tb=document.getElementById(""TblOrd"")",!
  .W " if (tb.rows.length>12)",!
  .W " { self.window.scrollTo(x,10000) }",!
  ; 
  I $D(@TMPORD@("SCRY")) D
  .W " { self.window.scrollTo(10,"_@TMPORD@("SCRY")_") }",!
  .K @TMPORD@("SCRY")
  ;
  W " ShowSum()",!
  W " var frbot=parent.bot",!
  W " if (frbot !== null && frbot !== undefined ) ",!
  W " {",!
  W "  var term=frbot.document.getElementById(""termid"")",!
  W "  if (term !== null && term !== undefined )",!
  W "   {",!
  I $D(@TMPORD@(1)) W " term.style.visibility=""visible""",!
  I '$D(@TMPORD@(1)) W " term.style.visibility=""hidden""",!
  W " }",!
  W "}",!
  ;
 W "</script>",!
 Q
 ;
TDC ;
 W "  <td "_$$TDBG_" align=""center"">"
 Q
 ;
TDSP ;
 W "<td>&nbsp;</td>",!
 Q
 ;
NOCD(A) ; 
 N CD S CD=$$CD(A)
 I $$CDA(A)!$$CDH(A)!$$CDC(A) Q 1
 I $$^W4CDSRV(CD) Q 1
 Q 0
 ;
SHOWPRMAM ;
 W $$^%W1DICT("PRICEINCLUDEDTAX")_"&nbsp;"
 W "<input type=""radio"" name=""prmam"" "
  W " onClick=""OnClickPrMam()"" "
  I '$$LMAM W " checked=""checked"" "
 W ">"
 W $$NBSP^%L1FRM(5)
 W $$^%W1DICT("PRICENOTINCLUDEDTAX")_"&nbsp;"
 W "<input type=""radio"" name=""prmam"" "
  W " onClick=""OnClickPrMam()"" "
  I $$LMAM W " checked=""checked"" "
 W ">"
 ; ---- CLEAR CONTENT FOR HZMH
 N TMPORD S TMPORD=$$^W4TMPORD
 N HD S HD=$G(@TMPORD)
 N A S A=$G(@TMPORD@(1))
 N CD S CD=$P(A,"~",2)
 I CD,CD=$$HZMH^W3PRM D
 .I $P(HD,"~",12)!$P(HD,"~",17) Q
 .W $$NBSP^%L1FRM(5)
 .W "<button onClick=""ClearContent()"">"_$$^%W1DICT("CLEAR")_"</button>",!
 Q
 ;
CLRCONT()
 D TMPORD
 N N S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N'=1 K ^(N)
 D TMPORD1
 N N S N="" F  S N=$O(@TMPORD1@(N)) Q:N=""  I N'=1 K ^(N)
 Q 1
 ;
LMAM(STAM) ;
 Q $$GETP^%W1PRM("LMAM")
 ;
SHID(STAM) ; 
 I $G(%ARG("SHID"))'="" Q %ARG("SHID") 
 I $$GETP^%W1PRM("SHID")'="" Q $$GETP^%W1PRM("SHID")
 Q "" 
 ;
 ; 
W6EDORD() ; 
 Q +$G(@$$^W4PRM@("W6EDORD"))
 ;
W6() ; 
 I $$^W6 Q 1 
 I $G(%ARG("W6")) Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
