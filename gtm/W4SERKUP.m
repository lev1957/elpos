W4SERKUP(PRM) ; [ 31.12.25 12:54 ] [ 28.07.25 04:37 ] [ 01.07.24 15:43 ] 
 N (JB,%ARG,%REM,PRM)
 ;
 I $$HSBHBR^W4PRM S %W1LNG="H"
 ;
 D ^%L1TS
 D ^W4GETPRN
 ;
 S DAT=$P(PRM,";")
 S PORT=$P(PRM,";",2)
 S SUGMDP=$$MDPS^W4MDP(PORT)
 S PATH=$$^W4PATH
 ;
 K @$$^W4MAIN("TMPSER")
 K @$$^W4MAIN("TMPSER1")
 ;
 D TV^W4MDP(SUGMDP)
 ;
 I 'DAT G PCNOTPRINTED ; --- NOT PRINTED LINES
 ;
 I $E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 S FL=PATH_"#Z"_$$^%L1DC(DAT,2)_".001"
 ;
 I $$^%L1ZOS(10,FL)<0 D NODATA G END
 ;
 D DIVBUT
 ;
 I '$G(%ARG("ORD")) D OPTB
 ;
 K PRCOPY,SHCOPY,PRORD
 D SETMDP
 ;
 ;
 O FL:(REWIND:READONLY)
 F II=1:1 U FL R A Q:$ZEOF  D
 .I $G(%ARG("ORD")) D SETTMP(A) Q
 .D PCST(A,+PORT,II)
 C FL
 I '$G(%ARG("ORD")) W "</table>",!
 G FNDORD
 ;
 ;----------- SHOW NOT PRINTED LINES ----------
PCNOTPRINTED ;;I $G(PORT),'$D(@$$^W4PC@(PORT)) D NODATA G END
 I '$G(PORT),$D(@$$^W4PC)<10 D NODATA G END
 ;
 D DIVBUT
 ;
 N N,N1 S STYLE=" style=""color:darkgreen"" "
 I '$G(%ARG("ORD")) D OPTB
 ;
 N II S II=0
 S N="" F  S N=$O(@$$^W4PC@(N)) Q:N=""  I 'PORT!(+N=+PORT) D
 .S N1="" F  S N1=$O(@$$^W4PC@(N,N1)) Q:N1=""  D
 ..S A=$G(^(N1)),II=II+1
 ..I $G(%ARG("ORD")) D SETTMP(N_":"_A) Q
 ..D PCST(N_":"_A,$G(PORT),II)
 ;
 I '$G(%ARG("ORD")) W "</table>",!
 ;
FNDORD ;
 I $G(%ARG("ORD")) D
 .D SETMDP
 .N TMPS S TMPS=$$^W4MAIN("TMPS")
 .N K S K=0 K @TMPS
 .F II=1:1 Q:'$D(@$$^W4MAIN("TMPSER")@(II))  D
 ..S A=$G(^(II))
 ..S PORT=$P(A,":")
 ..I PORT?2N.E D
 ...S K=$O(@TMPS@(PORT,99999),-1)+1
 ...S @TMPS@(PORT,K)=$G(@$$^W4MAIN("TMPSER")@(II))
 .;
 .N II,II1,II2,A,A1,BG
 .S PORT="" F  S PORT=$O(@TMPS@(PORT)) Q:PORT=""  S II=0 D
