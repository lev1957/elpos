W4SERKUP(PRM) ; [ 28.10.13 05:16 ] [ 26.09.12 12:46 ] [ 18.08.12 14:37 ]
 N (JB,%ARG,%REM,PRM)
 ;
 D ^%L1TS
 D ^W4GETPRN
 ;
 S DAT=$P(PRM,";")
 S PORT=$P(PRM,";",2)
 S PATH=$$^W4PATH
 ;
 K @$$^W4MAIN("TMPSER")
 K @$$^W4MAIN("TMPSER1")
 ;
 I 'DAT G PC
 ;
 I $E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 S FL=PATH_"#Z"_$$^%L1DC(DAT,2)_".001"
 ;
 I $$^%L1ZOS(10,FL)<0 D NODATA G END
 ;
 I '$G(%ARG("ORD")) D OPTB
 ;
 K PRCOPY,SHCOPY,PRORD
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
PC I $G(PORT),'$D(@$$^W4PC@(PORT)) D NODATA G END
 I '$G(PORT),$D(@$$^W4PC)<10 D NODATA G END
 ;
 N N,N1 S STYLE=" style=""color:darkgreen"" "
 I '$G(%ARG("ORD")) D OPTB
 ;
 N II S II=0
 S N="" F  S N=$O(@$$^W4PC@(N)) Q:N=""  I 'PORT!(N=PORT) D
 .S N1="" F  S N1=$O(@$$^W4PC@(N,N1)) Q:N1=""  D
 ..S A=$G(^(N1)),II=II+1
 ..I $G(%ARG("ORD")) D SETTMP(N_":"_A) Q
 ..D PCST(N_":"_A,$G(PORT),II)
 ;
 I '$G(%ARG("ORD")) W "</table>",!
