W4SPIDKX ; [ 23.04.26 13:50 ] [ 29.12.21 08:22 ] [ 14.04.21 08:49 ] 
 N (JB,%ARG,%REM,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4SPIDKX","%ARG=[%ARG & SRCH=SRCH")
 D PUT^%W1PRM("TMP",$G(%ARG("TMP")))
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""width:100%;overflow-x:auto"">",!
 S WD=$$WD
 ;;W "WD="_WD,!
 ;
 I $$PRINT,'$$VIEW D
 .W "<table style=""font-size:"_$$^W3FSZ(16)_""" ><tr>"
 . W "<td width=""25%"">"
 .  D HEADFUNC
 . W "</td>"
 . W "<td width=""50%"">"
 . W $$H2U^%L1FRM($$TBLNAME)
 . W "</td>"
 .W "</tr></table>",!
 .W "<br>",!
 ;
 W "<br>",!
 ;
 W "<table id=""Tbl"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""99%"" style=""font-size:"_$$^W3FSZ(10)_""" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3PRM)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3PRM)_""""
 W " >"
 S WD1="25px"
 I '$$PRINT W "<th width="""_WD1_""">&nbsp;</th>"
 W "<th >"_$$H2U^%L1FRM($$KEYNAME)_"</th>"
 W "<th >"_$$H2U^%L1FRM($$NAME(0))_"</th>"
 F J=1:1:$$COLDOP D
 .W "<th>"_$$H2U^%L1FRM($$NAME(J))_"</th>"
 ;
 I '$$PRINT W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 N N,I
 D GLOB
 ;
 D GET ; -- CREATE GLOB IF NEED
 ;
 D GLTMP
 ;
 S N="",I=0,K=0 F  S N=$O(@GLOB@(N)) Q:N=""  D
 .I '$$COND(N) Q
 .
 .W "<tr id=""tr"_N_""" "
 .W " onMouseOver=""ChangeColor(this)"" "
 .W " onMouseOut=""RestColor(this)"" "
 .I GLOB0="NEWCSR1" D
 ..I '$$VALYES(N,4) W " style=""background-color:grey"" "
 ..I $$VALYES(N,4) S K=K+1
 .W ">" S I=I+1
 .I $$NODEL,'$$PRINT W "<td style=""background-color:#eaeaea"">"_I_"</td>",!
 .
 .I '$$NODEL,'$$PRINT D
 ..W "<td align=""center"">"
 ..W " <span style=""font-size:"_$$^W3FSZ(7)_";color:grey"">"_I_"</span><br>",!
 ..W " <span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 ..W "  onClick=""InsertRow('"_N_"')""> + </span><br />"
 ..I GLOB0="PARSUG",$$HASITEMS(N) Q
 ..W " <span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" "
 ..W "  onClick=""DeleteRow('"_N_"')"" > - </span></td>"
 .
 .W "<td id=""cd"_N_""" "
 . I $$KEYD W " align=""center"" "
 .W ">&nbsp;"_$$KEYVL(N)_"&nbsp;"
 .I GLOB0="NEWCSR1",$$VALYES(N,4) W "<span style=""color:lightgrey;font-size:"_$$^W3FSZ(7)_""">"_K_"</span>"
 .I GLOB0="PARSUG",$$HASITEMS(N) D
 ..W "&nbsp;<input type=""button"" value="""_$$^%W1DICT("SHOWCONT")_""" "
 ..W " onClick=""ClickGroup('"_N_"')"" />"
 .W "</td>"
 .
 .W "<td align=""center"" valign=""center"""
 .I $$ENGNAME^W4TABL(GLOB0)!($$TYP^W4TABL($$ARG)'="H") W " dir=""LTR"" "
 .W " >"
 .W $$INPUT(N) ;;I 'SEL S CHN=1
 .W "</td>",!
 .S CHN=0
 .;
 .F J=1:1:$$COLDOP D
 ..W "<td valign=""center"" "
 ..W $S($$TYP(J)="H"!($E($$TYP(J))="C")!($$GL(J)'=""&'$$GL(J)):" dir=""RTL""",1:" dir=""LTR""")
 ..I $$TYP(J)="H" W $$^%W1ALIGN
 ..I $$TYP(J)'="H" W " align=""center"" "
 ..W " >&nbsp;"
 .. S SEL=0
 .. W $$INPUT(N_";"_J_";"_$$DFLT(J)) ;;I 'SEL S CHN=1
 ..W "</td>",!
 .;
CHN .I '$$PRINT D
 ..W "<td align=""center"">"
 .. W "<input name=""chn"" id=""chn"_N_""" type=""checkbox"" "_$S(CHN:"checked=""checked""",1:"")_" disabled=""disabled"" />"
 ..W "</td>",!
 .W "</tr>",!
 W "</table>",!
 W "<br>",!
 W "<br>",!
 W "<br>",!
 W "<br>",!
 W "</div>",!
 W "<br>",!
 W "<br>",!
 Q
 ;
 ;
