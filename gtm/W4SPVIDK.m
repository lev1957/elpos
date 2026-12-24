W4SPVIDK ; [ 08.04.25 13:08 ] [ 04.04.25 10:51 ] [ 16.02.25 06:54 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I $G(%ARG("HD"))'="" D ^%W1HD(%ARG("HD"),"",2)
 ;
 I $G(%ARG("FIRST")) D
 .K @$$^W4MAIN("TMPARG") M @$$^W4MAIN("TMPARG")=%ARG
 ;
 D GLOB^W4SPIDK
 ;
 I $$SCR'="",$D(@$$^W4SCR@($$SCR)) D  G P
 .D GETSCR
 .D FRMRKV^%W1FREPA(SCR)
 .;
 .N KEY S KEY=$$KEY
 .S MRKVZ(1,"VL")=KEY
 .D PUT^%W1PRM("W4SPVKEY",KEY)
 ;
 ;
 D GETRKVZ
 ;
P ;
 D PC
 K @$$^W4MAIN("TMPARG")@("VL")
 Q
 ;
GETRKVZ ;
 D GLOBPRM^W4SPIDK
 D GLOB^W4SPIDK
 S MRKVZ("KOT")=$$TBLNAME^W4SPIDK
 S MRKVZ(1,1)=$$KEYNAME^W4SPIDK
 S MRKVZ(1,"TYP")="E"
 S MRKVZ(1,"ID")="KEY"
 S MRKVZ(1,"LEN")=$$KEYSIZE^W4SPIDK
 S MRKVZ(1,"VL")=$$KEY
 ;
 S MRKVZ(2,1)=$$NAME^W4SPIDK(0)
 S MRKVZ(2,"TYP")=$S($$^%W1DIR="RTL":"H",1:"E")
 S MRKVZ(2,"LEN")=$$LEN^W4SPIDK(0)
 S MRKVZ(2,"ID")="NAME"
 ;
 S J1=2
 F J=1:1:$$COLDOP^W4SPIDK D
 .S J1=J1+1
 .S MRKVZ(J1,1)=$$NAME^W4SPIDK(J)
 .S MRKVZ(J1,"TYP")=$$TYP^W4SPIDK(J)
 .S MRKVZ(J1,"LEN")=$$LEN^W4SPIDK(J)
 .S MRKVZ(J1,"ID")=GLOB0_J
 .S MRKVZ(J1,"GL")=$$GL^W4SPIDK(J)
 ;
 Q
 ;
PC W "<div align=""center"">",!
 I '$$PRINT W "<span style=""font-size:"_$$^W3FSZ(20)_";color:"_$$BGHD^W3CSS($$COLOR^W3CSS)_""">"_$$H2U^%L1FRM($G(MRKVZ("KOT")))_"</span>",!
 W "<br /><br />"
 W "<table id=""TblMain"" onMouseDown=""ifrHide('TblMain')"" dir="""_$$^%W1DIR_""" border=""0"" width="""_$$WD_""" style="""_$$FONTFM^W3CSS_""" >",!
  W "<tr>"
   W "<td width=""40%"" style=""font-weight:bold"">"
    W $$H2U^%L1FRM(MRKVZ(1,1))_"&nbsp;&nbsp;"
    W $$VV(1)
    W "&nbsp;"
    I $G(%ARG("FREE")) D
    .W "<input id=""free"" value="""_$$^%W1DICT("FREE")_""" onClick=""Free('"_$$ID(1)_"','"_GLOB0_"','"_$$ID(2)_"')"" style=""text-align:center;color:green;width:50px;cursor:pointer"" />"
   W "</td>",!
   ;
   W "<td width=""60%"" style=""font-weight:bold"">"
    W "<div style=""display:inline-flex;align-items:center"">"
    W $$H2U^%L1FRM(MRKVZ(2,1))_"&nbsp;&nbsp;"
    W $$VV(2)_"&nbsp;"
    I '$$PRINT D
    .W "&nbsp;<img src=""w3filter.jpg"" width="""_$$^W4KF(23)_"px"" height="_$$^W4KF(23)_"px"" "
    . W " onClick=""Find('"_$$ID(2)_"','"_$$ID(1)_"','"_GLOB0_"','2')"" "
    .W ">",!
    W "</div>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "<br /><br />",!
 ;
 S SH=5
 ;
 W "<table id=""TblPrm"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width="""_$$WD_""" style="""_$$FONTFM^W3CSS_";background-color:white;color:black"" >",!
 I $E($$SCR,1,7)="W4LEVPR" S %ARG("OLDDAT")=1
 ;
 F K=3:1 Q:'$D(MRKVZ(K))  D
 .W "<tr>" S SH=SH+2
 .W "<td width=""50%"" style=""font-weight:bold"">"
 . W $$H2U^%L1FRM(MRKVZ(K,1))
 . I $$SCR["W3COLOR",$E($$ID(K),1,2)="BG" D
 .. W "<input type=""button"" value=""Upl"" "
 .. W " onClick=""Upload('"_$$VL(K)_"',event)"" "
 .. W " />"
 .W "</td>"
 .W "<td align=""center"" "_$S($$TYP(K)="D"!($$TYP(K)="T"):" dir=""LTR""",1:"")_" >"_$$VV(K)_"</td></tr>",!
 ;
 W "</table></div>",!
 Q:$$PRINT
 W "<br/><br />",!
 W "<div align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" >"
 W "<tr><td>"
 D ROUNDBUT^%W1JS("save",$$^%W1DICT("SUBMIT"),"Save()","color:green","wh,22")
 W "</td><td>"
 D ROUNDBUT^%W1JS("cancel",$$^%W1DICT("CLEAR"),"Cancel()","color:red","wh,22")
 W "</td><td>"
 I '$$NODEL D
 .D ROUNDBUT^%W1JS("delete",$$^%W1DICT("DELETERECORD"),"Delete()","color:red","wh,22")
 ;
 I $$CHANGEPRM D
 .D ROUNDBUT^%W1JS("change",$$^%W1DICT("CHANGENUMBER"),"ChangeNumber()","color:brown","wh,22")
 ;
 W "</td><td>"
 D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINTSHOWTABLE"),"Print('0')","color:blue","wh,22")
 W "</td><td>"
 D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINTSHORT"),"Print('1')","color:darkblue","wh,22")
 W "</td><td>"
 ;
 I $E($$SCR,1,7)="W4LEVPR",$G(%ARG("KEY")) D
 .N COLOR S COLOR="color:darkgreen"
 .I $D(@$$^W4GL("W4CORWR")@(%ARG("KEY"))) S COLOR="background-color:yellow;color:darkgreen"
 .D ROUNDBUT^%W1JS("details",$$^%W1DICT("COMMENTS"),"Details()",COLOR,"wh,22")
 ;
 W "</td><td>"
 D ROUNDBUT^%W1JS("exit",$$^%W1DICT("EXIT"),"Exit()","color:red","wh,22")
 W "</td></tr></table>",!
 W "</div>",!
 Q
 ;