CYC ..S II=$O(@TMPS@(PORT,II)) Q:II=""
 ..S A=$G(^(II))
 ..;;I A[%ARG("ORD") W "A="_A_" II="_II,! S ^AA("W4SERKUP-A",II)=A ;***
 ..I A[":" S A=$P(A,":",2,120)
 ..I $$ORD(A)!$$MDB(PORT) I (" "_$$CLNUM(A)_" ")[(" "_%ARG("ORD")_" ") D
 ...S OFFS=5
 ...I $$TR($G(@TMPS@(PORT,II+1)))["dpnfd zlaw onf" D
 ....S OFFS=1
 ....D SETTMP1("")
 ....D SETTMP1("")
 ...S II2=II,BG=II-OFFS S:BG<0 BG=0
 ...S EORD=0
 ...F II1=BG+1:1 S II=II1 Q:'$D(@TMPS@(PORT,II1))  D  Q:EORD
 ....S A1=$G(^(II1))
 ....I $$XYZ(A1)&(II1>II2) S EORD=1 Q
 ....I $$ORD(A1)&(II1>II2) S EORD=1 Q
 ....D SETTMP1(A1)
 ....I $$FIN(A1)&(II1>II2) S EORD=1 Q
 ..G CYC
 .
 .D OPTB
 .F II=1:1 Q:'$D(@$$^W4MAIN("TMPSER1")@(II))  D
 ..D PCST(^(II),$G(PORT),II)
 .W "</table>",!
 ;
 D DIVBUT
END ;
 K @$$^W4MAIN("TMPSER")
 K @$$^W4MAIN("TMPSER1")
 K @$$^W4MAIN("TMPS")
 Q
 ;
 ;
OPTB ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"" width=""60%"" "
 I $L($G(STYLE)) W STYLE
 W ">",!
 Q
 ;
PCST(A,PORT,NOM) ;
 N PA S PA=$P(A,":") I $G(PORT),+PORT'=+PA Q
 ;
 N SUGMDP,MDP S SUGMDP=$$MDPS^W4MDP(PORT)
 ;
 I PA S A=$P(A,PA_":",2,120)
 S PA=+PA
 ;
 U 0 W "<tr>"
 W "<td style=""font-size:"_$$^W3FSZ(8)_";color:darkblue"">"_NOM_"</td>"
 I PA W "<td dir=""LTR""><b>"_$S($$^%W1DIR="RTL":" : "_PA,1:PA_" : ")_"</b></td>"
 ;
 W "<td width=""85%"" "
  S DIR=""
  I $$XYZ(A) D
  .S A=$$SPA^%L1FRM(A) W " align=""center"" "
  I '$$XYZ(A) D
  .I $$P(A) S DIR=" dir=""LTR"" " I $$^%W1DIR="RTL" W " align=""right"" "
  ;
  S COLOR="darkgreen"
  I A?.E1"-"1N.N.".".N.E S COLOR="red" W " style=""color:"_COLOR_""" "
  ;
  I $$ORD(A),'$G(PRCOPY(PA)) W " style=""font-weight:bold"" "
  I $$BGCOPY(A),'$G(PRCOPY(PA)) S PRCOPY(PA)=1
  I $$COPY(A),$G(PRCOPY(PA)) S SHCOPY(PA)=$G(SHCOPY(PA))+1
  I $G(PRCOPY(PA)) S COLOR="brown" W " style=""color:"_COLOR_";"_$S($$ORD(A):"font-weight:bold",1:"")_""""
  I $$COPY(A),$G(SHCOPY(PA))=6 K PRCOPY(PA),SHCOPY(PA)
  ;
  W DIR
 W ">"
  S A=$$PRN2HTML(A,SUGMDP,COLOR)
  ;;W $$RPL^%L1FRM($$H2U^%L1FRM(A)," ","&nbsp;")
  W $$STR(A)
 W "</td></tr>",!
 Q
 ;
SETMDP ;
 N I F I="B","N","BB","P","BEEP","PRG","CUT" S %MDP(I)=$G(%MDP(I))
 Q
 ;
PRN2HTML(A,SUGMDP,COLOR)
 D SETMDP
 N STARTB,ENDB
 ;;S STARTB="<E><B><E>"
 S STARTB="<E><SPAN STYLE=""FONT-WEIGHT:BOLD;COLOR:"_$G(COLOR)_"""><E>"
 ;;S ENDB="<E></B><E>"
 S ENDB="<E></span><E>"
 ;
 S A=$$RPL^%L1FRM(A,$C(27,33,40),ENDB)
 S A=$$RPL^%L1FRM(A,$C(27,33,41),ENDB)
 S A=$$RPL^%L1FRM(A,$C(27,33,56),ENDB)
 S A=$$RPL^%L1FRM(A,$C(27,33,57),ENDB)
 S A=$$RPL^%L1FRM(A,$C(27,33,49),ENDB)
 S A=$$RPL^%L1FRM(A,$C(27,114,0),"")
 S A=$$RPL^%L1FRM(A,$C(27,114,1),"")
 ;
 I $G(%MDP("N"))'="" D
 .I A[ENDB S A=$$RPL^%L1FRM(A,%MDP("N"),STARTB) Q
 .S A=$$RPL^%L1FRM(A,%MDP("N"),"") Q
 ;;S A=$$RPL^%L1FRM(A,%MDP("BB"),ENDB)
 I $G(%MDP("N"))'="" S A=$$RPL^%L1FRM(A,%MDP("N"),ENDB)
 S A=$$RPL^%L1FRM(A,"!","")
 I $G(%MDP("P"))'="" S A=$$RPL^%L1FRM(A,%MDP("P"),"")
 I $G(%MDP("R"))'="" S A=$$RPL^%L1FRM(A,%MDP("R"),"")
 I $G(%MDP("RL"))'="" S A=$$RPL^%L1FRM(A,%MDP("RL"),"")
 I $G(%MDP("BEEP"))'="" S A=$$RPL^%L1FRM(A,%MDP("BEEP"),"")
 I $G(%MDP("PRG"))'="" S A=$$RPL^%L1FRM(A,%MDP("PRG"),"<E><br><br><br><E>")
 I $G(%MDP("CUT"))'="" S A=$$RPL^%L1FRM(A,%MDP("CUT"),"<E>>>>"_$TR($J("",32)," ","-")_"<<<<E>")
 S A=$$RPL^%L1FRM(A,$C(10),"<E><BR><E>")
 S A=$$TR(A)
 Q A
 ;
 ;
SELDAT ;
 N N,N0
 W "<select id=""DAT"" >"
 N PATH S PATH=$$^W4PATH
 I $E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 S N0=PATH_"#Z*"
 I $D(@$$^W4PC)>9 D
 .W "<option value=""0"">"_$$^%W1DICT("DATAREADY4PRINT")_"</option>",!
 ;
 K @$$^W4MAIN("VRM") N N00 S N00=""
 ;
 K VV N I
 F I=1:1:5000 S N=$ZSEARCH(N0) Q:N=""  Q:N'["/#Z"  Q:N=N00  S N00=N D
 .N Z S Z=$ZPARSE(N,"NAME")
 .N DAT S DAT=$E(Z,3,8)
 .S VV(DAT)=""
 ;
 M @$$^W4MAIN("VRM")=VV
 ;
 S N=""
 F  S N=$O(@$$^W4MAIN("VRM")@(N),-1) Q:N=""  D
 .N DAT S DAT=$$^%L1DC(N,1)
 .W "<option>"
 .W DAT
 .W "</option>",!
 W "</select>",!
 K @$$^W4MAIN("VRM")
 Q
 ;
SELPRN ;
 D ^W4GETPRN
 W "<select id=""PRN"" dir="""_$$^%W1DIR_""">"
 W "<option value=""ALL"">"_$$^%W1DICT("ALLPRN")_"</option>",!
 S N="" F  S N=$O(MPRN(N)) Q:N=""  D
 .W "<option value="""_N_""">"
 .W ""_N_" : "_$$H2U^%L1FRM(MPRN(N))
 .W "</option>",!
 W "</select>",!
 Q
 ;
P(A) ;
 I A["------------" Q 1
 S A=$TR(A,"b","")
 S A=$$RPL^%L1FRM(A,"&nbsp;"," ")
 I A?.P Q 1
 Q 0
 ;
NODATA ;
 W "<script>",!
 W " MsgA(""NODATA!"")",!
 W "</script>",!
 Q
 ;
PRINT(PRM) ;
 N (%ARG,JB,%REM,PRM)
 D ^%L1TS
 D ^W4MDPPC ;;W4GETPRN
 ;
 S DAT=$P(PRM,";") Q:'DAT
 S PORT=$P(PRM,";",2)
 S PATH=$$^W4PATH
 ;
 I $E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 S FL=PATH_"#Z"_$$^%L1DC(DAT,2)_".001"
 ;
 I $$^%L1ZOS(10,FL)<0 D NODATA G ENDP
 ;
 O FL:(REWIND:READONLY)
 F  U FL R TXT Q:$ZEOF  D S1^W4PCST
 C FL
ENDP Q
 ;
 ;
XYZ(A) ;
 I A["- X -"!(A["- Y -")!(A["- Z -") Q 1
 Q 0
 ;
BG(A) ;
 I $$CUT(A) Q 1
 I A["!!!!!!" Q 1
 I A["======" Q 1
 I A["******" Q 1
 ;;I A[$C(27,112,1,64) Q 1
 Q 0
 ;
FIN(A) ;
 I $$CUT(A) Q 1
 I A["!!!!!!" Q 1
 I A["======" Q 1
 ;;I A[$C(27,112,1,64) Q 1
 Q 0
 ;
CUT(A) ;
 I A[">>>--" Q 1
 I $L($G(%MDP("CUT"))),A[%MDP("CUT") Q 1
 S A=$$TR(A)
 I $L($G(%MDP("CUT"))),A[%MDP("CUT") Q 1
 Q 0
 ;
ORD(A) ;
 S A=$$TR(A)
 I A["qn dpnfd" Q 1
 I $G(PORT),$$MDB(+PORT),A?.E1N1":"2N.E Q 1
 I $G(PORT),$$MTBH(+PORT),A?.E5" "." "1N.N5" ".E,A[$C(27,33,8),A[$C(27,33,56) Q 1
 Q 0
 ;
COPY(A)
 S A=$$TR(A)
 I A["!!! wzrd" Q 1
 Q 0
 ;
BGCOPY(A)
 S A=$$TR(A)
 I A[("!!! wzrd"_$G(%MDP("N"))) Q 1
 Q 0
 ;
CLNUM(A) ;
 N A1,J
 S A=$$RPL^%L1FRM(A,$C(27,33,40),"")
 S A=$$RPL^%L1FRM(A,$C(27,33,41),"")
 S A=$$RPL^%L1FRM(A,$C(27,33,56),"")
 S A=$$RPL^%L1FRM(A,$C(27,33,57),"")
 S A=$$RPL^%L1FRM(A,$C(27,33,49),"")
 ;
 S A=$$RPL^%L1FRM(A,%MDP("N"),"")
 S A=$$RPL^%L1FRM(A,%MDP("BB"),"")
 S A=$$RPL^%L1FRM(A,%MDP("P"),"")
 S A=$$RPL^%L1FRM(A,%MDP("BEEP"),"")
 S A=$$RPL^%L1FRM(A,%MDP("PRG"),"")
 S A=$$RPL^%L1FRM(A,%MDP("CUT"),"")
 S A=$$RPL^%L1FRM(A,$C(10),"")
 S A=$$TR(A)
 S A=$$RPL^%L1FRM(A,"!)(","   ")
 ;
 S A1=""
 F J=1:1:$L(A) D
 .I $E(A,J)?1N S A1=A1_$E(A,J)
 .I $E(A,J)'?1N S A1=A1_" "
 Q A1
 ;
 ;
STR(TXT) ;
 N TXT1,I,CH S TXT1=""
 F I=1:1:$L(TXT,"<E>") D
 .S CH=$P(TXT,"<E>",I)
 .I '(I#2) S TXT1=CH_TXT1
 .E  S TXT1=$$RPL^%L1FRM($$H2U^%L1FRM(CH)," ","&nbsp;")_TXT1
 Q TXT1
 ;
SETTMP(A) ;
 N PA S PA=$P(A,":") I $G(PORT),+PORT'=+PA Q
 S @$$^W4MAIN("TMPSER")@($O(@$$^W4MAIN("TMPSER")@(999999),-1)+1)=A
 Q
 ;
SETTMP1(A) ;
 S @$$^W4MAIN("TMPSER1")@($O(@$$^W4MAIN("TMPSER1")@(999999),-1)+1)=A
 Q
 ;
PORTBON(PORT) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D  Q:OK
 .N A S A=$G(^(N)) I +$P(A,"\",3)=+PORT S OK=1
 Q OK
 ;
TR(A) ;
 Q $TR(A,TSS,TS0)
 ;
DIVBUT ;
 W "<div id=""divbut"" align=""center"">",!
 W " <table dir="""_$$^%W1DIR_""">",!
  W " <tr>",!
    W "  <td onClick=""BOSearch('410')""><img src=""w4find.png"" ></td>",!
    W "  <td width=""20%"" >&nbsp;</td>",!
     W " <td>" D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:green;font-weight:bold","wh,22,,70") W "</td>",!
     W " <td width=""4%"" >&nbsp;</td>"
      I $G(%ARG("DAT")) D
      .W "<td>" D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT2SMALL"),"Print2Small()","color:green;font-weight:bold","wh,22,,170") W "</td>",!
      .W "<td width=""4%"" >&nbsp;</td>",!
     W " <td>" D ROUNDBUT^%W1JS("back",$$^%W1DICT("CLOSE"),"Back()","color:red;font-weight:bold","wh,22,,70") W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q 
 ;
 ; 
MDB(PORT) ; 
 I $$^W4PRNNM(PORT)["wacn" Q 1
 Q 0
 ;
MTBH(PORT) ; 
 I $$^W4PRNNM(PORT)'="" Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