SAVE(PRM) ;
 D PUT^%W3DEB("W4SPIDKX-SAVE","PRM=PRM")
 ;
 N CD,NM,NM1,MH,DESC,GR,SHOW,SCR,LSCR
 S CD=$P(PRM,";")
 ;
 N GLOB D GLOB
 D PUT^%W3DEB("W4SPIDKX-SAVE","GLOB=GLOB & CD=CD")
 ;
 I $D(@$$^W4MAIN("TMPDEL")@(CD)) D  Q 1
 .K @$$^W4MAIN("TMPDEL")@(CD)
 .K @GLOB@(CD)
 ;
 D GLTMP
 ;
 S NM=$$CNWEB^%L1FRM($P(PRM,";",2))
 S NM1=$S($$^%W1DIR="RTL"&'$$ENGNAME^W4TABL(GLOB0):$$INVH^%L1FRM(NM),1:NM)
 ;;S NM1=NM
 ;
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 ;
 I LSCR,$D(@W4SP@(SCR,"SAVE"))#2 X @W4SP@(SCR,"SAVE") Q 1
 ;
 I LSCR,$D(@W4SP@(SCR,"PUT",0))#2 X @W4SP@(SCR,"PUT",0)
 ;
 I LSCR,'($D(@W4SP@(SCR,"PUT",0))#2),'$$PUTMUST D
 .I $L($G(@GLOB@(CD))),'$L(NM1) Q
 .S @GLOB@(CD)=NM1
 ;
 I 'LSCR,$L(NM1) D
 .S @GLOB@(CD)=NM1
 ;
 N J F J=3:1:$L(PRM,";") D
 .S NM=$$CNWEB^%L1FRM($P(PRM,";",J))
 .I $$TYP(J-2)="H",$$^%W1DIR="RTL" S NM=$$INVH^%L1FRM(NM)
 .
 .I LSCR,$D(@W4SP@(SCR,"PUT",J-2))#2 X @W4SP@(SCR,"PUT",J-2) Q
 .I LSCR,'($D(@W4SP@(SCR,"PUT",J-2))#2),$$PUTMUST Q
 .N ARGGL S ARGGL=$G(@$$^W4MAIN("TMPARG")@("GLOB"))
 .I $L(ARGGL),$D(@W4SP@(ARGGL,"PUT",J-2))#2 X @W4SP@(ARGGL,"PUT",J-2) Q
 .S $P(@GLOB@(CD,1),"\",J-2)=NM
 ;
 K @$$^W4MAIN("VRM")
 Q 1
 ;
 ;
SAVEND(STAM) ;
 N SCR,LSCR,ER
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 ;
 K @$$^W4MAIN("TMPSPER")
 I LSCR,$D(@W4SP@(SCR,"PUT"))#2 X @W4SP@(SCR,"PUT")
 I $D(@$$^W4MAIN("TMPSPER")) S ER=$G(^("TMPSPER")) K ^("TMPSPER") Q ER
 ;
 K @$$^W4MAIN("TMPDEL")
 K @$$^W4MAIN("TMPLAST")
 Q 1
 ;
 ;
DELROW(CD) ;
 Q:'$G(JB)
 I $D(@$$^W4MAIN("TMPDEL")@(CD)) K ^(CD) Q
 N GLOB D GLOB,GLTMP
 S @$$^W4MAIN("TMPDEL")@(CD)=$G(@GLOB@(CD))
 Q
 ;
 ;
NEWCOD(STAM) ;
 N GLOB D GLOB,GLTMP
 N A S A=$O(@GLOB@(9999999),-1)+1
 I A'>$G(@$$^W4MAIN("TMPLAST")) D
 .S A=$G(@$$^W4MAIN("TMPLAST"))+1
 S @$$^W4MAIN("TMPLAST")=A
 Q A
 ;
GLOB ;
 N PRMAIN S PRMAIN=0
 I $L($G(%ARG("GLOB"))) S GLOB=%ARG("GLOB") G GLOBM
 S GLOB=$G(@$$^W4MAIN("TMPARG")@("GLOB"))
 Q:GLOB=""
GLOBM S GLOB0=GLOB S:$E(GLOB)="^" GLOB0=$E(GLOB,2,20)
 S @$$^W4MAIN("TMPARG")@("GLOB")=GLOB0
 I GLOB0["[W4MAIN]" S GLOB0=$P(GLOB0,"]",2),PRMAIN=4
 I GLOB0["[M]" S GLOB0=$P(GLOB0,"]",2),PRMAIN=4
 I GLOB0["[T]" S GLOB0=$P(GLOB0,"]",2),PRMAIN=4
 I $E(GLOB0,1,3)="TMP" S PRMAIN=4
 I $E(GLOB0)="[" S GLOB0=$P(GLOB0,"]",2),PRMAIN=1
 S @$$^W4MAIN("TMPARG")@("GLOB0")=GLOB0
 I 'PRMAIN S GLOB=$$^W4GL(GLOB0)
 I PRMAIN=4 S GLOB="^[$$^W3MAIN]"_GLOB0_"($$^%W1JB)" G GLOBE
 I PRMAIN S GLOB="^[$$^W3MAIN]"_GLOB0
GLOBE Q
 ;
NODEL(STAM) ;
 N W4SP D W4SP
 I $D(@$$^W4MAIN("TMPARG")@("NODEL")) Q ^("NODEL")
 I '$L($$SCR) Q 0
 I $D(@W4SP@($$SCR,"NODEL")) Q 1
 Q 0
 ;
PUTMUST(STAM) ;
 I $D(@$$^W4MAIN("TMPARG")@("PUTMUST")) Q ^("PUTMUST")
 I '$L($$SCR) Q 0
 N W4SP D W4SP
 I $D(@W4SP@($$SCR,"PUTMUST")) Q 1
 Q 0
 ;
 ;
GLOBPRM ;
 I $L($$SCR),$D(^[$$^W3MAIN]W4SP($$SCR,"SETPRM"))#2 D  Q
 .X ^("SETPRM")
 ;
 N GLOB,GLOB0 D GLOB
 I $L($$SCR) S GLOB0=$$SCR
 Q:$G(GLOB0)=""
 I '$D(@$$^W4TABL@(GLOB0)) Q
 I '$D(@$$^W4MAIN("TMPARG")@("TBLNAME")) D
 .S @$$^W4MAIN("TMPARG")@("TBLNAME")=$$TBLNAME^W4TABL(GLOB0)
 I '$D(@$$^W4MAIN("TMPARG")@("KEYSIZE")) D
 .S @$$^W4MAIN("TMPARG")@("KEYSIZE")=$$KEYSIZE^W4TABL(GLOB0)
 I '$D(@$$^W4MAIN("TMPARG")@("KEYNAME")) D
 .S @$$^W4MAIN("TMPARG")@("KEYNAME")=$$KEYNAME^W4TABL(GLOB0)
 I '$D(@$$^W4MAIN("TMPARG")@("KEYTYPE")) D
 .S @$$^W4MAIN("TMPARG")@("KEYTYPE")=$$KEYTYPE^W4TABL(GLOB0)
 I '$D(@$$^W4MAIN("TMPARG")@("NAME")) D
 .S @$$^W4MAIN("TMPARG")@("NAME")=$$NAME^W4TABL(GLOB0)
 I '$D(@$$^W4MAIN("TMPARG")@("LEN")) D
 .S @$$^W4MAIN("TMPARG")@("LEN")=$$LEN^W4TABL(GLOB0)
 I '$D(@$$^W4MAIN("TMPARG")@("TYP")) D
 .S @$$^W4MAIN("TMPARG")@("TYP")=$$TYP^W4TABL(GLOB0,0)
 I '$D(@$$^W4MAIN("TMPARG")@("VLDPROG")) D
 .S @$$^W4MAIN("TMPARG")@("VLDPROG")=$$VLDPROG^W4TABL(GLOB0)
 ;
 N J F J=1:1:$$COLDOP D
 .I '$D(@$$^W4MAIN("TMPARG")@("NAME"_J)) D
 ..S @$$^W4MAIN("TMPARG")@("NAME"_J)=$$NAME^W4TABL(GLOB0,J)
 .I '$D(@$$^W4MAIN("TMPARG")@("LEN"_J)) D
 ..S @$$^W4MAIN("TMPARG")@("LEN"_J)=$$LEN^W4TABL(GLOB0,J)
 .I '$D(@$$^W4MAIN("TMPARG")@("TYP"_J)) D
 ..S @$$^W4MAIN("TMPARG")@("TYP"_J)=$$TYP^W4TABL(GLOB0,J)
 .I '$D(@$$^W4MAIN("TMPARG")@("GL"_J)) D
 ..S @$$^W4MAIN("TMPARG")@("GL"_J)=$$GL^W4TABL(GLOB0,J)
 .I '$D(@$$^W4MAIN("TMPARG")@("MUST"_J)) D
 ..S @$$^W4MAIN("TMPARG")@("MUST"_J)=$$MUST^W4TABL(GLOB0,J)
 .I '$D(@$$^W4MAIN("TMPARG")@("DFLT"_J)) D
 ..S @$$^W4MAIN("TMPARG")@("DFLT"_J)=$$DFLT^W4TABL(GLOB0,J)
 Q
 ;
D(PRM)
 N GLOB D GLOB,GLTMP
 I $G(PRM)="" Q $D(@GLOB)
 Q $D(@GLOB@(PRM))
 ;
COLDOP(STAM) ;
 N J F J=1:1 Q:'$D(@$$^W4MAIN("TMPARG")@("NAME"_J))
 I '(J-1),$L($G(GLOB0)) Q $$COLDOP^W4TABL(GLOB0)
 Q (J-1)
 ;
VL(RKV)
 N VL
 S VL=$G(@$$^W4MAIN("TMPARG")@(RKV))
 Q VL
 ;
COND(N) ;
 N W4SP N %COND,SCR,LSCR S %COND=1
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 I LSCR,$L($G(@W4SP@(SCR,"COND"))) X ^("COND")
 Q %COND
 ;
NAME(J) ;
 I +$G(J)=0 S J=""
 Q $$VL("NAME"_J)
 ;
LEN(J) ;
 I +$G(J)=0 S J=""
 N LEN S LEN=$$VL("LEN"_J)
 I 'LEN S LEN=12
 Q LEN
 ;
TYP(J) ;
 I +$G(J)=0 S J=""
 N TYP S TYP=$$VL("TYP"_J)
 I TYP="" S TYP="E"
 Q TYP
 ;
MUST(J) ;
 I +$G(J)=0 S J=""
 N MUST S MUST=$$VL("MUST"_J)
 I MUST="" S MUST="N"
 I MUST="Y"!(MUST=1) Q 1
 Q 0
 ;
DFLT(J) ;
 I +$G(J)=0 S J=""
 N DFLT S DFLT=$$VL("DFLT"_J)
 Q DFLT
 ;
OU(J) ;
 N SCR,LSCR
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 S J=+$G(J)
 I $L(SCR) Q $D(@W4SP@(SCR,"GET",J,"OU"))
 Q 0
 ;
BOOL(J) I $$TYP(J)="B" Q 1
 Q 0
 ;
TIME(J) I $$TYP(J)="T" Q 1
 Q 0
 ;
DATE(J) I $$TYP(J)="D" Q 1
 Q 0
 ;
DAY(J) I $$TYP(J)="DY" Q 1
 Q 0
 ;
COLORB(J) I $$TYP(J)="CB" Q 1
 Q 0
 ;
COLORF(J) I $$TYP(J)="CF" Q 1
 Q 0
 ;
GL(J) ;
 I +$G(J)=0 S J=""
 N GL S GL=$$VL("GL"_J)
 Q GL
 ;
VAL(N,J) ;
 I $G(N)="" Q ""
 N GLOB,GLOB0,VAL D GLOB,GLTMP
 D W4SP
 S J=+$G(J)
 I $L($$SCR),$D(@W4SP@($$SCR,"GET",J)) Q @(@W4SP@($$SCR,"GET",J))
 ;
 I +$G(J)=0 Q $G(@GLOB@(N))
 N ARGGL S ARGGL=$G(%ARG("GLOB"))
 I $L(ARGGL),$D(@W4SP@(ARGGL,"GET",J)) Q @(@W4SP@(ARGGL,"GET",J))
 ;
 S VAL=$P($G(@GLOB@(N,1)),"\",J)
 ;
 I VAL="" D
 .I $L(ARGGL),$D(@W4SP@(ARGGL,"INI",J))#2 S VAL=@(@W4SP@(ARGGL,"INI",J)) Q
 .;
 .S VAL=$$DFLT(J)
 Q VAL
 ;
 ;
VALYES(N,J)
 I $$VAL(N,J) S SEL=1 Q 1
 I $$VAL(N,J)="k" S SEL=1 Q 1
 I $$VAL(N,J)=0 S SEL=1 Q 0
 I $$VAL(N,J)="l" S SEL=1 Q 0
 Q 0
 ;
VALDD(N,J)
 N VL S VL=$TR($$VAL(N,J),"./","")
 I VL'?6N Q ""
 Q $E(VL,1,2)
 ;
VALMM(N,J)
 N VL S VL=$TR($$VAL(N,J),"./","")
 I VL'?6N Q ""
 Q $E(VL,3,4)
 ;
VALYY(N,J)
 N VL S VL=$TR($$VAL(N,J),"./","")
 I VL'?6N Q ""
 Q $E(VL,5,6)
 ;
VALHR(N,J)
 N VL S VL=$TR($$VAL(N,J),":","")
 Q $E(VL,1,2)
 ;
VALMN(N,J)
 N VL S VL=$TR($$VAL(N,J),":","")
 Q $E(VL,3,4)
 ;
 ;
KEYSIZE(STAM) ;
 Q $$VL("KEYSIZE")
 ;
KEYNAME(STAM) ;
 I $L($G(MRKVZ(1,1))) Q MRKVZ(1,1)
 Q $$VL("KEYNAME")
 ;
KEYD(STAM) ;
 I $$ARG="" Q 0
 I $$KEYTYPE^W4TABL($$ARG)="D" Q 1
 Q 0
 ;
KEYT(STAM) ;
 I $$ARG="" Q 0
 I $$KEYTYPE^W4TABL($$ARG)="T" Q 1
 Q 0
 ;
KEYVL(N) ;
 I $$KEYD,N?5N Q $ZD(N,"DD.MM.YY")
 Q N
 ;
VLDPROG(STAM)
 Q $$VL("VLDPROG")
 ;
ARG(STAM)
 N ARG S ARG=$$SCR
 I ARG="" S ARG=$G(@$$^W4MAIN("TMPARG")@("GLOB0"))
 Q ARG
 ;
TBLNAME(STAM)
 I $L($G(MRKVZ("KOT"))) Q MRKVZ("KOT")
 Q $$VL("TBLNAME")
 ;
DOP(J) ;
 I $G(J) Q "dop"
 Q ""
 ;
 ;
INPUT(PRM) ;
 N CD,J,INP,GLOB,GLOB0,DFLT D GLOB
 S CD=$P(PRM,";")
 S J=$P(PRM,";",2)
 S DFLT=$P(PRM,";",3)
 ;
 S INP="&nbsp;"
 ;
 I $$BOOL(J) D  G EINP
 .S INP="<input id=""name"_CD_$$DOP(J)_J_""" "
 .S INP=INP_" type=""checkbox"" "
 .I $$OU(J)!$$PRINT S INP=INP_" disabled=""disabled"""
 .S INP=INP_$S($$VALYES(CD,J):" checked=""checked""",1:"")
 .S INP=INP_$$ONCHANGE(CD)_" />"
 ;
 I $$OU(J)!$$PRINT D  G EINP ; -- NOT EDIT
 .N VAL S VAL=$$VAL(CD,J)
 .I $$TYP(J)="H" S INP=$$H2U^%L1FRM(VAL) D  Q
 ..I $$MULTY(J) S INP=$$RPL^%L1FRM(INP,"_","&nbsp;<BR>&nbsp;")
 .S INP=VAL
 .I $E(INP,1,4)="http" D
 ..S INP="<a href="""_INP_""" target=""_blank"" >"_INP_"</a>"
 .Q
 ;
 I $$TIME(J) D  G EINP
 .S INP="<select id=""name"_CD_$$DOP(J)_J_"hr"" "_$$ONCHANGE(CD)_" >"
 .F I=0:1:23 D
 ..N NN S NN=$TR($J(I,2)," ",0)
 ..I NN=$$VALHR(CD,J) S SEL=1
 ..S INP=INP_"<option value="""_NN_""""_$S(+NN=+$$VALHR(CD,J):" selected=""selected""",1:"")_" >"_NN_"</option>"
 .S INP=INP_"</select>"
 .S INP=INP_"<select id=""name"_CD_$$DOP(J)_J_"mn"" "_$$ONCHANGE(CD)_" >"
 .F I=0:15:45 D
 ..N NN S NN=$TR($J(I,2)," ",0)
 ..I NN=$$VALMN(CD,J) S SEL=1
 ..S INP=INP_"<option value="""_NN_""""_$S(+NN=+$$VALMN(CD,J):" selected=""selected""",1:"")_" >"_NN_"</option>"
 .S INP=INP_"</select>"
 ;
 I $$DAY(J) D  G EINP
 .S INP="<select id=""name"_CD_$$DOP(J)_J_""" "_$$ONCHANGE(CD)_" >"
 .N I
 .F I=1:1:7 D
 ..S INP=INP_"<option value="""_I_""""
 ..I I=$$VAL(CD,J) S INP=INP_" selected=""selected"""
 ..S INP=INP_" >"_$$^%W1DICT("DAY"_I)_"</option>"
 .S INP=INP_"</select>"
 ;
 I $$DATE(J) D  G EINP
 .S SEL=1
 .N %W1DAT S %W1DAT("CHANGE")="OnChange('"_CD_"')"
 .N CD1 S CD1=CD
 .I CD="" S CD=+$H
 .I CD?5N S CD1=$ZD(CD,"DDMMYY")
 .S %ARG("OLDDAT")=1
 .S INP=$$STDT^%W1DAT("name"_CD_$$DOP(J)_J,"",$$VALDD(CD1,J),$$VALMM(CD1,J),$$VALYY(CD1,J))
 ;
 I $$COLORB(J)!$$COLORF(J) D  G EINP
 .S SEL=1
 .N KIND S KIND="BG"
 .I $$COLORF(J) S KIND="FG"
 .N ID,IDV,IDE S ID="name"_CD_$$DOP(J)_J
 .S IDV="preview"_CD_$$DOP(J)_J
 .S IDE="name"_CD_$$DOP(J)_$$GL(J)
 .S INP="<input type=""text"" id="""_ID_""" size=""5"" "
 .
 .N VAL S VAL=$$SPA^%L1FRM($$VAL(CD,J))
 .S INP=INP_" value="""_VAL_""" "
 .N CMD S CMD=" onClick=""OnClickColor(event,'"_ID_"','"_IDV_"','"_IDE_"','"_KIND_"');OnChange('"_CD_"')"" "
 .I KIND="BG" S INP=INP_" onChange=""OnChangeBGColor('"_CD_"','"_IDV_"','"_ID_"','"_IDE_"')"" "
 .I KIND="FG" S INP=INP_" onChange=""OnChangeFGColor('"_CD_"','"_IDV_"','"_ID_"','"_IDE_"')"" "
 .S INP=INP_" style=""font-size:"_$$^W3FSZ(10)_""" "
 .S INP=INP_">&nbsp;&nbsp;<span id="""_IDV_""" class=""colorpreview"" "
 .S INP=INP_" style=""background-color:"_VAL_""" "
 .S INP=INP_" "_CMD
 .S INP=INP_"></span>"
 ;
 I $$GL(J)=""!$$GL(J),'$$BOOL(J) D  G EINP
 .S SEL=1
 .S ID="name"_CD_$S(J:"dop"_J,1:"")
 .
 .I '$$MULTY(J) D
 ..S INP="<input id="""_ID_""" type=""text"""
 ..S INP=INP_" size="""_($$LEN(J)-2)_""" " ;;maxlength="""_$$LEN(J)_""""
 .
 .I $$MULTY(J) D
 ..S INP="<textarea id="""_ID_""" "
 ..S INP=INP_" cols="""_$P($$LEN(J),"*")_""" rows="""_$P($$LEN(J),"*",2)_""" " ;;maxlength="""_$$LEN(J)_""""
 .
 .N PRENG S PRENG=0
 .
 .I $$TYP(J)="N"!('J&$$ENGNAME^W4TABL(GLOB0)) D
 ..S INP=INP_" dir=""LTR"" ",PRENG=1
 ..I $$TYP(J)="N" S INP=INP_" onFocus=""this.select()"" "
 .
 .I J,$$TYP(J)="E" D
 ..;;S INP=INP_" OnKeyUp=""EnglishOnly(event,'"_ID_"')"" "
 .
 .S INP=INP_" style="""
 .
 .N PRM S PRM=$$GL(J) I PRM D
 ..N BGN,FGN S BGN=$P(PRM,";"),FGN=$P(PRM,";",2)
 ..I BGN S INP=INP_"background-color:"_$$VAL(CD,BGN)_";"
 ..I FGN S INP=INP_"color:"_$$VAL(CD,FGN)_";"
 ..I PRENG,'BGN,'FGN S INP=INP_"text-align:right"
 ..I BGN!FGN S INP=INP_"text-align:center"
 .
 .S INP=INP_";font-size:"_$$^W3FSZ(11)
 .S INP=INP_""""
 .
 .N VAL S VAL=$$VAL(CD,J)
 .D
 ..N GLOB D GLOB
 ..I $$ENGNAME^W4TABL(GLOB0),'J Q
 ..I $E($$TYP(J))="H" S VAL=$$H2U^%L1FRM(VAL)
 ..I $$GL(J) S VAL="Preview"
 .
 .I '$$MULTY(J) S INP=INP_" value="""_VAL_""" "
 .S INP=INP_$$ONCHANGE(CD)
 .I '$$MULTY(J) S INP=INP_" />&nbsp;" Q
 .;
 .S INP=INP_">"_$TR(VAL,"_",$C(10))_"</textarea>"
 ;
 I $$GL(J)'="",'$$GL(J) D SELFROM(CD,J) G EINP
EINP ;
 Q INP
 ;
 ;
GLSEL ;
 N A S A=$G(^(NN))
 I NN=$$VAL(CD,J) S SEL=1
 S INP=INP_"<option value="""_NN_""""_$S(NN=$$VAL(CD,J):" selected=""selected""",1:"")_" >"_NN_" "_$S(GL1["dev":" : "_A,1:$$H2U^%L1FRM(A))_"</option>"
 Q
 ;
 ;
SELFROM(CD,J) ;
 ; INPUT: CD,J
 ; OUTPUT - INP
 N GL S GL=$$GL(J)
 N ID S ID="name"_CD_$$DOP(J)_J
 N VL S VL=$$VAL(CD,J)
 N TYP S TYP=$$TYP(J)
 N LEN S LEN=$$LEN(J)
 N JJ,NN S NN="" F JJ=1:1:20 S NN=$O(@GL@(NN)) Q:NN=""
 ;
 I NN'="" D  Q
 .S:$E(GL)="^" GL=$E(GL,2,25)
 .N VV S VV="<input type=""text"" style=""text-align:right"""
 .S VV=VV_" dir="""_$S(TYP="H":"RTL",1:"LTR")_""""
 .S VV=VV_" size="""_LEN_""""
 .S VV=VV_" maxlength="""_LEN_""""
 .S VV=VV_$S(TYP="H":"",1:" onClick=""this.select()""")
 .S VV=VV_" name="""_ID_""" id="""_ID_""""
 .S VV=VV_" "_$$ONCHANGE(CD)
 .S VV=VV_" value="""_VL_""">"
 .S VV=VV_" &nbsp;&nbsp; <input type=""button"""
 .S VV=VV_" value="""_$$^%W1DICT("SEARCH")_""""
 .S VV=VV_" onClick=""Find('"_ID_"','"_GL_"')"" />"
 .S INP=VV
 ;
 S INP=$G(INP)_" <select dir="""_$S(GL["dev":"LTR",1:$$^%W1DIR)_""" id="""_ID_""" "_$$ONCHANGE(CD)_" >"
 S INP=INP_"<option value="""">"_$$^%W1DICT("CHOICEDATA")_"</option>"
 ;
 N PRMAIN S PRMAIN=0
 I GL["[]" S GL=$P(GL,"[]",2) S PRMAIN=1
 I GL["dev" S PRMAIN=1
 ;
 ;
 N GL1 S GL1=$$GL1(GL)
 ;
 D
 .N NN S NN=""
 .F  S NN=$O(@GL1@(NN)) Q:NN=""  D GLSEL
 ;
 S INP=INP_"</select>"
 ;
 Q
 ;
 ;
GL1(GL) ;
 N PRMAIN S PRMAIN=0
 I GL["[]" S GL=$P(GL,"[]",2) S PRMAIN=1
 I GL["|M|" S GL=$P(GL,"|",3) S PRMAIN=1
 I GL["dev" S PRMAIN=1
 ;
 I 'PRMAIN Q $$^W4GL(GL)
 Q "^["_$$^W3MAIN_"]"_GL
 ;
SCR(STAM)
 Q $$SCR^W4SPVIDK
 ;
SAVETABLES(STAM)
 Q 1
 ;
W4SP ;
 S W4SP="^[$$^W3MAIN]W4SP"
 Q
 ;
GET ;
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 ;
 N GLOB,GLOB0 D GLOB,GLTMP
 I LSCR,$D(@W4SP@(SCR,"GET"))#2 X @W4SP@(SCR,"GET")
 Q
 ;
 ;
GLTMP ;
 N TMP S TMP=$G(%ARG("TMP"))
 I TMP="" S TMP=$$GET^%W1PRM("TMP")
 I TMP["UNDEF" S TMP=""
 I $L(TMP) S GLOB=$$^W4MAIN(TMP)
 Q
 ;
HEADFUNC ;
 N W4SP D W4SP
 N SCR S SCR=$$SCR Q:'$L(SCR)
 I $D(@W4SP@(SCR,"HEADFUNC"))#2 X @W4SP@(SCR,"HEADFUNC") Q
 W "&nbsp;"
 Q
 ;
 ;--------------------------------- CALLS --------------------------------
 ;
PRINT(STAM) ;
 I $G(%ARG("PRINT")) Q 1
 I $$VIEW Q 1
 Q 0
 ;
VIEW(STAM) I $G(%ARG("VIEW")) Q 1
 Q 0
 ;
CHKFILL(STAM) ;
 I $$KEYD Q 0
 Q 1
 ;
INIT ;
 I '$G(%ARG("FIRST")) Q
 D ^W4BGBODY
 D ^W4CSS
 Q
 ;
VLD(PRM) ;
 N RES S RES=1
 D PUT^%W3DEB("W4SPIDK-VLD","PRM=PRM")
 F J=1:1:$$COLDOP D  Q:RES'=1
 .I $$MUST(J),$P(PRM,";",J+2)=""  D
 ..S RES="WRONGFIELDVALUE;name"_$P(PRM,";")_$$DOP(J)_J_";"_$$NAME(J)
 I RES=1,$$VLDPROG'="" D
 .X "S RES=$$"_$$VLDPROG_"(PRM)"
 Q RES
 ;
ONCHANGE(CD)
 Q " onChange=""OnChange('"_CD_"')"" "
 ;
IFVIEW(STAM) ;
 I $$VIEW Q " disabled=""disabled"" "
 Q ""
 ;
CRSUG ;
 N N,SUG
 K @$$^W4MAIN("VRM")
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .S SUG=$$SUG^W4P(N) Q:SUG=""
 .S @$$^W4MAIN("VRM")@(SUG,N)=""
 Q
 ;
HASITEMS(KV) ;
 I $D(@$$^W4MAIN("VRM")@(KV))>9 Q 1
 Q 0
 ;
WD(STAM)
 D PUT^%W1PRM("TMP",$G(%ARG("TMP")))
 N WD S WDCOL=10
 I $G(%ARG("WDCOL")) S WDCOL=%ARG("WDCOL")
 S WD=70+($$COLDOP*WDCOL)
 I WD>100 S WD=100
 Q WD
 ;
MULTY(J) ;
 Q $$LEN(J)["*"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
