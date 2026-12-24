W4SPIDK ; [ 17.06.26 10:59 ] [ 23.04.26 13:40 ] [ 02.09.25 19:44 ] 
 N (JB,%ARG,%REM,SRCH)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$D(JB) W " JB number is not defined ! " Q
 N SRCH S SRCH=$$INVH^%L1FRM($G(%ARG("SRCH")))
 D SETGL
 I $G(%ARG("GLOB"))="P1SL",$$SLAU^W4PRM S %ARG("VIEW")=1
 D PUT^%W3DEB("W4SPIDK","%ARG=[%ARG & SRCH=SRCH")
 D PUT^%W1PRM("TMP",$G(%ARG("TMP")))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" "
  D
  .;;I $$^W4TABLET=2 W "style=""height:100%;overflow-x:auto"" "  Q
  .W "style=""height:86%"" "  Q
 W ">",!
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
 .  W "<td>"
 .    W $$^%W1DICT("SHOWACTWORKERSONLY") 
 .    W "<input type=""checkbox"" id=""act"" "_$S($$GETP^%W1PRM("ACTWORKERS"):"checked=""checked"" ",1:"")_" onClick=""ShowActWorkersOnly(this)"" />",!
 .  W "</td>"
 .  W "<td>"
 .   W $$^%W1DICT("SORTINGPERCODE") W "<input type=""radio"" name=""sort"" "_$S(+$G(%ARG("SORT"))=0:"checked=""checked"" ",1:"")_" onClick=""SortName()"" />"
 .   W $$^%W1DICT("SORTINGPERNAME") W "<input type=""radio"" name=""sort"" "_$S(+$G(%ARG("SORT")):"checked=""checked"" ",1:"")_" onClick=""SortName()""/>"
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
 . W "</tr>",!
 .W "</table>",!
 .W "<br>",!
 ;
 I $$SCR="W4MVC11" D
 .N A
 .W "<table dir="""_$$^%W1DIR_""" width=""80%"" >",!
 . W "<tr>"
 .  W "<td>"
 .   W $$^%W1DICT("ITEMCODE4SALE11")
 .   W $$NBSP^%L1FRM(2)
 .   W " <input type=""text"" id=""itemcode"" size=""8"" "
 .   W " onClick=""this.select()"" style=""font-size:"_$$^W3FSZ(11)_""""
 .   W " onChange=""ChangeItCode()"" "
 .   W "  maxlength=""8"" value="""_$G(@$$^W4PRM@("CD11"))_""" />"
 .   W $$NBSP^%L1FRM(3)
 .   D ^W4BUTTON("srch","SEARCH","Find('itemcode','PAR')","font-size:"_$$^W3FSZ(11)_";color:blue")
 .  W "</td>"
 .  W "<td>"
 .   W $$^%W1DICT("ASKBEFORE11")_"&nbsp;&nbsp;"
 .   W "<input type=""checkbox"" id=""ask11"" "
 .    I $$NOASK11^W4PRM=0 W " checked=""checked"" "
 .   W " />"
 .  W "</td>"
 . W "</tr>",!
 .W "</table>",!
 .W "<br>",!
 ;
 I $$PRINT,'$$VIEW D
 .W "<table style=""font-size:"_$$^W3FSZ(16)_""" width=""99%""><tr>"
 . W "<td width=""25%"">"
 .  D HEADFUNC
 . W "</td>"
 . W "<td width=""50%"">"
 . D NAME^%W1HD($$TBLNAME) 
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
 I $$SCR="W4LEVTB"!($$SCR="W4TBSLR") D
 .W $$^%W1DICT("SHOWACTWORKERSONLY")
 .W "&nbsp;&nbsp;<input id=""fire"" type=""checkbox"" "
 .W " onClick=""ShowActWorkersOnly(this)"" "
 .I $$GETP^%W1PRM("ACTWORKERS") W "checked=""checked"" "
 .W ">"
 .W "<br>",!
 ;
 I $$SCR="W4DEV" D
 .W $$^%W1DICT("MYADDR")_" : "_%REM,!
 ;
 I $L($G(%ARG("SEARCH"))) D
 .I $G(%ARG("GLOB"))="PARSUG" D  Q
 ..W "<table width=""40%"" border=""0"">"
 .. W "<tr>",!
 ..  W "<td>"
 ..   D SORTSUG("")
 ..  W "</td>"
 ..  W "<td>&nbsp;</td>"
 ..I $$^W4TABLET'=2 D
 ...  W "<td><br>"
 ...   D SEARCH^%W1FREPA($G(SRCH))
 ...  W "</td>"
 .. W "</tr>",!
 ..W "</table>",!
 .
 .D SEARCH^%W1FREPA($G(SRCH))
 ;
 W "<br>",!
 ;
 S WDTBL=87
 I $$1024^W4WDSCR S WDTBL=98
 W $$^W4DVTBFX(WDTBL_"%"),!
 W "<table align=""center"" id=""Tbl"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width="""_WD_"%"" "
  ;;W "style=""font-size:"_$$^W3FSZ(10)_";height:80%" ; ***
  W """ "
 W ">",!
 W "<thead class=""hdfix"">",!; ***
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
 W "</thead>",!
 W "<tbody>",!
 N N,I
 D GLOB Q:$G(GLOB)=""
 ;
 I GLOB0="PARSUG" D CRSUG
 ;
 D GET ; -- CREATE GLOB IF NEED
 ;
 D GLTMP
 ;
 N GLOBT S GLOBT=GLOB
 ;
 N N
 I $G(GLOB0)="PARSUG"!($$SCR="W4PSWDRG") S GLOBT=$$CRGLOBT(GLOB)
 ;
 S N0="",I=0
 I $G(%ARG("GLOB"))="P1SL" S N0=.9
 F  S N0=$O(@GLOBT@(N0)) Q:N0=""  Q:N0>999&($$SCR="SHULHAN")  D
 .S N=N0
 .I $G(GLOB0)="PARSUG",$G(%ARG("SORT"))>1 S N=$G(@GLOBT@(N0))
 .I $$SCR="W4PSWDRG",$G(%ARG("SORT"))=1 S N=$G(@GLOBT@(N0))
 .
 .I $$SCR="SHULHAN",N<1 Q 
 .I '$$COND(N) Q
 .
 .W "<tr id=""tr"_N_""" "
 .I $$SCR="W4LEVTB"!($$SCR="W4TBSLR"),'$$GET1^W4LEVPR(N,"PAIL") W "style=""background-color:pink"" "
 .W ">" S I=I+1
 .I $$NODEL,'$$PRINT W "<td style=""background-color:#eaeaea"">"_I_"</td>",!
 .I '$$NODEL,'$$PRINT D
 ..N PR S PR=0 I GLOB0="PARSUG",$$HASITEMS(N) S PR=1
 ..
 ..D PLUSMIN(N,PR)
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
 .I $$ENGNAME^W4TABL($$ARG)!($$TYP^W4TABL($$ARG)'="H") W " dir=""LTR"" "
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
 ;
 ;;K @$$^W4MAIN("VRMT")
 W "</tbody>",!
 W "</table>",!
 W "</div>",!
 W "</div>",!
 ;
 I $$KBVRT^W4PRM D
 .D SETTOPSP
 .D ^W4KBABCL
 Q
 ;
 ;
PLUSMIN(N,PR) ;
 D ^W4PLMIN(N,$G(PR))
 Q
 ;
SETTOPSP ;
 N TOP S TOP=$S($$1024^W4WDSCR:500,1:585)
 D PUT^%W1PRM("ABCTOPDN",TOP)
 D SETTOP^W4KBABC(TOP)
 S TOP=$S($$1024^W4WDSCR:650,1:700)
 D PUT^%W1PRM("ABCTOPDNVIS",TOP)
 Q
 ;
 ;
SAVE(PRM) ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;S ^AA("W4SPIDK-SAVE","PRM")=PRM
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
 D
 .I $$^%W1DIR'="RTL" S NM1=NM Q
 .I $$^%W1LNG="E" S NM1=NM Q
 .I $$ENGNAME^W4TABL($$ARG) S NM1=NM Q
 .I $$TYP^W4TABL($$ARG)="E" S NM1=NM Q
 .S NM1=$$INVH^%L1FRM(NM)
 ;
 D W4SP
 S SCR=$$SCR,LSCR=$L(SCR)
 ;;S ^AA("W4SPIDK-SAVE","SCR")=SCR
 ;;S ^AA("W4SPIDK-SAVE","LSCR")=LSCR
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
 .D
 ..;;S ^AA("W4SPIDK-SAVE","CMD",J)=$G(@$$^W4GL("W4SP")@(SCR,"PUT",J-2))
 ..;;S ^AA("W4SPIDK-SAVE","LSCR",J)=LSCR
 . 
 .I LSCR,$D(@W4SP@(SCR,"PUT",J-2))#2 X @W4SP@(SCR,"PUT",J-2) Q
 .I LSCR,$D(@W4SP@(SCR,"GET",J-2,"OU")) Q
 .I LSCR,'($D(@W4SP@(SCR,"PUT",J-2))#2),$$PUTMUST Q
 .N ARGGL S ARGGL=$G(@$$^W4MAIN("TMPARG")@("GLOB"))
 .I $L(ARGGL),$D(@W4SP@(ARGGL,"PUT",J-2))#2 X @W4SP@(ARGGL,"PUT",J-2) Q
 .N J1 S J1=J-2
 .I GLOB["P1IR",J=6 S J1=J
 .S $P(@GLOB@(CD,1),"\",J1)=NM
 ;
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
 D ONEGLPAR
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMT")
 K @$$^W4MAIN("TMPDEL")
 K @$$^W4MAIN("TMPLAST")
 K @$$^W4MAIN("TMPARG")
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
 ;
 I $L($$SCR) S GLOB0=$$SCR
 ;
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
 I '(J-1),$L($G(GLOB0)) Q $$COLDOP^W4TABL($$ARG)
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
 ;
 I $$SCR="SHULHAN" D
 .I $G(%ARG("SUGS")),$$SUGL^W4L(N)'=%ARG("SUGS") S %COND=0 Q
 .I $G(%ARG("SUGS"))="NONE",$$SUGL^W4L(N) S %COND=0 Q
 ;
 I $$SCR="W4LEVTB"!($$SCR="W4TBSLR")!($$SCR="W4PSWDRG") D
 .I '$$GET1^W4LEVPR(N,"PAIL"),$$GETP^%W1PRM("ACTWORKERS") S %COND=0
 .I $$GET^W4PSWDRG(N,"LEVEL"),$G(%ARG("MNL")) S %COND=0 Q
 ;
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
 I SCR="W4POSMSK"!(SCR="W4MNSIS")!(SCR="W4KFM"),J=0 Q 1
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
 I GLOB0["P1IR",J=4 S J=6 ; -- MAHIR MINIMUM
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
 I $D(NEWLINE) S GLOB0=$P(PRM,";",4)
 ;
 S INP="&nbsp;"
 ;
 I 'J,$$TYP?1"^"1A.E D  G EINP
 .S INP="<select id=""name"_CD_""" dir="""_$$^%W1DIR_""" "
 .S INP=INP_$$ONCHANGE(CD)_">"
 .S INP=INP_"<option value=""0"">&nbsp;</option>"
 .N GL S GL=$$TYP 
 .N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..S INP=INP_"<option value="""_N_""" "
 ..I $$VAL(CD)=N S INP=INP_" selected=""selected"" "
 ..S INP=INP_">"_$$H2U^%L1FRM(A)_"</option>"
 .S INP=INP_"</select>"
 ;
 I $$BOOL(J) D  G EINP
 .;;S ^AA("W4SPIDK-INPUT","J",J)=GLOB0_";"_$D(NEWLINE)
 .S INP="<input id=""name"_CD_$$DOP(J)_J_""" "
 .S INP=INP_" type=""checkbox"" "
 .I $$OU(J)!$$PRINT S INP=INP_" disabled=""disabled"""
 .N CHECKED S CHECKED=$$CHECKED(CD,J,$G(GLOB0))
 .S INP=INP_$S(CHECKED:" checked=""checked""",1:"")_" "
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
 N ID,LEN,TXTAREA S LEN=$$LEN(J),TXTAREA=0
 I LEN["*" S TXTAREA=1
 S ID="name"_CD_$S(J:"dop"_J,1:"")
 ;
 I 'TXTAREA D
 .S INP="<input id="""_ID_""" type=""text"" "
 .S INP=INP_" size="""_LEN_""" " ;;maxlength="""_LEN_""" "
 ;
 I TXTAREA D
 .S INP="<textarea id="""_ID_""" "
 .S INP=INP_" cols="""_+LEN_""" rows="""_$P(LEN,"*",2)_""" "
 ;
 N PRENG S PRENG=0
 ;
 I $$TYP(J)="N"!('J&$$ENGNAME^W4TABL($$ARG)) D
 .S INP=INP_" dir=""LTR"" ",PRENG=1
 .I $$TYP(J)="N" S INP=INP_" onFocus=""this.select()"" "
 ;
 I J,$$TYP(J)="E" D
 .I $$LEN(J)<10 S INP=INP_" onFocus=""this.select()"" "
 .S INP=INP_" OnKeyUp=""EnglishOnly(event,'"_ID_"')"" "
 .I GLOB0="W4MAPPRM",J=2 S INP=INP_" readonly=""readonly"" "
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
 N VAL S VAL=$$VAL(CD,J)
 I $L($G(SRCH)),VAL[SRCH S INP=INP_";background-color:yellow"
 S INP=INP_";font-size:"_$$^W3FSZ(11)
 S INP=INP_""""
 ;
 D
 .N GLOB D GLOB
 .I $$ENGNAME^W4TABL($$ARG),'J Q
 .I $$TYP^W4TABL($$ARG,J)="E" Q
 .S VAL=$$H2U^%L1FRM(VAL)
 .I $$GL(J) S VAL="Preview"
 ;
 I 'TXTAREA S INP=INP_" value="""_VAL_""" "
 ;
 I GLOB0="W4MAPPRM",J=1 D  Q
 .S INP=INP_" onChange=""OnChange('"_CD_"');OnChangeMapCity('"_CD_"')"" />&nbsp;"
 ;
 S INP=INP_$$ONCHANGE(CD)_" >&nbsp;"
 ;
 I TXTAREA S INP=INP_VAL_"</textarea>"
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
 .I GL1="W4DIAP" Q
 .
 .I GL1="W4DARGA",$G(%ARG("MNL")) S GL1="W4DARG1"
 .
 .S INP=INP_"<option value="""">"_$$^%W1DICT("CHOICEDATA")_"</option>"
 ;
 ;;S ^AA("GL1")=GL1
 ;;S ^AA("GL")=$$GL(J)
 ;;S ^AA("PRMAIN")=PRMAIN
 ;
 I 'PRMAIN D
 .N NN S NN=""
 .F  S NN=$O(@$$REF(GL1)@(NN)) Q:NN=""  Q:NN>999&($$GL(J)="^SHULH")  D GLSEL
 ;
 I PRMAIN=1 D
 .N NN S NN="" F  S NN=$O(@("^[$$^W3MAIN]"_GL1)@(NN)) Q:NN=""  Q:NN>999&($$GL(J)="^SHULH")  D GLSEL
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
 .S $P(@GLOB@(N,1),"\",5)=$P($G(@$$^W4PRM@("MDP",N)),"\",8)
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
 ;;S ^AA("W4SPIDK-PUTACNT","PRM")=$G(PRM)
 S SH=$P(PRM,";")
 S BANK=$P(PRM,";",2)
 D
 .N NMBANK S NMBANK=$P(PRM,";",3)
 .I $E(NMBANK,1,2)="%u" S BANK1=$$UTF2H^%L1CNV(NMBANK) Q
 .S BANK1=$$CNWEB^%L1FRM(NMBANK)
 .S BANK1=$$INVH^%L1FRM(BANK1)
 ;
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
SAVELEVTB(PRM) ;
 N KV,SUGMS,TIP,PAIL,WHOSURE
 S CD=$P(PRM,";") Q:CD'?5N
 S KV=$P(PRM,";",3)
 S SUGMS=$P(PRM,";",4)
 S TIP=$P(PRM,";",5)
 S PAIL=$P(PRM,";",6)
 S WHOSURE=$P(PRM,";",7)
 ;
 D LEVTB1^W4SPIDK(CD,KV)
 D LEVTB2^W4SPIDK(CD,SUGMS)
 D PUT1^W4LEVPR(CD,"MTIP",TIP)
 D PUT1^W4LEVPR(CD,"PAIL",PAIL)
 D PUT1^W4LEVPR(CD,"MAKESURE",WHOSURE)
 Q
 ;
MDP ;
 N GLOB,PORTLP,TEUR D GLOB
 K @$$^W4PRM@("MDP")
 N N S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S PORTLP=$P($G(@GLOB@(N,1)),"\") Q:PORTLP=""
 .S MDPS=$$MDPS^W4MDP(PORTLP)
 .S MDPS1=$$MDPS1^W4MDP(MDPS)
 .S $P(@$$^W4PRM@("MDP",N),"\",1)=MDPS
 .S $P(@$$^W4PRM@("MDP",N),"\",2)=MDPS1
 .S $P(@$$^W4PRM@("MDP",N),"\",4)=$G(@GLOB@(N))
 .S $P(@$$^W4PRM@("MDP",N),"\",3)=PORTLP
 .S $P(@$$^W4PRM@("MDP",N),"\",5)=$P($G(@GLOB@(N,1)),"\",2)
 .S $P(@$$^W4PRM@("MDP",N),"\",6)=$P($G(@GLOB@(N,1)),"\",3)
 .S $P(@$$^W4PRM@("MDP",N),"\",7)=$P($G(@GLOB@(N,1)),"\",4)
 .S $P(@$$^W4PRM@("MDP",N),"\",8)=$P($G(@GLOB@(N,1)),"\",5)
 ;
 S @$$^W4PRM@("MDP")=$$GETP^%W1PRM("MDPFIRE")
 D KILL^%W1PRM("MDPFIRE")
 K @GLOB
 Q
 ;
GETMDPH ;
 N GLOB D GLOB K @GLOB
 N N,I S N="",I=0
 F  S N=$O(@$$^W4GL("PLUK")@(N)) Q:N=""  D
 .I $G(^(N))="",$G(@$$^W4GL("PLUK")@(N,"LP"))="" Q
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
 .I $$SUPER^W3PRM S $P(@GLOB@(I,1),"\",13)=$G(@$$^W4GL("PLUK")@(N,"DISP"))
 .I '$$SUPER^W3PRM S $P(@GLOB@(I,1),"\",13)=$G(@$$^W4GL("W4POSTEL")@(N))
 ;;M ^AA("PLUK","GLOB")=@GLOB
 ;;S ^AA("PLUK","GLOB")=GLOB
 Q
 ;
MDPH ;
 N GLOB D GLOB
 N N,A,KUP,PORT,PRINT
 N P S P=$G(@$$^W4GL("PLUK"))
 M @$$^W4GL("PLUK0")=@$$^W4GL("PLUK")
 K @$$^W4GL("PLUK")
 ;
 M @$$^W4GL("W4POSTEL0")=@$$^W4GL("W4POSTEL")
 K @$$^W4GL("W4POSTEL")
 ;
 ;;M ^AA("MDPHPUT","GLOB")=@GLOB
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S KUP=$G(^(N))
 .S A=$G(^(N,1))
 .;;S ^AA("MDPHPUT",N,"A")=A
 .S PORT=$P(A,"\",1) Q:'PORT
 .S @$$^W4GL("PLUK")@(PORT)=KUP
 .S PRINT=$P(A,"\",2)
 .S @$$^W4GL("PLUK")@(PORT,"LP")=PRINT
 .S @$$^W4GL("PLUK")@(PORT,"LP","SUG")=$$MDPS^W4MDP(PRINT)
 .S @$$^W4GL("PLUK")@(PORT,"MSK")=$P(A,"\",3)
 .S @$$^W4GL("PLUK")@(PORT,"MSKPORT")=$P(A,"\",4)
 .S @$$^W4GL("PLUK")@(PORT,"SCANER")=$P(A,"\",5)
 .S @$$^W4GL("PLUK")@(PORT,"KUPA")=$P(A,"\",6)
 .S @$$^W4GL("PLUK")@(PORT,"HSB")=$P(A,"\",7)
 .S @$$^W4GL("PLUK")@(PORT,"BIT")=$P(A,"\",8)
 .S @$$^W4GL("PLUK")@(PORT,"HNH")=$P(A,"\",9)
 .S @$$^W4GL("PLUK")@(PORT,"MZM")=$P(A,"\",10)
 .S @$$^W4GL("PLUK")@(PORT,"NOCHK")='$P(A,"\",11)
 .;
 .S @$$^W4PRM@("NOPRINT",PORT)='$P(A,"\",12)
 .S @$$^W4GL("PLUK")@(PORT,"DISP")=""
 .I $$SUPER^W3PRM S @$$^W4GL("PLUK")@(PORT,"DISP")=$P(A,"\",13)
 .I '$$SUPER^W3PRM,$P(A,"\",13) S @$$^W4GL("W4POSTEL")@(PORT)=$P(A,"\",13)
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
 ;
MDPK ;
 N GLOB D GLOB
 N N,A,KUP,PORT,PRINT
 N P S P=$G(@$$^W4GL("PLUK"))
 M @$$^W4GL("PLUK0")=@$$^W4GL("PLUK")
 ;
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S KUP=$G(^(N))
 .S A=$G(^(N,1))
 .S PORT=$P(A,"\",1) Q:'PORT
 .S @$$^W4GL("PLUK")@(PORT)=KUP
 .S PRINT=$P(A,"\",2)
 .S @$$^W4GL("PLUK")@(PORT,"LP")=PRINT
 .S @$$^W4GL("PLUK")@(PORT,"LP","SUG")=$$MDPS^W4MDP(PRINT)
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
 ;;M ^AA("POSMSK")=@GLOB
 ;
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S A=$G(^(N,1)),ST=""
 .N K F K=1:2:5 S ST=ST_$P(A,"\",K)_","_$P(A,"\",K+1)_";"
 .S @$$^W4PRM@("JUMPTBL",N)=ST
 Q
 ;
GETPLCPRM ;
 N GLOB D GLOB K @GLOB
 N MSDR S MSDR=$$GETP^%W1PRM("MSDR") Q:'MSDR
 N A,N,I S N="",I=0
 F  S N=$O(^|$$^W3MAIN|W3MSDR(MSDR,N)) Q:N=""  D
 .S @GLOB@(N)=$$MSD^W3R(N)
 .S @GLOB@(N,1)=$G(^|$$^W3MAIN|W3PLCPRM(MSDR,N))
 Q
 ;
PUTPLCPRM ;
 N GLOB D GLOB
 N MSDR S MSDR=$$GETP^%W1PRM("MSDR") Q:'MSDR
 K ^|$$^W3MAIN|W3PLCPRM(MSDR)
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S A=$G(@GLOB@(N,1))
 .S ^|$$^W3MAIN|W3PLCPRM(MSDR,N)=A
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
 S @GL@(3)="dcrqn hixtza wx"
 S @GL@(4)="migelyn hixtza wx"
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
 S GL=$$^W4GL("W4DARG1")
 K @GL
 S @GL@(2)="y""ng` zbxc"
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
INITIDK ;
 D ^%W1ARG,^W3CSS,^W4CSS
 I $$GETP^%W1PRM("ACTWORKERS")="" D PUT^%W1PRM("ACTWORKERS",1)
 N TOP S TOP=$$HG^W4WDSCR-200
 D SETTOP^W4KBABC(TOP)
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
 I GL="NAME",VL S VL1=$G(@$$^W4GL(GL)@(VL,1))
 I VL1'?.P S VV=VV_"<br><span id="""_ID_"_1"" style=""color:grey"">"_$$H2U^%L1FRM(VL1)_"</span>"
 Q VV
 ;
 ;
BEGVV(ID,TYP,LEN,VL) ;
 N CD S CD=""
 I $E(ID,1,4)="name" S CD=$P($P(ID,"name",2),"dop")
 S VV="<input type=""text"" style=""text-align:right"" "
 S VV=VV_" dir="""_$S(TYP="H":"RTL",1:"LTR")_""""
 S VV=VV_" size="""_LEN_""""
 ;;S VV=VV_" maxlength="""_LEN_""""
 S VV=VV_" "_$$ONCHANGE(CD)
 S VV=VV_$S(TYP="H":"",1:" onClick=""this.select()""")
 S VV=VV_" id="""_ID_""""
 S VV=VV_" value="""_$$H2U^%L1FRM(VL)_""" />"
 Q
 ;
SMALLG(GLB) ;
 N I,N,KF,A,LN S LN=0
 N REF S REF=$$REF(GLB)
 S N="" F I=1:1:100 S N=$O(@REF@(N)) Q:N=""  D  ;;Q:LN>1200
 .S A=$G(^(N)),A1=$$H2U^%L1FRM(A)
 .S LN=LN+$L(A1)
 I N="" Q 1
 Q 0
 ;
GL1(J)
 N GL,GL1 S GL=$$GL(J) S:$E(GL)="^" GL=$E(GL,2,25)
 I $E(GL,1,2)="[]" S GL="[$$^W3MAIN]"_$P(GL,"]",2,20)
 I $E(GL,1,3)="dev" S GL="[$$^W3MAIN]"_GL
 N GL1 S GL1=GL
 I GL="SHULH" S GL1="LKH"
 Q GL1
 ;
GLOB0(GLOB0) ; 
 I $L($$SCR) Q $$SCR
 Q $G(GLOB0)
 ;
REF(GLB) 
 N REF S REF=$$^W4GL(GLB)
 I GLB["[$$^W3MAIN]" S REF=GLB I $E(REF)'="^" S REF="^"_REF
 Q REF
 ;
SELSORT(VL) ;
 I $G(%ARG("SORT"))=VL Q " selected=""selected"" "
 Q "" 
 ;
SORTSUG(WIN) ;
 S:$G(WIN)="" WIN="self"
 W "<select id=""sort"" onChange=""SortChange("_WIN_")"" >"
   W "<option value=""1"" "_$$SELSORT(1)_" >"_$$^%W1DICT("SORTPERGRCODE")_"</option>",!
   W "<option value=""2"" "_$$SELSORT(2)_" >"_$$^%W1DICT("SORTPERABC")_"</option>",!
   W "<option value=""3"" "_$$SELSORT(3)_" >"_$$^%W1DICT("SORTPERGRSID")_"</option>",!
 W "</select>",! 
 Q
 ;
CRGLOBT(GLOB) ; --> GLOBT
 N N,GLOBT S GLOBT=GLOB
 ;
 ;;S ^AA("W4SPIDK-CRGLOBT","GLOB")=GLOB
 ;;S ^AA("W4SPIDK-CRGLOBT","SORT")=$G(%ARG("SORT"))
 ;
 I $G(%ARG("SORT"))<2,$P(GLOB,"|",3)="PARSUG"!(GLOB="PARSUG") D  Q GLOBT
 .S GLOBT=$$^W4MAIN("VRMT") K @GLOBT
 .N IND,A,I
 .S N="" F I=1:1 S N=$O(@GLOB@(N)) Q:N=""  D
 ..S @GLOBT@(N)=N
 ;
 I $G(%ARG("SORT"))=1,$P(GLOB,"|",3)="NAME" D  Q GLOBT
 .S GLOBT=$$^W4MAIN("VRMT") K @GLOBT
 .N IND,A,I
 .S N="" F I=1:1 S N=$O(@GLOB@(N)) Q:N=""  D
 ..S A=$$INV^%L1FRM($G(^(N,1)))
 ..S IND=$$ENG^%L1FRM(A,10)_I
 ..S @GLOBT@(IND)=N
 ;
 I $G(%ARG("SORT"))=2 D
 .S GLOBT=$$^W4MAIN("VRMT") K @GLOBT
 .N IND,A,I
 .S N="" F I=1:1 S N=$O(@GLOB@(N)) Q:N=""  D
 ..S A=$$INV^%L1FRM($G(^(N)))
 ..S IND=$$ENG^%L1FRM(A,10)_I
 ..S @GLOBT@(IND)=N
 ;
 I $G(%ARG("SORT"))=3 D
 .N N1,OK
 .S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 ..S OK=0
 ..S N1="" F  S N1=$O(@$$^W4GL("P1KVZSID")@(N1)) Q:N1=""  S:$G(^(N1))=N OK=1 Q:OK
 ..I 'OK D
 ...N IND S IND=$O(@$$^W4GL("P1KVZSID")@(99999),-1)+1
 ...S @$$^W4GL("P1KVZSID")@(IND)=N
 .S GLOBT=$$^W4GL("P1KVZSID")
 ;
 Q GLOBT
 ;
 ; 
ONEGLPAR ; 
 N GLOB,GLOB0
 D GLOB
 S GLOB0=$G(@$$^W4MAIN("TMPARG")@("GLOB0")) Q:GLOB0=""
 ;
 I $$ONEGLPAR^W3PRM!$$SUPER^W3PRM D  G EONEGLPAR
 .N CD S CD="" F  S CD=$O(@GLOB@(CD)) Q:CD=""  D
 ..N NM1 S NM1=$P($P($G(@GLOB@(CD)),"\"),"**")
 ..
 ..I GLOB0="MLSUGP" D
 ...S @$$^W4GL("PARSUG")@(CD)=NM1
 ...S $P(@$$^W4GL("PARSUG")@(CD,1),"\")=$P($G(@GLOB@(CD,1)),"\")
 ..
 ..I GLOB0="PARSUG" D
 ...S @$$^W4GL("MLSUGP")@(CD)=NM1
 ...S $P(@$$^W4GL("MLSUGP")@(CD,1),"\")=$P($G(@GLOB@(CD,1)),"\")
 ..
 ..I GLOB0="MLDEP" S @$$^W4GL("DEP")@(CD)=NM1
 ..I GLOB0="DEP" S @$$^W4GL("MLDEP")@(CD)=NM1
 ;
EONEGLPAR Q 
 ;
CHECKED(CD,J,GLOB0)
 I $$VALYES(CD,J) Q 1
 I $D(NEWLINE)&(J=1)&($G(GLOB0)="MLDEP") Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
