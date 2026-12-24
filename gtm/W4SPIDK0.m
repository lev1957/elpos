W4SPIDK ; [ 30.09.16 16:06 ] [ 29.09.16 03:27 ] [ 27.09.16 12:10 ] 
 N (JB,%ARG,%REM,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D SETGL
 I $G(%ARG("GLOB"))="P1SL",$$SLAU^W4PRM S %ARG("VIEW")=1
 D PUT^%W3DEB("W4SPIDK","%ARG=[%ARG & SRCH=SRCH")
 D PUT^%W1PRM("TMP",$G(%ARG("TMP")))
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 S WD=60+($$COLDOP*10)
 I WD>100 S WD=100
 ;
 I $$SCR="W4PSWDRG" D
 .N A
 .W "<table dir="""_$$^%W1DIR_""" width=""80%"" >",!
 . W "<tr>"
 .  W "<td>"
 .   W $$^%W1DICT("PSWPREFIX")
 .   W " <input type=""text"" id=""prefix"" size=""1"" "
 .   W " onClick=""this.select()"" "
 .   W "  maxlength=""1"" value="""_$G(@$$^W4PRM@("BGPSW"))_""" />"
 .  W "</td>"
 . W "</tr>",!
 .W "</table>",!
 ;
 I $$SCR="SHULHAN" D
 .N A
 .W "<table dir="""_$$^%W1DIR_""" width=""80%"" >",!
 . W "<tr>"
 .  W "<td>"
 .   W "<select id=""sugs"" onChange=""ChangeSugS()"" >",!
 .    W "<option value=""ALL"">"_$$^%W1DICT("ALLTABLEGROUPS")_"</option>",!
 .    W "<option value=""NONE"">"_$$^%W1DICT("TABLESWITHOUTGROUP")_"</option>",!
 .    S N="" F  S N=$O(@$$^W4GL("SUGS")@(N)) Q:N=""  D
 . .   S A=$G(^(N))
 . .   W "<option value="""_N_""" "
 . .   I $G(%ARG("SUGS")),N=$G(%ARG("SUGS")) W " selected=""selected"" "
 . .   ;;I '$G(%ARG("SUGS")),N=1 W " selected=""selected"" "
 . .   W ">"_$$H2U^%L1FRM(A)_"</option>",!
 .  W "</select>",!
 .  W "</td>"
 .  ;D
 .  .W "<td>"
 .  .  D ROUNDBUT^%W1JS("crtblgr",$$^%W1DICT("CREATEGROUPTABLES"),"CreateGroupTables()","color:green","wh,22")
 .  .W "</td>"
 . W "</tr>",!
 .W "</table>",!
 .W "<br>",!
 ;
 I $$PRINT,'$$VIEW D
 .W "<table style=""font-size:"_$$^W3FSZ(16)_""" ><tr>"
 . W "<td width=""25%"">"
 .  D HEADFUNC
 . W "</td>"
 . W "<td width=""50%"">"
 . S MSD=$$GET^%W1PRM("MSD")
 . W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" : "_$$H2U^%L1FRM($$TBLNAME)
 . W "</td>"
 .W "</tr></table>",!
 .W "<br>",!
 ;
 I $$SCR="W4MDP" D
 .W $$^%W1DICT("SHOWFIRELIST")
 .W "&nbsp;&nbsp;<input id=""fire"" type=""checkbox"" "
 .W " onClick=""ChangeFire(this)"" "
 .I $$GETP^%W1PRM("MDPFIRE") W "checked=""checked"" "
 .W ">"
 .W "<br>",!
 ;
 I $$SCR="W4DEV" W $$^%W1DICT("MYADDR")_" : "_%REM,"<br>",!
 W "<br>",!
 ;
 W "<table id=""Tbl"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width="""_WD_"%"" style=""font-size:"_$$^W3FSZ(10)_""" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3PRM)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3PRM)_""""
 W " >"
 N WD1 S WD1="3%"
 I $$NODEL S WD1="2%"
 I '$$PRINT W "<th width="""_WD1_""">&nbsp;</th>"
 ;;I '$$PRINT W "<th>&nbsp;</th>"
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
 I GLOB0="PARSUG" D CRSUG
 ;
 D GET ; -- CREATE GLOB IF NEED
 ;
 D GLTMP
 ;
 S N="",I=0 F  S N=$O(@GLOB@(N)) Q:N=""  Q:$$^W4MSL(N)&($$SCR="SHULHAN")  D
 .I '$$COND(N) Q
 .
 .W "<tr id=""tr"_N_""">" S I=I+1
 .I $$NODEL,'$$PRINT W "<td style=""background-color:#eaeaea"">"_I_"</td>",!
 .I '$$NODEL,'$$PRINT D
 ..W "<td align=""center""><span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 ..W " onClick=""InsertRow('"_N_"')""> + </span><br />"
 ..I GLOB0="PARSUG",$$HASITEMS(N) Q
 ..W "<span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" "
 ..W " onClick=""DeleteRow('"_N_"')"" > - </span></td>"
 .
 .W "<td id=""cd"_N_""" "
 . I $$KEYD W " align=""center"" "
 .W ">&nbsp;"_$$KEYVL(N)_"&nbsp;"
 .I GLOB0="PARSUG",$$HASITEMS(N) D
 ..W "&nbsp;<input type=""button"" value="""_$$^%W1DICT("SHOWCONT")_""" "
 ..W " onClick=""ClickGroup('"_N_"')"" />"
 .W "</td>"
 .
 .W "<td align=""center"" valign=""center"""
 .I $$ENGNAME^W4TABL(GLOB0)!($$TYP^W4TABL($$ARG)'="H") W " dir=""LTR"" "
 .W " >&nbsp;"
 .W $$INPUT(N) ;;I 'SEL S CHN=1
 .W "</td>",!
 .S CHN=0
 .;
 .F J=1:1:$$COLDOP D
 ..W "<td align=""center"" valign=""center"" "
 ..W $S($$TYP(J)="H"!($E($$TYP(J))="C")!($$GL(J)'=""&'$$GL(J)):" dir=""RTL""",1:" dir=""LTR""")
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
 .I $$SCR="W4ORDPLC" W $$ORDPLC2(N)
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 D PUT^%W3DEB("W4SPIDK-SAVE","PRM=PRM")
 ;
 N CD,NM,NM1,MH,DESC,GR,SHOW,SCR,LSCR
 S CD=$P(PRM,";")
 ;
 N GLOB D GLOB
 D PUT^%W3DEB("W4SPIDK-SAVE","GLOB=GLOB & CD=CD")
 ;
 I $D(@$$^W4MAIN("TMPDEL")@(CD)) D  Q 1
 .K @$$^W4MAIN("TMPDEL")@(CD)
 .K @GLOB@(CD)
 ;
 D GLTMP
 ;
 S NM=$$CNWEB^%L1FRM($P(PRM,";",2))
 S NM1=$S($$^%W1DIR="RTL"&'$$ENGNAME^W4TABL(GLOB0):$$INVH^%L1FRM(NM),1:NM)
 ;
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 ;
 I LSCR,$D(@W4SP@(SCR,"SAVE"))#2 X @W4SP@(SCR,"SAVE") Q 1
 ;
 I LSCR,$D(@W4SP@(SCR,"PUT",0))#2 X @W4SP@(SCR,"PUT",0)
 ;
 I LSCR,'($D(@W4SP@(SCR,"PUT",0))#2),'$$PUTMUST D
 .I $D(@W4SP@(SCR,"GET",0,"OU")) Q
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
 .I LSCR,$D(@W4SP@(SCR,"GET",J-2,"OU")) Q
 .I LSCR,'($D(@W4SP@(SCR,"PUT",J-2))#2),$$PUTMUST Q
 .N ARGGL S ARGGL=$G(@$$^W4MAIN("TMPARG")@("GLOB"))
 .I $L(ARGGL),$D(@W4SP@(ARGGL,"PUT",J-2))#2 X @W4SP@(ARGGL,"PUT",J-2) Q
 .S $P(@GLOB@(CD,1),"\",J-2)=NM
 ;
 I $$ONEGLPAR^W3PRM!$$SUPER^W3PRM D
 .I GLOB0="MLSUGP" D
 ..S @$$^W4GL("PARSUG")@(CD)=NM1
 ..S $P(@$$^W4GL("PARSUG")@(CD,1),"\")=$P($G(@GLOB@(CD,1)),"\")
 .I GLOB0="MLDEP" S @$$^W4GL("DEP")@(CD)=NM1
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
 I $$SCR="SHULHAN" S A=$O(@GLOB@(999),-1)+1 I A=999,$D(@GLOB@(999)) Q ""
 I A'>$G(@$$^W4MAIN("TMPLAST")) D
 .S A=@$$^W4MAIN("TMPLAST")+1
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
 Q $G(@$$^W4MAIN("TMPARG")@(RKV))
 ;
COND(N) ;
 N W4SP N %COND,SCR,LSCR S %COND=1
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 I LSCR,$L($G(@W4SP@(SCR,"COND"))) X ^("COND")
 I $$SCR="SHULHAN" D
 .I $G(%ARG("SUGS")),$$SUGL^W4L(N)'=%ARG("SUGS") S %COND=0 Q
 .I $G(%ARG("SUGS"))="NONE",$$SUGL^W4L(N) S %COND=0 Q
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
 I SCR="W4POSMSK"!(SCR="W4MNSIS"),J=0 Q 1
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
 .I $L(ARGGL),$D(@W4SP@(ARGGL,"INI",J)) S VAL=@(@W4SP@(ARGGL,"INI",J)) Q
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
 I $$SCR="W4ORDPLC" Q $ZD($$GETP^%W1PRM("DT"),"DD.MM.YY")_" -l zepgley zpnfd"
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
 I $$OU(J)!$$PRINT D  G EINP
 .S INP=$$H2U^%L1FRM($$VAL(CD,J))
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
 .N CD1 S CD1=CD I CD?5N S CD1=$ZD(CD,"DD.MM.YY")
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
 I $$GL(J)=""!$$GL(J),'$$BOOL(J) D INPTXT(CD,J,$G(GLOB0))  G EINP
 ;
 I $$GL(J)'="",'$$GL(J) D SELFROM(CD,J) G EINP
EINP ;
 Q INP
 ;
 ;
GLSEL ;
 N A S A=$G(^(NN))
 I $G(GL1)="NAME" S A=$G(^(NN,1))
 I $G(GL)="SHULH" S A=" "
 I NN=$$VAL(CD,J) S SEL=1
 S INP=INP_"<option value="""_NN_""""
 S INP=INP_$S(NN=$$VAL(CD,J):" selected=""selected""",1:"")_" >"
 S INP=INP_NN_" "_$S(GL1["dev":" : "_A,1:$$H2U^%L1FRM(A))_"</option>"
 Q
 ;
 ;
INPTXT(CD,J,GLOB0) ;
 N ID
 S ID="name"_CD_$S(J:"dop"_J,1:"")
 S INP="<input id="""_ID_""" type=""text"""
 S INP=INP_" size="""_($$LEN(J)-2)_""" maxlength="""_$$LEN(J)_""""
 ;
 N PRENG S PRENG=0
 ;
 I $$TYP(J)="N"!('J&$$ENGNAME^W4TABL($G(GLOB0))) D
 .S INP=INP_" dir=""LTR"" ",PRENG=1
 .I $$TYP(J)="N" S INP=INP_" onFocus=""this.select()"" "
 ;
 I J,$$TYP(J)="E" D
 .I $$LEN(J)<10 S INP=INP_" onFocus=""this.select()"" "
 .S INP=INP_" OnKeyUp=""EnglishOnly(event,'"_ID_"')"" "
 ;
 S INP=INP_" style="""
 ;
 N PRM S PRM=$$GL(J) I PRM D  ; -- COLOR
 .N BGN,FGN S BGN=$P(PRM,";"),FGN=$P(PRM,";",2)
 .I BGN S INP=INP_"background-color:"_$$VAL(CD,BGN)_";"
 .I FGN S INP=INP_"color:"_$$VAL(CD,FGN)_";"
 .I PRENG,'BGN,'FGN S INP=INP_"text-align:right"
 .I BGN!FGN S INP=INP_"text-align:center"
 ;
 S INP=INP_";font-size:"_$$^W3FSZ(11)
 S INP=INP_""""
 N VAL S VAL=$$VAL(CD,J)
 D
 .N GLOB D GLOB
 .I $$ENGNAME^W4TABL($G(GLOB0)),'J Q
 .I $$TYP^W4TABL($G(GLOB0),J)="E" Q
 .S VAL=$$H2U^%L1FRM(VAL)
 .I $$GL(J) S VAL="Preview"
 ;
 S INP=INP_" value="""_VAL_""" "
 S INP=INP_$$ONCHANGE(CD)_" />&nbsp;"
 Q
 ;
 ;
SELFROM(CD,J) ;
 ; INPUT: CD,J
 ; OUTPUT - INP
 ;-------------------------------------------------
 N PRMAIN S PRMAIN=0
 N GL1 S GL1=$$GL1(J)
 ;
 I '$$SMALLG(GL1) W $$GLINPUT(CD,J,GL1) Q
 ;
 S INP=$G(INP)_" <select dir="""_$S(GL1["dev":"LTR",1:$$^%W1DIR)_""" id=""name"_CD_$$DOP(J)_J_""" "_$$ONCHANGE(CD)_" >"
 ;
 I GL1="S1" D  Q
 .S INP=INP_"<option value=""0"" "_$$CHKS1(GLOB0,CD,0)_" >"_$$^%W1DICT("BACK2WAITERS")_"</option>"
 .S INP=INP_"<option value=""1"" "_$$CHKS1(GLOB0,CD,1)_" >"_$$^%W1DICT("BACK2TABLES")_"</option>"
 .S INP=INP_"<option value=""2"" "_$$CHKS1(GLOB0,CD,2)_" >"_$$^%W1DICT("BACK2ITEMS")_"</option>"
 .S INP=INP_"</select>"
 ;
 D
 .I GL1="NAME" D
 ..S INP=INP_"<option value="""">"_$$^%W1DICT("CHOICEWORKER")_"</option>"
 .;
 .I GL1="SHULH" D
 ..S INP=INP_"<option value="""">"_$$^%W1DICT("CHOICETABLE")_"</option>"
 .
 .S INP=INP_"<option value="""">"_$$^%W1DICT("CHOICEDATA")_"</option>"
 ;
 I 'PRMAIN D
 .N NN S NN=""
 .F  S NN=$O(@$$^W4GL(GL1)@(NN)) Q:NN=""  Q:NN>999&(GL1="SHULH")  D GLSEL
 ;
 I PRMAIN=1 D
 .N NN S NN="" F  S NN=$O(@("^[$$^W3MAIN]"_GL1)@(NN)) Q:NN=""  D GLSEL
 ;
 S INP=INP_"</select>"
 ;
 I GL1="P1SETM" D
 .S INP=INP_"&nbsp;&nbsp;"
 .S INP=INP_"<input type=""button"" value="""_$$^%W1DICT("SHOW")_""" "
 . S INP=INP_" style=""color:green"" "
 . S INP=INP_" onClick=""ShowSaleSet('"_CD_"',"_J_")"" "
 .S INP=INP_">"
 Q
 ;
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
SHULHAN1(CD,NM) ;
 I $G(CD)=""!($G(NM)="") Q
 S $P(@$$^W4GL("LKH")@(CD,2),"*",5)=NM
 I @$$^W4GL("SUGS")@(NM)="xa"!(@$$^W4GL("SUGS")@(NM)="BAR") D
 .S @$$^W4GL("BAR")@(CD)=""
 Q
SHULHAN2(CD,NM) ;
 S $P(@$$^W4GL("LKH")@(CD,2),"*",7)=NM
 Q
 ;
LEVTB1(CD,NM) ;
 S $P(@$$^W4GL("NAME")@(CD),"\",1)=NM
 Q
LEVTB2(CD,NM) ;
 S $P(@$$^W4GL("NAME")@(CD),"\",2)=NM
 Q
LEVTB3(CD,NM) ;
 S @$$^W4GL("NAME")@(CD,11)=NM
 Q
 ;
GETMDP ;
 N GLOB D GLOB K @GLOB
 N N S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .S @GLOB@(N)=$P($G(@$$^W4PRM@("MDP",N)),"\",4)
 .S $P(@GLOB@(N,1),"\")=$P($G(@$$^W4PRM@("MDP",N)),"\",3)
 .S $P(@GLOB@(N,1),"\",2)=$P($G(@$$^W4PRM@("MDP",N)),"\",5)
 .S $P(@GLOB@(N,1),"\",3)=$P($G(@$$^W4PRM@("MDP",N)),"\",6)
 .S $P(@GLOB@(N,1),"\",4)=$P($G(@$$^W4PRM@("MDP",N)),"\",7)
 Q
 ;
GETACNT ;
 N GL S GL=$$^W4MAIN("TMP") K @GL
 N N S N="" F  S N=$O(@$$^W4GL("W4ACNT")@(N)) Q:N=""  D
 .S @GL@(N)=$P($G(@$$^W4GL("W4ACNT")@(N)),"\",1)
 .S $P(@GL@(N,1),"\")=$P($G(@$$^W4GL("W4ACNT")@(N)),"\",2)
 .S $P(@GL@(N,1),"\",2)=$P($G(@$$^W4GL("W4ACNT")@(N)),"\",3)
 .S $P(@GL@(N,1),"\",3)=$P($G(@$$^W4GL("W4ACNT")@(N)),"\",4)
 Q
 ;
PUTACNT(PRM) ;
 N (JB,%ARG,PRM,%REM)
 S SH=$P(PRM,";")
 S BANK=$P(PRM,";",2)
 S BANK1=$$CNWEB^%L1FRM($P(PRM,";",3))
 S BANK1=$$INVH^%L1FRM(BANK1)
 S SNIF=$P(PRM,";",4)
 S HESH=$P(PRM,";",5)
 S @$$^W4MAIN("TMP")@(SH)=BANK
 S @$$^W4MAIN("TMP")@(SH,1)=BANK1_"\"_SNIF_"\"_HESH
 Q
 ;
SAVEACNT ;
 ;;K @$$^W4GL("W4ACNT")
 N N S N="" F  S N=$O(@$$^W4MAIN("TMP")@(N)) Q:N=""  D
 .S @$$^W4GL("W4ACNT")@(N)=$G(@$$^W4MAIN("TMP")@(N))_"\"_$G(@$$^W4MAIN("TMP")@(N,1))
 K @$$^W4MAIN("TMP")
 Q
 ;
MDP ;
 N GLOB D GLOB
 K @$$^W4PRM@("MDP")
 N N S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S $P(@$$^W4PRM@("MDP",N),"\",1)=6
 .S $P(@$$^W4PRM@("MDP",N),"\",2)="CBM-231"
 .S $P(@$$^W4PRM@("MDP",N),"\",4)=$G(@GLOB@(N))
 .S $P(@$$^W4PRM@("MDP",N),"\",3)=$P($G(@GLOB@(N,1)),"\")
 .S $P(@$$^W4PRM@("MDP",N),"\",5)=$P($G(@GLOB@(N,1)),"\",2)
 .S $P(@$$^W4PRM@("MDP",N),"\",6)=$P($G(@GLOB@(N,1)),"\",3)
 .S $P(@$$^W4PRM@("MDP",N),"\",7)=$P($G(@GLOB@(N,1)),"\",4)
 S @$$^W4PRM@("MDP")=$$GETP^%W1PRM("MDPFIRE")
 D KILL^%W1PRM("MDPFIRE")
 K @GLOB
 Q
 ;
GETMDPH ;
 N GLOB D GLOB K @GLOB
 N N,I S N="",I=0
 F  S N=$O(@$$^W4GL("PLUK")@(N)) Q:N=""  D
 .S I=I+1,@GLOB@(I)=$G(@$$^W4GL("PLUK")@(N))
 .S $P(@GLOB@(I,1),"\")=N
 .S $P(@GLOB@(I,1),"\",2)=$G(@$$^W4GL("PLUK")@(N,"LP"))
 .S $P(@GLOB@(I,1),"\",3)=$G(@$$^W4GL("PLUK")@(N,"MSK"))
 .S $P(@GLOB@(I,1),"\",4)=$G(@$$^W4GL("PLUK")@(N,"MSKPORT"))
 .S $P(@GLOB@(I,1),"\",5)=$G(@$$^W4GL("PLUK")@(N,"SCANER"))
 .S $P(@GLOB@(I,1),"\",6)=$G(@$$^W4GL("PLUK")@(N,"KUPA"))
 .S $P(@GLOB@(I,1),"\",7)=$G(@$$^W4GL("PLUK")@(N,"HSB"))
 .S $P(@GLOB@(I,1),"\",8)=$G(@$$^W4GL("PLUK")@(N,"BIT"))
 .S $P(@GLOB@(I,1),"\",9)=$G(@$$^W4GL("PLUK")@(N,"HNH"))
 .S $P(@GLOB@(I,1),"\",10)=$G(@$$^W4GL("PLUK")@(N,"MZM"))
 .S $P(@GLOB@(I,1),"\",11)='$G(@$$^W4GL("PLUK")@(N,"NOCHK"))
 .S $P(@GLOB@(I,1),"\",12)='$G(@$$^W4PRM@("NOPRINT",N))
 .S $P(@GLOB@(I,1),"\",13)=$G(@$$^W4GL("PLUK")@(N,"DISP"))
 Q
 ;
MDPH ;
 N GLOB D GLOB
 N N,A,KUP,PORT
 N P S P=$G(@$$^W4GL("PLUK"))
 M @$$^W4GL("PLUK0")=@$$^W4GL("PLUK")
 K @$$^W4GL("PLUK")
 ;
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S KUP=$G(^(N))
 .S A=$G(^(N,1))
 .S PORT=$P(A,"\",1) Q:'PORT
 .S @$$^W4GL("PLUK")@(PORT)=KUP
 .S @$$^W4GL("PLUK")@(PORT,"LP")=$P(A,"\",2)
 .S @$$^W4GL("PLUK")@(PORT,"LP","SUG")=6
 .S @$$^W4GL("PLUK")@(PORT,"MSK")=$P(A,"\",3)
 .S @$$^W4GL("PLUK")@(PORT,"MSKPORT")=$P(A,"\",4)
 .S @$$^W4GL("PLUK")@(PORT,"SCANER")=$P(A,"\",5)
 .S @$$^W4GL("PLUK")@(PORT,"KUPA")=$P(A,"\",6)
 .S @$$^W4GL("PLUK")@(PORT,"HSB")=$P(A,"\",7)
 .S @$$^W4GL("PLUK")@(PORT,"BIT")=$P(A,"\",8)
 .S @$$^W4GL("PLUK")@(PORT,"HNH")=$P(A,"\",9)
 .S @$$^W4GL("PLUK")@(PORT,"MZM")=$P(A,"\",10)
 .S @$$^W4GL("PLUK")@(PORT,"NOCHK")='$P(A,"\",11)
 .S @$$^W4PRM@("NOPRINT",PORT)='$P(A,"\",12)
 .S @$$^W4GL("PLUK")@(PORT,"DISP")=$P(A,"\",13)
 ;
 S @$$^W4GL("PLUK")=P
 K @GLOB
 Q
 ;
GETMDPK ;
 N GLOB D GLOB K @GLOB
 N N,I S N="",I=0
 F  S N=$O(@$$^W4GL("PLUK")@(N)) Q:N=""  D
 .S I=I+1,@GLOB@(I)=$G(@$$^W4GL("PLUK")@(N))
 .S $P(@GLOB@(I,1),"\")=N
 .S $P(@GLOB@(I,1),"\",2)=$G(@$$^W4GL("PLUK")@(N,"LP"))
 .S $P(@GLOB@(I,1),"\",3)=$G(@$$^W4GL("PLUK")@(N,"MSK"))
 .S $P(@GLOB@(I,1),"\",4)=$G(@$$^W4GL("PLUK")@(N,"MSKPORT"))
 Q
 ;
MDPK ;
 N GLOB D GLOB
 N N,A,KUP,PORT
 N P S P=$G(@$$^W4GL("PLUK"))
 M @$$^W4GL("PLUK0")=@$$^W4GL("PLUK")
 ;;K @$$^W4GL("PLUK")
 ;
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S KUP=$G(^(N))
 .S A=$G(^(N,1))
 .S PORT=$P(A,"\",1) Q:'PORT
 .S @$$^W4GL("PLUK")@(PORT)=KUP
 .S @$$^W4GL("PLUK")@(PORT,"LP")=$P(A,"\",2)
 .S @$$^W4GL("PLUK")@(PORT,"LP","SUG")=6
 .S @$$^W4GL("PLUK")@(PORT,"MSK")=$P(A,"\",3)
 .S @$$^W4GL("PLUK")@(PORT,"MSKPORT")=$P(A,"\",4)
 ;
 S @$$^W4GL("PLUK")=P
 K @GLOB
 Q
 ;
GETPOSMSK ;
 N GLOB D GLOB K @GLOB
 N N,I S N="",I=0
 F  S N=$O(@$$^W4GL("PLUK")@(N)) Q:N=""  D
 .S @GLOB@(N)=$G(@$$^W4GL("PLUK")@(N))
 .S $P(@GLOB@(N,1),"\",1)=$P($P($G(@$$^W4PRM@("JUMPTBL",N)),";"),",")
 .S $P(@GLOB@(N,1),"\",2)=$P($P($G(@$$^W4PRM@("JUMPTBL",N)),";"),",",2)
 .S $P(@GLOB@(N,1),"\",3)=$P($P($G(@$$^W4PRM@("JUMPTBL",N)),";",2),",")
 .S $P(@GLOB@(N,1),"\",4)=$P($P($G(@$$^W4PRM@("JUMPTBL",N)),";",2),",",2)
 .S $P(@GLOB@(N,1),"\",5)=$P($P($G(@$$^W4PRM@("JUMPTBL",N)),";",3),",")
 .S $P(@GLOB@(N,1),"\",6)=$P($P($G(@$$^W4PRM@("JUMPTBL",N)),";",3),",",2)
 Q
 ;
PUTPOSMSK ;
 N GLOB D GLOB
 N N,A,KUP,PORT
 K @$$^W4PRM@("JUMPTBL")
 ;
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S A=$G(^(N,1)),ST=""
 .N K F K=1:2:5 S ST=ST_$P(A,"\",K)_","_$P(A,"\",K+1)_";"
 .S @$$^W4PRM@("JUMPTBL",N)=ST
 Q
 ;
SETGL ;
 N GL,I
 D SETGL^W4MANA
 ;
 S GL=$$^W4GL("W4VWGR")
 K @GL
 S @GL@(1)="bivdl"
 S @GL@(2)="bivdl `l "
 S @GL@(3)="dcrqn hixtza wx bivdl"
 S @GL@(4)="migelyn hixtza wx bivdl"
 ;
 S GL=$$^W4GL("W4EX2K")
 K @GL
 S @GL@(1)="`vi"
 S @GL@(0)="`vi `l "
 ;
 S GL=$$^W4GL("W4DARGA")
 K @GL
 S @GL@(2)="y""ng` zbxc"
 S @GL@(3)="dldpd zbxc"
 S @GL@(4)="ziad lra zbxc"
 ;
 Q
 ;
TOOMUCHLINES(STAM) ;
 N GLOB,TMP
 D GLOB,GLTMP
 N TOO S TOO=0
 I $G(%ARG("SCR"))["W4MDPH" D
 .N N,I S I=0 ;
 .S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 ..I N<50 S I=I+1
 .I $G(@$$^W4PRM@("MAXPOS")),I>^("MAXPOS") S TOO=1
 ;
 Q TOO
 ;
 ;
CHKS1(GLOB,CD,VL) ;
 I GLOB="SUGS" Q $S(+VL=+$P($G(@$$^W4GL("SUGS")@(CD,1)),"\",5):" selected=""selected"" ",1:"")
 Q ""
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
 I $$VL^W4SPIDK("SCR")="SHULHAN" Q 0
 I $$KEYD Q 0
 Q 1
 ;
INIT ;
 I '$G(%ARG("FIRST")) Q
 D KILL^%W1PRM("MDPFIRE")
 I $$SCR="W4MDP" D PUT^%W1PRM("MDPFIRE",$G(@$$^W4PRM@("MDP")))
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
ORDPLC2(CD) ;
 N J,INP S J=6
 S INP="<td>&nbsp;</td>"
  S INP=INP_"<td colspan=""2"">"
  S INP=INP_$$^%W1DICT("SHULHANOT")_" : "
  S INP=INP_"<input type=""text"" "_$$IFVIEW_" id=""TABLES"_CD_""" "_$$ONCHANGE(CD)_" dir=""LTR"" align=""right"" size=""25"" value="""_$$H2U^%L1FRM($$VAL(CD,J+1))_""">"
  S INP=INP_"</td>"
  S INP=INP_"<td colspan=""4"">"
  S INP=INP_$$^%W1DICT("COMMENT")_" : "
  S INP=INP_"<input type=""text"" "_$$IFVIEW_" id=""COMMENT"_CD_""" "_$$ONCHANGE(CD)_" size=""60"" value="""_$$H2U^%L1FRM($$VAL(CD,J+2))_""">"
  S INP=INP_"</td>"
  S INP=INP_"<td colspan=""4"">"
  S INP=INP_$$^%W1DICT("RECEIVER")_" : "
  S INP=INP_"<input type=""text"" "_$$IFVIEW_" id=""RCVR"_CD_""" "_$$ONCHANGE(CD)_" size=""12"" value="""_$$H2U^%L1FRM($$VAL(CD,J+3))_""">"
  S INP=INP_"</td>"
 S INP=INP_""
 Q INP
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
GLINPUT(CD,J,GL) ;
 N VV,ID,TYP,LEN
 ;
 S ID="name"_CD_"dop"_J
 S TYP=$$TYP(J)
 S LEN=$$LEN(J)
 S VL=$$VAL(CD,J)
 D BEGVV(ID,TYP,LEN,VL)
 S VV=VV_" &nbsp;&nbsp; <input type=""button"""
 S VV=VV_" value="""_$$^%W1DICT("SEARCH")_""""
 S VV=VV_" onClick=""Find('"_ID_"','"_GL_"')"" />"
 N VL1 S VL1="" I VL S VL1=$G(@$$^W4GL(GL)@(VL))
 I VL1'?.P S VV=VV_"<br><span style=""color:grey"">"_$$H2U^%L1FRM(VL1)_"</span>"
 Q VV
 ;
 ;
BEGVV(ID,TYP,LEN,VL) ;
 S VV="<input type=""text"" style=""text-align:right"" "
 S VV=VV_" dir="""_$S(TYP="H":"RTL",1:"LTR")_""""
 S VV=VV_" size="""_LEN_""""
 S VV=VV_" maxlength="""_LEN_""""
 S VV=VV_$S(TYP="H":"",1:" onClick=""this.select()""")
 S VV=VV_" id="""_ID_""""
 S VV=VV_" value="""_$$H2U^%L1FRM(VL)_""" />"
 Q
 ;
SMALLG(GLB) ;
 N I,N,KF,A,LN S LN=0
 S N="" F I=1:1:100 S N=$O(@$$^W4GL(GLB)@(N)) Q:N=""  D  Q:LN>1200
 .S A=$G(^(N)),A1=$$H2U^%L1FRM(A)
 .S LN=LN+$L(A1)
 I N="" Q 1
 Q 0
 ;
GL1(J)
 N GL,GL1 S GL=$$GL(J) S:$E(GL)="^" GL=$E(GL,2,25)
 N GL1 S GL1=GL
 I GL="SHULH" S GL1="LKH"
 Q GL1
 
 
 
 
 
 
 