FNDORD ;
 I $G(%ARG("ORD")) D
 .D TV^W4MDP(6)
 .N II,II1,A,A1,BG S BG=1
 .F II=1:1 Q:'$D(@$$^W4MAIN("TMPSER")@(II))  D
 ..S A=$G(^(II))
 ..;;I A[%ARG("ORD") W "A="_A_" I="_I,!
 ..I A[":" S A=$P(A,":",2,120)
 ..I $$BG(A) S BG=II Q
 ..I $$ORD(A),$$CLNUM(A)=%ARG("ORD") D
 ...F II1=BG+1:1 Q:'$D(@$$^W4MAIN("TMPSER")@(II1))  S A1=$G(^(II1)),II=II+1 Q:$$XYZ(A1)  D SETTMP1(A1) Q:$$CUT(A1)  Q:$$FIN(A1)
 ...;;D SETTMP1("")
 .D OPTB
 .F II=1:1 Q:'$D(@$$^W4MAIN("TMPSER1")@(II))  D
 ..D PCST(^(II),$G(PORT),II)
 .W "</table>",!
 ;
END ;
 K @$$^W4MAIN("TMPSER")
 K @$$^W4MAIN("TMPSER1")
 Q
 ;
 ;
OPTB ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"" "
 I $L($G(STYLE)) W STYLE
 W ">",!
 Q
 ;
PCST(A,PORT,NOM) ;
 N PA S PA=$P(A,":") I $G(PORT),+PORT'=+PA Q
 ;
 N SUGMDP,MDP S SUGMDP=6
 I A?1N.N1":".E D
 .S MDP=$P(A,":") Q:'MDP
 .S SUGMDP=$G(MPRN(MDP,"SUG"))
 .S:'SUGMDP SUGMDP=6
 ;
 I PA S A=$P(A,PA_":",2,120)
 ;;S A=$$PRN2HTML(A,SUGMDP)
 S PA=+PA
 ;
 U 0 W "<tr>"
 W "<td style=""font-size:"_$$^W3FSZ(8)_";color:darkblue"">"_NOM_"</td>"
 I PA W "<td dir=""LTR""><b>"_$S($$^%W1DIR="RTL":" : "_PA,1:PA_" : ")_"</b></td>"
 W "<td "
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
  I $$COPY(A),'$G(PRCOPY(PA)) S PRCOPY(PA)=1
  I $$COPY(A) S SHCOPY(PA)=$G(SHCOPY(PA))+1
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
PRN2HTML(A,SUGMDP,COLOR)
 D TV^W4MDP(SUGMDP)
 N STARTB,ENDB
 ;;S STARTB="<E><B><E>"
 S STARTB="<E><SPAN STYLE=""FONT-WEIGHT:BOLD;COLOR:"_$G(COLOR)_"""><E>"
 ;;S ENDB="<E></B><E>"
 S ENDB="<E></span><E>"
 S A=$$RPL^%L1FRM(A,%MDP("B"),ENDB)
 S A=$$RPL^%L1FRM(A,%MDP("N"),STARTB)
 S A=$$RPL^%L1FRM(A,%MDP("BB"),ENDB)
 ;;S A=$$RPL^%L1FRM(A,%MDP("B"),STARTB)
 ;;S A=$$RPL^%L1FRM(A,%MDP("N"),ENDB)
 ;;S A=$$RPL^%L1FRM(A,%MDP("BB"),STARTB)
 S A=$$RPL^%L1FRM(A,%MDP("P"),"")
 S A=$$RPL^%L1FRM(A,%MDP("BEEP"),"")
 S A=$$RPL^%L1FRM(A,%MDP("PRG"),"<E><br><br><br><E>")
 S A=$$RPL^%L1FRM(A,%MDP("CUT"),"<E>>>>"_$TR($J("",32)," ","-")_"<<<<E>")
 S A=$$RPL^%L1FRM(A,$C(10),"<E><BR><E>")
 S A=$TR(A,TSS,TS0)
 Q A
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
 K @$$^W4MAIN("VRM")
 F  S N=$ZSEARCH(N0) Q:N=""  Q:N'["/#Z"  D
 .N Z S Z=$ZPARSE(N,"NAME")
 .N DAT S DAT=$E(Z,3,8)
 .S @$$^W4MAIN("VRM")@(DAT)=""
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
 D ^W4GETPRN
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
XYZ(A) ;
 I A["- X -"!(A["- Y -")!(A["- Z -") Q 1
 Q 0
 ;
BG(A) ;
 I $$CUT(A) Q 1
 I A["!!!!!!" Q 1
 I A["======" Q 1
 I A["******" Q 1
 I A[$C(27,112,1,64) Q 1
 Q 0
 ;
FIN(A) ;
 I $$CUT(A) Q 1
 I A["!!!!!!" Q 1
 I A["======" Q 1
 I A[$C(27,112,1,64) Q 1
 Q 0
 ;
CUT(A) ;
 I A[">>>--" Q 1
 I $L($G(%MDP("CUT"))),A[%MDP("CUT") Q 1
 S A=$TR(A,TSS,TS0)
 I $L($G(%MDP("CUT"))),A[%MDP("CUT") Q 1
 Q 0
 ;
ORD(A) ;
 S A=$TR(A,TSS,TS0)
 I A["'qn dpnfd" Q 1
 ;;I A["dpnfd" Q 1
 Q 0
 ;
COPY(A)
 S A=$TR(A,TSS,TS0)
 I A["!!! wzrd" Q 1
 Q 0
 ;
CLNUM(A) ;
 N A1,J
 S A1=""
 F J=1:1:$L(A) D
 .I $E(A,J)?1N S A1=A1_$E(A,J)
 Q A1
 ;
STR(TXT) ;
 N TXT1,I S TXT1=""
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
SETTMP1(A) ;
 S @$$^W4MAIN("TMPSER1")@($O(@$$^W4MAIN("TMPSER1")@(999999),-1)+1)=A
 Q
