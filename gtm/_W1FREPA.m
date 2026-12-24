%W1FREPA(COD,SBMBCK) ; [ 01.07.26 11:19 ] [ 28.06.26 14:30 ] [ 04.06.26 09:49 ] 
 N (JB,%ARG,%REM,COD,SBMBCK)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(%ARG("VWPRM")) S VWPRM=""
 ;
 D PUT^%W3DEB("W1FREPA","COD=COD")
 S %ARG("SRCH")=$$CNWEB^%L1FRM($G(%ARG("SRCH")))
 N SRCH S SRCH=$$INVH^%L1FRM($G(%ARG("SRCH")))
 ;
 N MAX,MRKV,MRKVZ,%PGNMB
 ;
 D FRMRKV(COD)
 ;
 ;
PC ;;D NOSELECT^%W1JS
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I $G(%ARG("FIRST")) D KILL^%W1PRM("VIRTKB")
 ;
 I $G(%ARG("VIRTKB")) D
 .W "<br>",!
 .W "<input type=""button"" id=""virtkbtn"" class=""btnrnd"" "
 .I $G(%ARG("FIRST")) D
 ..W " value="""_$$^%W1DICT("SHOWVIRTKB")_""" "
 .W " onMouseUp=""VirtKB()"" style=""color:blue"" />",!
 .W "<br><span id=""virtmsg"" style=""color:brown;"_$$FONTFM^W3CSS_"""></span>",!
 .
 W "<br>",!
 ;
 I $L($G(%ARG("SEARCH"))) D SEARCH(SRCH,$G(SBMBCK))
 ;
 I $L($G(%ARG("KOT"))) D
 .W "<p dir="""_$$^%W1LNG_""" style=""font-size:"_$$^W3FSZ(16)_";color:brown"">"
 . W $$H2U^%L1FRM(%ARG("KOT"))
 .W "</p>",!
 ;
 W "<table id=""TblPrm"" dir="""_$$^%W1DIR_""" width=""80%"" border=""0"" "
 W " class=""rep"" "
 W " cellspacing=""0"" cellpadding=""3"" "
 W " style="""_$$FONTFM^W3CSS_""" onMouseDown=""ifrHide('MUST')"" >",!
 ;
 F K=1:1 Q:'$D(MRKVZ(K))  D
 .N VL S VL=MRKVZ(K,1)
 .W "<tr style="""
 . I $L(SRCH),VL[SRCH D
 . .W "background-color:yellow"
 . E  I '(K#2) D
 ..W "background-color:#eaeaea"
 .W """>"
 .W "<td width=""60%"" style=""font-weight:bold"" dir="""_$$^%W1DIR_""" "
 .W ">"_$$H2U^%L1FRM(VL)
 .W "</td>"
 .N DRC S DRC=$S($$TYP(K)="D"!($$TYP(K)="T"):"style='direction:ltr'",1:"")
 .W "<td align=""center"" "_DRC_" >"
 .N VV S VV=$$VV(K)
 .W VV
 .W "</td></tr>",!
 ;
 W "</table></div>",!
 ;
 I $L($G(%ARG("SEARCH"))) D
 .W "<script>",!
 . W "GetId(""srcvl"").focus()",!
 .W "</script>",!
 ;
 I $$KBVRT^W4PRM D ^W4KBABCL
 Q
 ;
 ;
FRMRKV(COD) ;
 N (JB,%ARG,%REM,COD,MAX,MRKVZ)
 Q:$G(COD)=""
 S MAX=120 D ^%W1ARG; -- 02.02.26 -- WAS 79
 N GLHD,I,BEGG,MC,PRG,GI
 D GLHD
 ;
 K MRKV S PRG=0,BEGG=0,ENDG=0,MC=""
 ;
 S OK=0
 ;
 F I=1:1 Q:'$D(@GLHD@(I))  S A=$G(^(I)) Q:A["$"  Q:A["-"&($TR(A,"- ","")="")  D  Q:OK
 .I A["#" S KOT=$P(A,"#",$L(A,"#")-1) S OK=1
 I OK S MRKV("KOT")=$$SPA^%L1FRM(KOT)
 ;
 F I=1:1 Q:'$D(@GLHD@(I))  S A=$G(^(I)) Q:A["$"  Q:A["-"&($TR(A,"- ","")="")  D
 .I A'["{" Q
 .D STR(I)
 .N N S N="" F  S N=$O(MRKV(I,N)) Q:N=""  D
 ..N L S L=$L($G(MRKV(I,N)))
 ..I $G(MRKV(I,N,"FLD")) S L=L+2 D
 ...N FLD S FLD=MRKV(I,N,"FLD")
 ...N ZN S ZN=$$SPA^%L1FRM(MRKV(I,N)) Q:'ZN
 ...N ZPR S ZPR=MRKV(I,N-1)
 ...I ZPR["(",ZPR[")",ZPR[","  D
 ....N SEL S SEL=$P($P(ZPR,"(",2),")")
 ....S MRKV(I,N-1)=$$SPA^%L1FRM($P(MRKV(I,N-1),")",2,20))
 ....N J,K S K=0 F J=$L(SEL,","):-1:1 D
 .....N OPT S OPT=$P(SEL,",",J)
 .....N VL,TX S VL=$P(OPT,"-"),TX=$P(OPT,"-",2)
 .....S VL=$$SPA^%L1FRM(VL),TX=$$SPA^%L1FRM(TX)
 .....I $$GCOUPIT^W4PRM,COD="W4PRMMSD",ZPR["dpzn yelz ynnl",VL=1 Q
 .....I TX?1N.N D
 ......N X S X=TX,TX=VL,VL=X
 .....S K=K+1,MRKV(I,N,"SEL",K)=VL_"="_TX
 ...I $G(@GLHD@("P",+ZN,"OUTPUT")) D
 ....S MRKV(I,N,"OU")=""
 ....;;S MRKV(I,N)=$J("",FLD)
 ....;;K MRKV(I,N,"FLD")
 ..S MRKV(I)=$G(MRKV(I))_L_","
 ;
 ;
 D GET(COD)
 ;
 K MRKVZ S K=0
 S NST="" F  S NST=$O(MRKV(NST)) Q:NST=""  D
 .S NRKV="" F  S NRKV=$O(MRKV(NST,NRKV)) Q:NRKV=""  D
 ..I $G(MRKV(NST,NRKV,"FLD")) D
 ...S K=K+1
 ...S MRKVZ(K,1)=$TR($G(MRKV(NST,NRKV-1)),":","")
 ...S MRKVZ(K,"NID")=$$SPA^%L1FRM($G(MRKV(NST,NRKV)))
 ...S MRKVZ(K,"TYP")=$$TYP(K)
 ...S MRKVZ(K,"LEN")=$$LEN(K)
 ...S MRKVZ(K,"GL")=$$GLB(K)
 ...S MRKVZ(K,"ID")=$$ID(K)
 ...S MRKVZ(K,"VL")=$$VL(K)
 ...S MRKVZ(K,"MUMPS1")=$$MUMPS1(K)
 ...S MRKVZ(K,"MUMPS2")=$$MUMPS2(K)
 ...I $D(MRKV(NST,NRKV,"OU")) S MRKVZ(K,"OU")=1
 ...I $D(MRKV(NST,NRKV,"SEL")) M MRKVZ(K,"SEL")=MRKV(NST,NRKV,"SEL")
 ;
 S MRKVZ("KOT")=$G(MRKV("KOT"))
 Q
 ;
STR(I) ;
 N A,J,NRKV,FLD
 S A=$G(@GLHD@(I))
 ;
 S NRKV=1,J=MAX+1,FLD=0,PRSP=1
CYC S J=J-1 Q:J<1
 ;
 I $E(A,J)="}" S NRKV=NRKV+1 S FLD=$$FLDLEN(A,J),PRSP=0 D  G CYC
 .I '$G(MRKV(I,NRKV,"FLD")) S MRKV(I,NRKV,"FLD")=FLD
 ;
 I $E(A,J)="{" S NRKV=NRKV+1,FLD=0 S PRSP=1 G CYC
 I $E(A,J)="#" G CYC
 ;
 I $E(A,J)'=" ",PRSP S NRKV=NRKV+1,PRSP=0
 ;
 S MRKV(I,NRKV)=$E(A,J)_$G(MRKV(I,NRKV))
 ;
 ;;I '$G(MRKV(I,NRKV,"FLD")) S MRKV(I,NRKV,"FLD")=FLD
 ;
 G CYC
 ;
 ;
FLDLEN(A,J)
 N J1,K S K=0 F J1=J:-1:1 S K=K+1 Q:$E(A,J1)="{"
 N FLD S FLD=$$SPA^%L1FRM($E(A,J1+1,J-1))
 I FLD'?1N.N Q 0
 I $$OUTZ(FLD) Q 0
 Q K
 ;
KAV(ST) ;
 N N S N=""
 N PRKAV S PRKAV=0
 F  S N=$O(MRKV(ST,N)) Q:N=""  D
 .I $TR(MRKV(ST,N)," ","")?1"-"."-",'PRKAV S PRKAV=1 Q
 .I $TR(MRKV(ST,N)," ","")'?1"-"."-",$TR(MRKV(ST,N)," ","")'="" S PRKAV=-1
 I PRKAV<1 S PRKAV=0
 Q PRKAV
 ;
VV(K) ;
 N ZN,TYP,LEN,MSDR
 S ZN=$$ZN(K) Q:ZN="" ""
 S TYP=$$TYP(K) Q:TYP="" ""
 S LEN=$$LEN(K) Q:LEN="" ""
 S MSDR=$$MSDR
 S GLB=$$GLB(K)
 S ID=$$ID(K) Q:ID="" ""
 
 N VV S VV=""
 S @ID=$G(MRKVZ(K,"VL"))
 I $$MUMPS1(K)'="" X $$MUMPS1(K)
 ;
 I TYP="N"!(TYP="E")!(TYP="H"),GLB=""!'$$SMALLG(GLB) D
 .I $D(MRKVZ(K,"SEL")),GLB="" S VV=$$SELRKV(ID,$$VLC(K)) Q
 .I LEN["*" D VVA Q
 .D BEGVV
 .I $D(VWPRM) S VV=VV_" disabled=""disabled"" "
 .S VV=VV_" value="""_$$VLC(K)_""">"
 .I GLB'="",'$D(VWPRM) D
 ..S VV=VV_" &nbsp;&nbsp; <input type=""button"""
 ..S VV=VV_" value="""_$$^%W1DICT("SEARCH")_""""
 ..S VV=VV_" onClick=""Find('"_ID_"','"_GLB_"')"" />"
 ;
 I TYP="N"!(TYP="E")!(TYP="H"),GLB'="",$$SMALLG(GLB) D
 .S VV="<select name="""_ID_""" id="""_ID_""" "
 .I $D(VWPRM) S VV=VV_" disabled=""disabled"" "
 .S VV=VV_">"
 .S GLB1=$$GLB1(GLB)
 .I $G(@GLB1)'["!" D
 ..S VV=VV_"<option value=""0"">"_$$^%W1DICT("ALLKAV")_"</option>"
 .N N S N=""
 .S N=$$FIRST(GLB)
 .F  S N=$O(@GLB1@(N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..I GLB="NAME"!(GLB="^NAME") S A=$G(^(N,1))
 ..I GLB="WLKMNET"!(GLB="^WLKMNET") S A=$$GETL^W3ANSLKM(N,"LKH")
 ..I '$$US(COD,GLB,N) Q
 ..S VV=VV_"<option value="""_N_""" "
 ..N VLS
 ..S VLS=$$VL(K)
 ..I VLS="" S VLS=$$GETP^%W1PRM("W4REPSCR_"_GLB) S:VLS["UNDEF" VLS=""
 ..I $L(VLS),N=VLS D
 ...S VV=VV_" selected=""selected"" "
 ..S VV=VV_">"_N_"&nbsp;&nbsp;"_$$H2U^%L1FRM($P(A,"**"))_"</option>"
 .S VV=VV_"</select>"
 ;
 I TYP="B" D
 .S VV="<input type=""checkbox"" name="""_ID_""" "
 .I $D(VWPRM) S VV=VV_" disabled=""disabled"" "
 .S VV=VV_"id="""_ID_""" "_$S($$VLC(K)!($$VLC(K)="k"):" checked=""checked"" ",1:"")_" >"
 ;
 I TYP="D" D
 .I $D(VWPRM) S VV=$G(@ID) Q
 .S %W1DAT("=")=""
 .S %W1DAT("NODAY")=1 D ^%W1DAT(ID,$G(@ID))
 ;
 I TYP="T" D
 .I $$MUMPS1(K)'="" X $$MUMPS1(K)
 .I $D(VWPRM) S VV=$$VLC(K) Q
 .D TIMENEW^%W1DAT(ID,$$VLC(K),"",.5)
 ;
 I TYP="C" D
 .N BG,FG
 .S BG=$G(@ID) I BG?6N S BG="#"_BG
 .S FG="black"
 .I BG="#000000" S FG="red"
 .S VV="<input type=""text"" readonly=""readonly"" value="""_$G(@ID)_""" "
 .S VV=VV_"id="""_ID_""" OnClick=""ChoiceColor('"_ID_"')"" "
 .S VV=VV_" style=""text-align:center;background-color:"_BG
 .S VV=VV_";color:"_FG_";font-weight:bold;cursor:pointer"" "
 ;
 Q VV
 ;
TYP(K) ;
 N ZN
 S ZN=$$ZN(K) Q:ZN="" ""
 Q $$TIPZ(ZN)
TIPZ(ZN)
 N TYP D GLHD
 S TYP=$G(@GLHD@("P",+ZN,"TYP"))
 Q TYP
 ;
LEN(K) ;
 N ZN
 S ZN=$$ZN(K) Q:ZN="" ""
 Q $$LENZ(ZN)
 ;
LENZ(ZN)
 N LEN D GLHD
 N CRD S CRD=$G(@GLHD@("P",+ZN,"CRD"))
 S LEN=$P(CRD,",",4)
 I 'LEN S LEN=$G(@GLHD@("P",+ZN,"LMAX"))
 Q LEN
 ;
GLB(K) ;
 N ZN
 S ZN=$$ZN(K) Q:ZN="" ""
 Q $$GLBZ(ZN)
GLBZ(ZN) ;
 N GLB D GLHD
 S GLB=$G(@GLHD@("P",+ZN,"GLOB"))
 Q GLB
 ;
ID(K) ;
 N ZN
 S ZN=$$ZN(K) Q:ZN="" ""
 Q $$IDZ(ZN)
IDZ(ZN) ;
 N ID D GLHD
 S ID=$G(@GLHD@("P","NM",+ZN))
 Q ID
 ;
MUMPS1(K) ;
 N ZN
 S ZN=$$ZN(K) Q:ZN="" ""
 Q $$MUMPS1Z(ZN)
MUMPS1Z(ZN) ;
 N MUMPS1 D GLHD
 S MUMPS1=$G(@GLHD@("P",+ZN,"MUMPS1"))
 Q MUMPS1
 ;
MUMPS2(K) ;
 N ZN
 S ZN=$$ZN(K) Q:ZN="" ""
 Q $$MUMPS2Z(ZN)
MUMPS2Z(ZN) ;
 N MUMPS2 D GLHD
 S MUMPS2=$G(@GLHD@("P",+ZN,"MUMPS2"))
 Q MUMPS2
 ;
OUTZ(ZN) ;
 N GLB D GLHD
 I $D(@GLHD@("P",+ZN,"OUTPUT")),^("OUTPUT")="" Q 1
 Q $G(@GLHD@("P",+ZN,"OUTPUT"))
 ;
VL(K)
 N ID S ID=$$ID(K)
 I ID="" Q ""
 N VL S VL=$G(@ID)
 I $$TYP(K)'="H" Q VL
 Q $$H2U^%L1FRM(VL)
 ;
VLC(K) Q $P($$VL(K),"<>")
 ;
READONLY(K)
 N ID S ID=$$ID(K)
 I ID="" Q ""
 N VL S VL=$G(@ID)
 ;;W "RO-VL="_VL,!
 I VL["<>READONLY" Q 1
 Q 0
 ;
DISABLE(K)
 N ID S ID=$$ID(K)
 I ID="" Q ""
 N VL S VL=$G(@ID)
 I VL["<>DISABLE" Q 1
 Q 0
 ;
ZN(K) Q $G(MRKVZ(K,"NID"))
 ;
SMALLG(GLB) ;
 I $G(GLB)="" Q 0
 I $E(GLB)="^" S GLB=$E(GLB,2,20)
 N GLB1 S GLB1=$$GLB1(GLB)
 N I,N S N="" F I=1:1:20 S N=$O(@GLB1@(N)) Q:N=""
 I N="" Q 1
 Q 0
 ;
GLHD S GLHD=$$BG^W4SCR_"COD)"
 I '$D(COD) S COD=$$COD
 Q
 ;
COD(STAM) ;
 Q $G(@$$^W4MAIN("TMPARG")@("SCR"))
 ;
GLB1(GLB) ;
 N GLB1 S GLB1=GLB
 I $E(GLB)="^" S GLB1=$E(GLB1,2,200)
 I GLB="WLKMNET" S GLB1="^|$$^W3MAIN|WLKMNET(MSDR)" Q GLB1
 Q $$^W4GL(GLB1)
 ;
FIRST(GLB) ;
 N FIRST S FIRST=""
 I $E(GLB)="^" S GLB=$E(GLB,2,200)
 I $D(@$$^W4TABL@(GLB,"FIRST")) S FIRST=$G(^("FIRST"))
 Q FIRST
 ;
US(COD,GLB,%NXN) ;
 N US S US=1
 I $D(@$$^W4TABL@(GLB,"US",COD)) S US=$G(@^(COD)) G EUS
 I $D(@$$^W4TABL@(GLB,"US"))#2 S US=$G(@^("US")) G EUS
EUS Q US
 ;
GET(COD) ;
 Q:$G(COD)=""
 D W4SP^W4SPIDK
 I $D(@W4SP@(COD,"GET"))#2 X @W4SP@(COD,"GET")
 Q
 ;
 ;
SAVE(PRM) ;
 N (JB,%ARG,%REP,PRM,%REM)
 S COD=$P(PRM,";") I COD="" Q "0:NOSCR"
 S PRM=$P(PRM,";",2,200)
 ;
 F II=1:1:$L(PRM,";") D
 .N COUP S COUP=$P(PRM,";",II)
 .N A,B S A=$P(COUP,"="),B=$P(COUP,"=",2)
 .Q:$E(A)'?1A  S @A=B
 ;
 D W4SP^W4SPIDK
 I $D(@W4SP@(COD,"PUT"))#2 X @W4SP@(COD,"PUT")
 I $D(%SC("ER")) Q "0;"_%SC("ER")
 Q 1
 ;
 ;
SELRKV(ID,VLK)
 N VV
 S VV="<select name="""_ID_""" id="""_ID_""" "
 I $D(VWPRM) S VV=VV_" disabled=""disabled"" "
 S VV=VV_">"
 N N S N="" F  S N=$O(MRKVZ(K,"SEL",N)) Q:N=""  D
 .N TX,VL S VL=$P(MRKVZ(K,"SEL",N),"="),TX=$P(MRKVZ(K,"SEL",N),"=",2)
 .I TX?1N.N,VL'?1N.N D
 ..N AA S AA=VL,VL=TX,TX=AA
 .S VV=VV_"<option value="""_VL_""" "
 .;;W "VL="_VL_" VLK="_VLK,!
 .S VV=VV_$S($$SPA^%L1FRM(VL)=VLK:" selected=""selected""",1:"")_" >"
 .S VV=VV_$$CNWEB^%L1FRM($$H2U^%L1FRM(TX))
 .S VV=VV_"</option>"
 S VV=VV_"</select>"
 Q VV
 ;