VV(K) ;
 N TYP,LEN,GLB,GLB1,ID,VL
 S TYP=$$TYP(K) Q:TYP="" ""
 S LEN=$$LEN(K) Q:LEN="" ""
 S GLB=$$GLB(K) S:$E(GLB)="^" GLB=$E(GLB,2,20)
 S GLB1=$$^W4GL(GLB)
 S ID=$$ID(K)
 S VL=$$VL(K)
 I $$MUMPS1(K)'="" X $$MUMPS1(K)
 ;;W ID_" = "_VL,!
 N VV S VV=""
 ;
 I $$PRINT Q $$VVPRINT(K)
 ;
 I TYP="N"!(TYP="E")!(TYP="H"),GLB=""!'$$SMALLG(GLB)!(K=1) D
 .I $D(MRKVZ(K,"SEL")),GLB="" S VV=$$SELRKV^%W1FREPA(ID,VL) Q
 .N COD S COD=$S($$SCR="":GLB,1:$$SCR)
 .D BEGVV^%W1FREPA
 .S VV=VV_" value="""_$S(TYP="H":$$H2U^%L1FRM(VL),1:VL)_""" "
 .I K=1 S VV=VV_" onChange=""OnChangedKey(this)"" "
 .S VV=VV_" >"
 .I GLB'="",K>1 D
 ..S VV=VV_" &nbsp;&nbsp;"
 ..S VV=VV_"<input type=""text"" style=""text-align:right"" dir="""_$S(TYP="H":"RTL",1:"LTR")_""" size=""20"" maxlength=""20"" name="""_ID_"1"" id="""_ID_"1"" value="""_$S(VL="":"",1:$$H2U^%L1FRM($G(@GLB1@(VL))))_""" >"
 ..S VV=VV_" <img src=""w3filter.jpg""  onClick=""Find('"_ID_"1','"_ID_"','"_GLB_"','"_K_"')"" />"
 ;
 I TYP="N"!(TYP="E")!(TYP="H"),GLB'="",$$SMALLG(GLB),K>1 D
 .S VV="<select name="""_ID_""" id="""_ID_""">"
 .N N S N=$$FIRST^%W1FREPA(GLB)
 .F  S N=$O(@GLB1@(N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..S VV=VV_"<option value="""_N_""" "_$S(N=VL:" selected=""selected""",1:"")_" >"
 ..S VV=VV_N_"&nbsp;&nbsp;"_$$H2U^%L1FRM($P(A,"**"))_"</option>"
 .S VV=VV_"</select>"
 ;
 I TYP="B" S VV="<input type=""checkbox"" name="""_ID_""" id="""_ID_""" "_$S($$VL(K)!($$VL(K)="k"):" checked=""checked"" ",1:"")_" >"
 I TYP="D" D  ;; ^%W1DAT(ID,"")
 .;;S %ARG("OLDDAT")=1
 .S VV=$$STDT^%W1DAT(ID,"",$$VLDAT(K,"DD"),$$VLDAT(K,"MM"),$$VLDAT(K,"YY"))
 ;
 I TYP="T" D TIMENEW^%W1DAT(ID,$$VL(K),"",1)
 Q VV
 ;
VVPRINT(K)
 S VV=""
 I TYP="N"!(TYP="E")!(TYP="H") D
 .S VV="&nbsp;"_$$H2U^%L1FRM(VL)_"&nbsp;"
 .I GLB'="",K>1 D
 ..S VV=VV_"&nbsp;"_$S(VL="":"",1:$$H2U^%L1FRM($G(@GLB1@(VL))))_"&nbsp;"
 I TYP="B" S VV=$S($$VL(K)!($$VL(K)="k"):" + ",1:" - ")
 I TYP="D" S VV=$$VLDAT(K,"DD")_"."_$$VLDAT(K,"MM")_"."_$$VLDAT(K,"YY")
 I TYP="T" S VV=$$VL(K)
 S VV="<span style=""color:brown"">"_VV_"</span>"
 Q VV
 ;
TYP(K) Q $G(MRKVZ(K,"TYP"))
LEN(K) Q $G(MRKVZ(K,"LEN"))
ID(K) Q $G(MRKVZ(K,"ID"))
IDW(K) N ID,TYP
 S ID=$$ID(K)
 S TYP=$$TYP(K)
 I TYP="T" Q ID_"hr"
 I TYP="D" Q ID_"IDdd"
 Q ID
 ;
GLB(K) Q $G(MRKVZ(K,"GL"))
MUMPS1(K) Q $G(MRKVZ(K,"MUMPS1"))
MUMPS2(K) Q $G(MRKVZ(K,"MUMPS2"))
 ;
VL(K) ;
 I $D(@$$^W4MAIN("TMPARG")@("VL",K)) Q $G(^(K))
 N KEY S KEY=$G(MRKVZ(1,"VL")) I KEY="" Q ""
 I K=1 Q KEY
 ;
 N VL
 I $L($$SCR) S VL=$$GET^W4SPVL($$SCR,KEY,$$ID(K)) I VL'="<NOGET>" Q VL
 ;
 I K=2,$G(GLOB0)'="NAME" Q $P($P($G(@GLOB@(KEY)),"**"),"\")
 I K=2,$G(GLOB0)="NAME" Q $P($P($G(@GLOB@(KEY,1)),"**"),"\")
 ;
 I $$SCR="" Q $P($G(@GLOB@(KEY,1)),"\",K-2)
 ;
 D GA^W4SCREF($$SCR,GLOB_"("""_KEY_""")")
 Q $G(@$$ID(K))
 ;
VLDAT(K,PR) ;
 N DAT S DAT=$$VL(K)
 I $P(DAT,",")?5N S DAT=$$^%L1DC(DAT,1)
 S DAT=$TR(DAT,"/.","")
 I DAT'?6N Q ""
 I PR="DD" Q $E(DAT,1,2)
 I PR="MM" Q $E(DAT,3,4)
 I PR="YY" Q $E(DAT,5,6)
 Q ""
 ;
SMALLG(GLB) Q $$SMALLG^%W1FREPA(GLB)
GLOB(STAM) N GLOB D GLOB^W4SPIDK
 Q GLOB
TBLNAME(STAM) ;
 Q $$TBLNAME^W4SPIDK
 ;
GETSCR ;
 S SCR=$$SCR
 Q
 ;
SAVE(PRM) ;
 N (JB,PRM,%ARG)
 S KEY=$P(PRM,";") I KEY="" Q -1
 ;
 D GLOB^W4SPIDK
 ;
 D GETSCR
 ;
 I $$SCR="" D  Q 1
 .D GETRKVZ
 .S @GLOB@(KEY)=$$CLEAR(PRM,2)
 .N K F K=3:1 Q:'$D(MRKVZ(K))  D
 ..S $P(@GLOB@(KEY,1),"\",K-2)=$$CLEAR(PRM,K)
 ;
 ;----------------- SCR ---------------------
 N MRKVZ,K,ID
 D FRMRKV^%W1FREPA(SCR)
 ;
 S ER=0
 F K=1:1 Q:'$D(MRKVZ(K))  D  I ER'=0 S ER=$$IDW(K)_";"_ER_"::"_$G(MRKVZ(K,1)) Q
 .S ID=$G(MRKVZ(K,"ID")) Q:ID=""
 .S @ID=$$CLEAR(PRM,K)
 .N %FNAME S %FNAME=ID
 .I $G(MRKVZ(K,"MUMPS2"))'="" D
 ..X MRKVZ(K,"MUMPS2")
 ..I $G(%SC("ER")) S ER=$P(%SC("ER"),"~",2) S:ER="" ER="ERRKV" Q
 ..I $G(%SC("ST")) S ER=$P(%SC("ER"),"~",2) S:ER="" ER="ERRKV" Q
 ;
 I ER'=0 D  Q ER
 .N I F I=1:1 Q:'$D(MRKVZ(I))  D
 ..S @$$^W4MAIN("TMPARG")@("VL",I)=$$CLEAR(PRM,I)
 ;
 ;------------ NADO BUDET DEL VSTAVKU ( PRM - SCR,KEY, ID , $P(PRM,";",I) )
 N OK S OK=0
 I $L($G(KEY)) D
 .F K=1:1 Q:'$D(MRKVZ(K))  D
 ..S ID=$G(MRKVZ(K,"ID")) Q:ID=""
 ..N VL S VL=$$CLEAR(PRM,K)
 ..I $L($$SCR),$$PUT^W4SPVL($$SCR,KEY,ID,VL) S OK=1 Q
 ..I '$L($$SCR),$L($G(GLOB0)),$L($G(KEY)),$$PUTGL^W4SPVL(GLOB0,KEY,ID,VL) S OK=1 Q
 ;
 I $L($$SCR),$L($G(KEY)),$$PUTALL^W4SPVL($$SCR,KEY) Q 1
 I '$L($$SCR),$L($G(GLOB0)),$L($G(KEY)),$$PUTGLALL^W4SPVL(GLOB0,KEY) Q 1
 I OK Q 1
 ;
 D PUTALL^W4SCREF("",SCR,"A")
 ;
 N I,REF
 F I=1:1 Q:'$D(@$$^W4SCR@(SCR,"P","REF",I))  D
 .S REF=$G(^(I)),REF1=REF
 .I REF["($P," S REF2=$P(REF,"$P,",2),REF1=GLOB_"("_REF2
 .S @REF1=$G(@REF)
 Q 1
 ;
 ;
GETIDS(STAM) ;
 N MRKV,MRKVZ
 D GLOB^W4SPIDK
 I $$SCR'="" D  G GETIDS1
 .D GETSCR
 .D FRMRKV^%W1FREPA(SCR)
 .S MRKVZ(1,"VL")=$$KEY
 ;
 D GETRKVZ
 ;
GETIDS1 ;
 N IDS S IDS=""
 N I F I=1:1 Q:'$D(MRKVZ(I))  D
 .S IDS=IDS_$G(MRKVZ(I,"ID"))_";"
 Q IDS
 ;
 ;
CLEAR(PRM,K) ;
 N VL
 S VL=$$SPA^%L1FRM($P(PRM,";",K))
 I VL'?1N.N D
 .S VL=$$CNWEB^%L1FRM($$CLEAR^%L1FRM(VL))
 .I $G(MRKVZ(K,"TYP"))="H" S VL=$$INVH^%L1FRM(VL)
 Q VL
 ;
KEY(STAM) ;
 I $D(%ARG("KEY")) Q $G(%ARG("KEY"))
 Q $G(@$$^W4MAIN("TMPARG")@("KEY"))
 ;
SCR(STAM) ;
 N SCR
 D
 .I $D(%ARG("SCR")) S SCR=$G(%ARG("SCR")) Q
 .S SCR=$G(@$$^W4MAIN("TMPARG")@("SCR")) Q
 ;
 I SCR="W4LEVPR",$$DELIS^W4PRM S SCR="W4LEVPR1"
 Q SCR
 ;
 ;
PRINT(STAM)
 I $D(%ARG("PRINT")) Q $G(%ARG("PRINT"))
 Q $G(@$$^W4MAIN("TMPARG")@("PRINT"))
 ;
NODEL(STAM)
 I $D(%ARG("NODEL")) Q $G(%ARG("NODEL"))
 Q $G(@$$^W4MAIN("TMPARG")@("NODEL"))
 ;
CHANGEPRM(STAM)
 I $D(%ARG("CHANGE")) Q $G(%ARG("CHANGE"))
 Q $G(@$$^W4MAIN("TMPARG")@("CHANGE"))
 ;
DEL(KEY) ;
 D GLOB^W4SPIDK
 N STRING S STRING=KEY
 N FILE S FILE=GLOB
 D KF^%L1SCSV
 K @GLOB@(KEY)
 Q 1
 ;
CHANGE(PRM) ;
 N OLDKEY,NEWKEY
 S OLDKEY=$P(PRM,";")
 S NEWKEY=$P(PRM,";",2)
 I 'OLDKEY Q "0;NOOLDKEY"
 I 'NEWKEY Q "0;NONEWKEY"
 ;
 S SCR=$P(PRM,";",3)
 ;
 D GLOB^W4SPIDK
 I $D(@GLOB@(NEWKEY)) Q "0;NEWKEYEXIST"
 ;
 M @GLOB@(NEWKEY)=@GLOB@(OLDKEY)
 ;
 N STRING S STRING=OLDKEY
 N FILE S FILE=GLOB
 D KF^%L1SCSV
 ;
 K @GLOB@(OLDKEY)
 ;
 Q 1
 ;
FREE(PRM) ;
 N START,GL,OK,I,NMGL,IND
 S START=$P(PRM,";")
 S GL=$P(PRM,";",2)
 I GL="" Q ""
 S OK=""
 S NMGL=GL
 I $E(NMGL)="^" S NMGL=$E(NMGL,2,30)
 I NMGL["]" S NMGL=$P(NMGL,"]",2)
 I NMGL["|" S NMGL=$P(NMGL,"|",3)
 I NMGL["(" S NMGL=$P(NMGL,"(")
 S GLOB=$$^W4GL(NMGL)
 F I=START+1:1:99999 D  I '$D(@GLOB@(IND)) S OK=IND Q
 .S IND=I
 .I NMGL="NAME" S IND=$$DOP^W4NAME(I)
 ;
 Q OK
 ;
 ; 
WD() ; 
 I $$^W4TABLET=2 Q "98%"
 I $$PRINT Q "80%"
 Q "70%" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
