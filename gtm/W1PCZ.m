W1PCZ ; [ 06.08.26 09:42 ] [ 05.08.26 20:29 ] [ 19.07.26 16:42 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D GREP
 ;
 S (GLSTART,GLFIN,VARLIST,REPNAME,PREPPROG)=""
 S STAGE=$G(%ARG("STAGE"))
 ;
 S REPN=$G(%ARG("REPN"))
 ;
 I REPN="" D
 .D KILL^%W1PRM("W1PCZREPN")
 .D KILL^%W1PRM("W1PCZSTG")
 .K @$$^%W1GLPRM
 ;
 I REPN'="" D
 .I STAGE="" S STAGE=1
 .D PUT^%W1PRM("W1PCZSTG",STAGE)
 .D DEFGL(REPN) 
 .D PUT^%W1PRM("W1PCZREPN",REPN)
 .
 .I STAGE'=5 D
 ..K @$$^%W1GLPRM("CT")
 ..K @$$^%W1GLPRM("SIK")
 ..K @$$^%W1GLPRM("MIUN")
 ..K @$$^%W1GLPRM("QUERY")
 ..K @$$^%W1GLPRM("FLD0")
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 W "<table>",!
  W "<tr>"
   W "<td>"
     W $$^%W1DICT("REPCODE")_"&nbsp;&nbsp;"
     W "<input id=""repn"" type=""text"" size=""10"" value="""_REPN_""" onKeyUp=""EnglishOnly(event,'repn')"" >"
     W $$NBSP^%L1FRM(3)
     I '$G(%ARG("STAGE")) W "<button id=""sbmrep"" onClick=""SubmitRep()"">"_$$^%W1DICT("SUBMIT")_"</button>",!
     W "<button style=""color:red"" id=""exit"" onClick=""Exit()"">"_$$^%W1DICT("EXIT")_"</button>",!
   W "</td>"
   W "<td width=""10%"">&nbsp;</td>"
   N STYLE S STYLE="display:none"
   I $L($G(REPN)),'$D(@GREP@(REPN)) S STYLE="display:block"
   W "<td id=""tdcopy"" style="""_STYLE_""">"
    W $$^%W1DICT("COPYFROM")_"&nbsp;&nbsp;"
    W "<input id=""copyfrom"" type=""text"" size=""10"">"
    W $$NBSP^%L1FRM(3)
    W "<button id=""sbmrep"" onClick=""CopyRep()"">"_$$^%W1DICT("COPY")_"</button>",!
   W "</td>"
  W "</tr>"
 W "</table>",!
 ;
 I '$G(%ARG("STAGE")) G END
 ;
 W "<table dir=""LTR"">",!
  W "<tr>"
   W "<td width=""18%"">"
    W "REPORT NAME" W $$NBSP^%L1FRM(3)
   W "</td>" 
   W "<td>"
    W "<input id=""repname"" type=""text"" size=""70"" value="""_$$H2U^%L1FRM(REPNAME)_""">"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td width=""18%"">"
    W "GLOBAL START" W $$NBSP^%L1FRM(3)
   W "</td>" 
   W "<td>"
    W "<input id=""glstart"" type=""text"" size=""70"" value="""_GLSTART_""">"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"
    W "GLOBAL FINISH" W $$NBSP^%L1FRM(3)
   W "</td>" 
   W "<td>"
    W "<input id=""glfin"" type=""text"" size=""70"" value="""_GLFIN_""">"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"
    W "VARIABLE LIST" W $$NBSP^%L1FRM(3)
   W "</td>" 
   W "<td>"
    W "<input id=""varlist"" type=""text"" size=""70"" value="""_VARLIST_""" onchange=""ReView()"" >"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"
    W "PROGRAMM FOR PREPARING OF DATA" W $$NBSP^%L1FRM(3)
   W "</td>" 
   W "<td>"
    W "<input id=""prepprog"" type=""text"" size=""54"" value="""_PREPPROG_""" onchange=""PrepProg()"" >"
    W $$NBSP^%L1FRM(3)
    W "<button onclick=""ShowPrepProg()"">Show Programm</button>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<p></p>",!
 D TBOPT
 W "<p></p>",!
 ;
 I STAGE=1 D
 .D TBCODE(REPN) 
 ;
 I STAGE=2 D TBNUM(REPN)
 I STAGE=4 D TBCOM(REPN)
 I STAGE=5 D ^W1PCZQRY(REPN)
 ;
END ;
 W "</div>",!
 Q
 ;
 ;
COPY(PRM) ;
 N FROM,REPN
 S FROM=$P(PRM,"~")
 S REPN=$P(PRM,"~",2)
 D GREP
 I FROM="" Q "REPFROMNOTDEFINED"
 I REPN="" Q "REPNNOTDEFINED"
 I $D(@GREP@(FROM))<10 Q "REPFROMNOTEXIST" 
 M @GREP@(REPN)=@GREP@(FROM)
 Q 1
 ;
 ;
TBOPT ;
 W "<table cellspacing=5 >",!
  W "<tr>" 
   W "<td "_$$TBOPTSTYLE(1)_" onClick=""TbOpt('1')"">",!
    W $$H2U^%L1FRM("micew")
   W "</td>"
   ;
   W "<td "_$$TBOPTSTYLE(2)_" onClick=""TbOpt('2')"">",!
    W $$H2U^%L1FRM("miizenk mipezp")
   W "</td>"
   ;
   W "<td "_$$TBOPTSTYLE(4)_" onClick=""TbOpt('4')"">",!
    W $$H2U^%L1FRM("zecewt")
   W "</td>"
   ;
   W "<td "_$$TBOPTSTYLE(5)_" onClick=""TbOpt('5')"">",!
    W $$H2U^%L1FRM("zezli`y")
   W "</td>"
   ;
   W "<td "_$$TBOPTSTYLE(0)_" onClick=""BackRep()"">",!
    W $$^%W1DICT("BACK")
   W "</td>"
   ;
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
TBOPTSTYLE(IND)
 N BGCOLOR S BGCOLOR=""
 ;;I IND=1&(STAGE<2)!(IND=STAGE) S BGCOLOR="background-color:white"
 I $G(STAGE)'="",IND=STAGE S BGCOLOR="background-color:white"
 Q "style="""_$S($G(IND)=0:"color:red;",1:"")_"cursor:pointer;border:double 3px brown;"_BGCOLOR_""" "
 ;
 ;
TBCODE(%REPN) ;
 N (JB,%ARG,%REPN,STAGE)
 ;
 D GREP
 ;
 Q:$G(%REPN)=""
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  W "<table id=""TbCode"" width=""100%"" align=""center"">",! 
   W "<tr>"
    W "<th>" 
     W $$H2U^%L1FRM("[lbp`] dcy cew")
    W "</th>" 
    W "<th>"
     W $$H2U^%L1FRM("zixara dcy my")
    W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("dcy jxe`")
    W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("dcy beq")
    W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("yetigl laelb")
    W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("dpyn dcy")
    W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("dpyn dcyl qtn`n zcewt")
    W "</th>"
    ;W "<th>"
    ; W $$H2U^%L1FRM("d zli`y")
    ;W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("hq")
    W "</th>"
   W "</tr>",!
   ;
   S COD=$G(@GREP@(%REPN,"COD"))
   S GLOB2=$G(@GREP@(%REPN,"GLOB2"))
   ;
   F I=1:1:$L(COD,"*") S A=$P(COD,"*",I) Q:A=""  Q:$E(A)="x"  S COLPR=I D
   .N PRM
   .W "<tr>",!
   .S PRM=$G(@GREP@(%REPN,0,A))
   .W "<td>"
   .  W $$INP(A,I_"_1","8L")
   .W "</td>"
   .W "<td>"_$$INP($$H2U^%L1FRM($P(PRM,";")),I_"_2","16R")_"</td>",!; -- FIELD NAME
   .W "<td>"_$$INP(+$P(PRM,";",2)_$S($P(PRM,";",2)[".":".",1:""),I_"_3","3R","S")_"</td>",!
   .S TYP=$S($P(PRM,";",2)["H":"H",$P(PRM,";",2)["D":"D",$P(PRM,";",2)["N":"N",1:"E")
   .W "<td>"
   . W "<select id=""ind"_I_"_4"">" 
   .  W "<option value=""H"" "_$$SEL("H",TYP)_" >"_$$H2U^%L1FRM("ixar")_"</option>",!
   .  W "<option value=""E"" "_$$SEL("E",TYP)_" >"_$$H2U^%L1FRM("ilbp`")_"</option>",!
   .  W "<option value=""N"" "_$$SEL("N",TYP)_" >"_$$H2U^%L1FRM("ixtqn")_"</option>",!
   .  W "<option value=""D"" "_$$SEL("D",TYP)_" >"_$$H2U^%L1FRM("jix`z")_"</option>",!
   . w "</select>",! 
   .W "</td>",!
   .;;I ","_$P($P(GLOB2,")"),"(",2)_","[(","_A_",") S @GREP@(%REPN,0,A,"SET")=1
   .W "<td>"_$$INP($$GL4($G(@GREP@(%REPN,0,A,"FILE"))),I_"_5","9L")_"</td>",!
   .W "<td>"_$$INP($G(@GREP@(%REPN,0,A,"OUT")),I_"_6","8L")_"</td>",!
   .W "<td>"_$$INP($S($D(^("M2")):^("M2"),1:""),I_"_7","30L")_"</td>",!
   .;;W "<td>"_$$INP($G(^("SH"),1),I_"_8","B")_"</td>",!
   .W "<td>"_$$INP($G(^("SET")),I_"_9","B")_"</td>",!
   .W "</tr>",!
  W "</table>",! 
  W "<p></p>",!
  D ^W4SBMBCK
  W "</div>",!
 Q
 ;
 ;
TBNUM(%REPN) ;
 N (JB,%ARG,%REPN,STAGE)
 ;
 D GREP
 ;
 Q:$G(%REPN)=""
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  W "<table id=""TbNum"" width=""100%"">",! 
   W "<tr>"
    W "<th>" 
     W $$H2U^%L1FRM("zixara my")
    W "</th>" 
    W "<th>"
     W $$H2U^%L1FRM("jxe`")
    W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("dcewp ixg`")
    W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("mekiq oniq")
    W "</th>"
    W "<th>"
     W $$H2U^%L1FRM("n""rn oniq")
    W "</th>"
   W "</tr>",!
   ;
   S COD=$G(@GREP@(%REPN,"COD"))
   S GLOB2=$G(@GREP@(%REPN,"GLOB2"))
   ;
  W "<p></p>",!
  ;
  S COD=@GREP@(%REPN,"COD") K ^MBG($P)
  S COLPR=0
  F I=1:1:$L(COD,"*") S A=$P(COD,"*",I) Q:A=""  Q:$E(A)="x"  S COLPR=I
  Q:COLPR'<$L(COD,"*")
  ;
  S JJ=0
  F I=COLPR+1:1:$L(COD,"*") S JJ=JJ+1
  N MAX S MAX=JJ
  ;
  S JJ=0
  F I=COLPR+1:1:$L(COD,"*") S A=$P(COD,"*",I) Q:A=""  D
  .W "<tr>"
  .N PRM
  .S PRM=$G(@GREP@(%REPN,0,A))
  .S JJ=JJ+1
  .W "<td>"
  .W JJ_$$NBSP^%L1FRM(3)
  . D  
  .. W "<input "
  ..  W "style=""background-color:lightgrey;color:green;height:"_$$^W4KF(25)_";width:"_$$^W4KF(30)_";font-size:"_$$^W3FSZ(14)_";text-align:center;vertical-align:center;cursor:pointer"" "
  ..  I JJ>1 D
  ...  W " value=""cp"" "
  ...  W " onClick=""CopyLine("_JJ_")"" "
  .. W "/>",!
  .
  . W $$INP($$H2U^%L1FRM($P(PRM,";")),JJ_"_1","16R")_"</td>"
  . W "<td>"_$$INP(+$P(PRM,";",2),JJ_"_2","2C","S")_"</td>"
  . W "<td>"_$$INP(+$P($P(PRM,";",2),",",2),JJ_"_3","1C","S")_"</td>"
  . W "<td>"_$$INP($P($G(@GREP@(%REPN,"SIK")),"*",JJ),JJ_"_4","B")_"</td>"
  . W "<td>"_$$INP($P($G(@GREP@(%REPN,"MAM")),"*",JJ),JJ_"_5","B")_"</td>"
  .W "</tr>",!
  W "</table>",!
  ; 
  W "<p>&nbsp;</p>",!
  D ^W4SBMBCK
 W "</div>",!
 Q
 ;
 ;
TBCOM(%REPN) ;
 N (JB,%ARG,%REPN)
 I $G(%REPN)="" Q
 D DEFGL(%REPN) S %GLOB2=GLFIN
 ;
 F II=1:1:$L(%GLOB2,",") S GLOB=$P(%GLOB2,",",1,II) Q:GLOB=""  S:GLOB'[")" GLOB=GLOB_")" D
 .W "<p dir=""LTR"">"_GLOB_"<br>",!
 .S VL=$G(@GREP@(%REPN,"US",II))
 .S VL=$$RPL^%L1FRM(VL,"""","&quot;")
 .W "<input type=""text"" id=""ind"_II_""" size=""86"" value="""_VL_""" />"
 .W $$NBSP^%L1FRM(2)
 .W "<button onclick=""ClickCommand('ind"_II_"')"">Show Programm</button>",!
 .W "</p>",!
 .W "<p></p>",! 
 ;
 W "<p>&nbsp;</p>",!
 D ^W4SBMBCK
 Q
 ;
 ;
DEFGL(REPN) ;
 D GREP
 S GLSTART=$$GL4($G(@GREP@(REPN,"GLOB1")))
 S GLFIN=$$GL4($G(@GREP@(REPN,"GLOB2")))
 S VARLIST=$G(@GREP@(REPN,"COD"))
 S REPNAME=$G(@GREP@(REPN))
 S REPNAME=$$CNWEB^%L1FRM(REPNAME)
 S PREPPROG=$G(@GREP@(REPN,"MIUN","PROG"))
 Q
 ;
GL4(GL) ;
 I $G(GL)="" Q ""
 Q $$GL4^%W1PCZ(GL)
 ;
GL2(GL) ;
 I $G(GL)="" Q ""
 Q $$GL2^%W1PCZ(GL)
 ;
GREP ;
 S GREP="^[$$^W3MAIN]W1REP(""H"")"
 S GREPBG="^[$$^W3MAIN]W1REP(""H"","
 Q
 ;
INP(VL,IND,LN,PRSEL) ;
 N ST
 I $G(LN)="B" D  Q ST
 .S ST="<input type=""checkbox"" id=""ind"_IND_""" "_$S(VL:"checked=""checked""",1:"")
 .S ST=ST_" />"
 ;
 I '$G(LN) S LN=8
 N STYLE S STYLE=""
 N ALGN S ALGN=$E(LN,$L(LN))
 S STYLE=$S(ALGN="R":"text-align:right",ALGN="C":"text-align:center",ALGN="L":"text-align:left",1:"")
 I '$G(LN) S LN=5
 S ST="<input type=""text"" "_$S(ALGN="L":"dir=""LTR""",1:"")_" id=""ind"_IND_""" size="""_+LN_""" style="""_STYLE_""" value="""_VL_""" "
 I $G(PRSEL)="S" S ST=ST_" onFocus=""this.select()"" " 
 S ST=ST_" />" 
 Q ST
 ;
 ;
SAVE(PRM) ;
 S DLM1="<>",DLM2="~"
 S %REPN=$P(PRM,DLM1)
 S STAGE=$P(PRM,DLM1,2)
 ;
 I STAGE=1 D SAVE1(PRM)
 I STAGE=2 D SAVE2(PRM)
 I STAGE=4 D SAVE4(PRM)
 Q 1
 ;
 ;
SAVE1(PRM) ; 
  N (JB,%ARG,PRM)
  D GETSVPRM Q:$G(%REPN)=""  Q:$G(PRM)=""
  ;
  F I=1:1:$L(PRM,DLM1) D
  .S ST=$P(PRM,DLM1,I) Q:ST=""
  .S A=$P(ST,DLM2) Q:A=""  K @GREP@(%REPN,0,A)
  .S @GREP@(%REPN,0,A)=$$HB($P(ST,DLM2,2))_";"_$P(ST,DLM2,3)_$S($P(ST,DLM2,4)="H":"H",$P(ST,DLM2,4)="D":"D",$P(ST,DLM2,4)="N":"N",1:"")
  .I $P(ST,DLM2,5)'="" S @GREP@(%REPN,0,A,"FILE")=$$GL2($S($P(ST,"~",5)'["^"&($E($P(ST,"~",5))'="+"):"^",1:"")_$P(ST,"~",5))
  .I $P(ST,DLM2,6)'="" D  S:$P(ST,DLM2,7)'="" @GREP@(%REPN,0,A,"M2")=$P(ST,DLM2,7) S:$P(ST,DLM2,9)'="" @GREP@(%REPN,0,A,"SET")=$P(ST,DLM2,9) Q
  ..S @GREP@(%REPN,0,A,"OUT")=$P(ST,DLM2,6)
  ..S OUT($P(ST,DLM2,6))=""
  .I $P(ST,DLM2,7)'="" S @GREP@(%REPN,0,A,"M2")=$P(ST,DLM2,7)
  .;;I $P(ST,DLM2,8)'="" S @GREP@(%REPN,0,A,"SH")=$P(ST,DLM2,8)
  .S @GREP@(%REPN,0,A,"SH")=1
  .I $P(ST,DLM2,9)'="" S @GREP@(%REPN,0,A,"SET")=$P(ST,DLM2,9)
  ;
  D SETFLD(%REPN,VARLIST)
 Q
 ;
 ;
SAVE2(PRM) ;
  N (JB,%ARG,PRM)
  D GETSVPRM Q:$G(%REPN)=""  Q:$G(PRM)=""
  S DLM3="*"
  ;
  F I=1:1:$L(PRM,DLM1)  D
  .S ST=$P(PRM,DLM1,I) S A="x"_I K @GREP@(%REPN,0,A)
  .S @GREP@(%REPN,0,A)=$$HB($P(ST,DLM2))_";"_$P(ST,DLM2,2)_","_$P(ST,DLM2,3)
  .S $P(@GREP@(%REPN,"SIK"),DLM3,I)=$P(ST,DLM2,4)
  .S $P(@GREP@(%REPN,"MAM"),DLM3,I)=$P(ST,DLM2,5)
  Q
 ;
 ;
SAVE4(PRM) ;
 N (JB,%ARG,PRM)
  D GETSVPRM Q:$G(%REPN)=""  Q:$G(PRM)=""
 ;
 F II=1:1:$L(PRM,DLM1) D
 .S @GREP@(%REPN,"US",II)=$P(PRM,DLM1,II)
 Q
 ;
 ;
SEL(TYP1,TYP2) ;
 I TYP1=TYP2 Q "selected=""selected"" "
 Q "" 
 ;
D(REPN) ; 
 N GREP,GREPBG
 I $G(REPN)="" Q 0
 D GREP 
 Q $D(@GREP@(REPN))
 ;
 ;
SETHD(PRM) ; 
 N (JB,%ARG,PRM)
 S REPN=$$GET^%W1PRM("W1PCZREPN") I REPN="" Q "NOTREPN"
 D GREP
 S GLSTART=$P(PRM,"~")
 S GLFIN=$P(PRM,"~",2) 
 S VARLIST=$P(PRM,"~",3) 
 S PREPPROG=$P(PRM,"~",4) 
 S REPNAME=$$HB($P(PRM,"~",5))
 ;
 S @GREP@(REPN,"GLOB1")=GLSTART 
 S @GREP@(REPN,"GLOB2")=GLFIN 
 S @GREP@(REPN,"COD")=VARLIST 
 S @GREP@(REPN)=$G(REPNAME)
 S @GREP@(REPN,"MIUN","PROG")=PREPPROG
 ;
 S ST=""  
 F I=1:1:$L(VARLIST,"*") S VAR=$P(VARLIST,"*",I) Q:VAR?1"x"1N.N  D
 .I $G(@GREP@(REPN,0,VAR,"OUT"))'="" D
 ..S VL=^("OUT"),OUT(VL)=""
 ;
 F I=1:1:$L(VARLIST,"*") S VAR=$P(VARLIST,"*",I) Q:VAR?1"x"1N.N  D
 .I $L(VAR),'$D(OUT(VAR)) S ST=ST_VAR_"*"
 ;
 D SETFLD(REPN,VARLIST)
 ;
 S %REPN=REPN
 D ^%W1PCIN
 Q 1 
 ;
 ;
SETFLD(%REPN,VARLIST) ;
 N I,COD,FLD
 S COD=VARLIST
 S FLD="" F I=1:1:$L(COD,"*") S A=$P(COD,"*",I) I A'="",'$D(OUT(A)) S FLD=FLD_A_"*"
 ;N XX S XX=$P(VARLIST,"x",2,200)
 ;I XX'="" S FLD=FLD_"x"_XX
 ;E  S FLD=$E(FLD,1,$L(FLD)-1)
 S FLD=$E(FLD,1,$L(FLD)-1)
 S @GREP@(%REPN,"FLD")=FLD
 Q
 ;
 ;
GETSVPRM ; 
 D GREP
 ;
 S DLM1="<>",DLM2="~"
 ;
 S %REPN=$P(PRM,DLM1) Q:%REPN=""
 S GLOB1=$P(PRM,DLM1,3)
 S GLOB2=$P(PRM,DLM1,4)
 S VARLIST=$P(PRM,DLM1,5)
 S REPNAME=$P(PRM,DLM1,6)
 ;
 S @GREP@(%REPN,"GLOB1")=$$GL2(GLOB1)
 S @GREP@(%REPN,"GLOB2")=$$GL2(GLOB2)
 S @GREP@(%REPN,"COD")=VARLIST
 S @GREP@(%REPN)=$$HB(REPNAME)
 ;
 S PRM=$P(PRM,DLM1,7,200)
 ;
 ;;S ^AA("W1PCZ-SVPRM","REPN")=%REPN
 ;;S ^AA("W1PCZ-SVPRM","GLOB1")=GLOB1
 ;;S ^AA("W1PCZ-SVPRM","GLOB2")=GLOB2
 ;;S ^AA("W1PCZ-SVPRM","VARLIST")=VARLIST
 ;;S ^AA("W1PCZ-SVPRM","REPNAME")=REPNAME
 ;;S ^AA("W1PCZ-SVPRM","PRM")=PRM
 Q
 ;
 ;
HB(TX) ; 
 S TX=$$CNWEB^%L1FRM(TX)
 Q $$INVH^%L1FRM(TX) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