BEGVV ;
 N LENSZ S LENSZ=LEN
 I $$^W4TABLET=2,LENSZ>30 S LENSZ=30
 S VV="<input type=""text"" style=""text-align:right"" "
 S VV=VV_" dir="""_$S(TYP="H":"RTL",1:"LTR")_""""
 S VV=VV_" size="""_LENSZ_""" "
 I TYP="N" S VV=VV_" maxlength="""_LEN_""""
 S VV=VV_$S(TYP="H"!(LEN>8):"",1:" onClick=""this.select()""")
 S VV=VV_$S(TYP="EN"!(ID["EMAIL"):" onKeyUp=""EnglishOnly(event,'"_ID_"')"" ",1:"")
 I $D(MRKVZ(K,"OU"))!$$READONLY(K) S VV=VV_" readonly=""readonly"""
 I $$DISABLE(K) S VV=VV_" disabled=""disabled"""
 I '$$OU(K) D
 .S VV=VV_" onFocus=""ShowVirtKB(this,'"_COD_"','"_TYP_"','"_LEN_"','"_K_"')"
 .S VV=VV_""""
 .S VV=VV_" onBlur =""this.style.backgroundColor='white'"" "
 S VV=VV_" name="""_ID_""" id="""_ID_""""
 Q
 ;
VVA ;
 S VV="<textarea style=""text-align:right"" "
 S VV=VV_" dir="""_$S(TYP="H":"RTL",1:"LTR")_""""
 S VV=VV_" cols="""_$P(LEN,"*")_""" "
 S VV=VV_" rows="""_$P(LEN,"*",2)_""" "
 I $D(MRKVZ(K,"OU"))!$$READONLY(K) S VV=VV_" readonly=""readonly"""
 I $$DISABLE(K) S VV=VV_" disabled=""disabled"""
 I '$$OU(K) D
 .S VV=VV_"onFocus=""ShowVirtKB(this,'"_COD_"','"_TYP_"','"_LEN_"','"_K_"')"
 .S VV=VV_""""
 .S VV=VV_" onBlur =""this.style.backgroundColor='white'"" "
 S VV=VV_" name="""_ID_""" id="""_ID_""">"
 D
 .N J,VL S VL=$$VLC(K)
 .F J=1:1:$L(VL,"_") D
 ..S VV=VV_$$H2U^%L1FRM($P(VL,"_",J))_$C(10)
 S VV=VV_"<"_"/textarea>"
 Q
 ;
VIRTKB(STAM) ;
 ;;I $G(%ARG("VIRTKB")) Q 1
 I $$GETP^%W1PRM("VIRTKB") Q 1
 Q 0
 ;
SWITCHVIRTKB(STAM) ;
 N VKB S VKB=$$GETP^%W1PRM("VIRTKB")
 S VKB=1-VKB
 D PUT^%W1PRM("VIRTKB",VKB)
 I VKB=1 Q "HIDEVIRTKB"
 Q "SHOWVIRTKB"
 ;
OU(K) ;
 I $D(MRKVZ(K,"OU"))!$$READONLY(K)!$$DISABLE(K) Q 1
 Q 0
 ;
GETPREV(PRM) ;
 N (JB,%ARG,PRM)
 S COD=$P(PRM,";") I COD="" Q 0
 S K=$P(PRM,";",2)
 D FRMRKV(COD)
 S OK=0
 N K1 F K1=K-1:-1:0 Q:'$D(MRKVZ(K1))  D FINDEL(K1) Q:OK
 I OK S OK=$$ID(OK)_";"_$$TYP(OK)_";"_$$LEN(OK)_";"_OK
 Q OK
 ;
GETNEXT(PRM) ;
 N (JB,%ARG,PRM)
 S COD=$P(PRM,";") I COD="" Q 0
 S K=$P(PRM,";",2)
 D FRMRKV(COD)
 S OK=0
 N K1 F K1=K+1:1 Q:'$D(MRKVZ(K1))  D FINDEL(K1) Q:OK
 I OK S OK=$$ID(OK)_";"_$$TYP(OK)_";"_$$LEN(OK)_";"_OK
 Q OK
 ;
FINDEL(K1) ;
 N TYP,GLB
 S TYP=$$TYP(K1)
 S GLB=$$GLB(K)
 I TYP="N"!(TYP="E")!(TYP="H"),GLB=""!'$$SMALLG(GLB) D
 .I $D(MRKVZ(K1,"SEL")) Q
 .S OK=K1
 Q
 ;
FIRSTID(COD) ;
 N (JB,%ARG,COD)
 D FRMRKV(COD) S OK=""
 S K="" F  S K=$O(MRKVZ(K)) S ID=$$ID(K) I $L(ID) S OK=ID Q
 Q OK
 ;
SEARCH(SRCH,SBMBCK)
 W "<div dir="""_$$^%W1DIR_""">",!
 W " <input id=""srcvl"" style=""font-size:"_$$^W3FSZ(12)_""" "
 W " type=""text"" size=""16"" value="""_$$H2U^%L1FRM(SRCH)_""" "
 W " onKeyPress=""if (event.keyCode===13) SearchPrm()"" "
 W " onClick=""this.select()"" />"
 W " &nbsp;&nbsp;"
  D ^W4BUTTON("srch","SEARCH","SearchPrm()","font-size:"_$$^W3FSZ(12))
  I $G(SBMBCK) D SBMBCK
 W "</div>",!
 W "<br>",!
 Q
 ;
SBMBCK ; 
 W $$NBSP^%L1FRM(10)
 D ^W4BTN("SUBMIT","Submit()","green","",12,4)
 W $$NBSP^%L1FRM(5)
 D ^W4BTN("BACK","Back()","red","",12,4)
 Q
 ;
MSDR() ; 
 I $G(%ARG("MSDR")) Q %ARG("MSDR") 
 Q $$GETP^%W1PRM("MSDR") 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
