W4PARNEW(JB,MEPAR,ADPAR,SHIFT,NL) ;           [ 25.12.18 15:24 ] [ 01.09.16 09:40 ] [ 31.08.16 17:27 ] 
 N (JB,MEPAR,ADPAR,SHIFT,NL)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S FLAGEND="ENDITEMNUMBERSMOVING"
 D TMP K @TMP S SH=0
 S GLNEW=$$^W4MAIN("TMPNEW") K @GLNEW
 S GLNEWI=$$^W4MAIN("TMPNEWI") K @GLNEWI
 S IND=$ZD($P($H,","),"YYMMDD")_"-"_$TR($J($P($H,",",2),5)," ",0)
 D PUT^%W1PRM(FLAGEND,0)
 ;
 I $G(@GLNEW),$G(@GLNEW)'=$J D  G END
 .D W("MOVINGCODESFROMJOB;"_@GLNEW,"red")
 ;
 S @GLNEW=$J
 ;
 D
 .N (JB,%ARG,SH,IND)
 .S PATH=$$PATHGB^W4FGIB
 .D W("WAIT")
 .N %NOSHOW S %NOSHOW=""
 .D SVSHP^W4BCKUP(PATH_"PAROLD"_IND,"%GSPAR")
 ;
BG S P1PARNEW=0
 S GLPAR=$$^W4GL("PAR")
 ;
 S PAR="" F  S PAR=$O(@GLPAR@(PAR)) Q:PAR=""  D
 .I MEPAR,PAR<MEPAR Q
 .I ADPAR,PAR>ADPAR Q
 .S PARNEW=PAR+SHIFT
 .S @GLNEW@(PAR)=PARNEW
 .S @GLNEWI@(PARNEW)=PAR
 ;
 I $G(@GLNEW),$G(@GLNEW)'=$J D  G END
 .D W("MOVINGCODESFROMJOB",@GLNEW)
 ;
 S @GLNEW=$J
 ;
 I '$D(@GLNEW) G END
 ;
 S PAROLD="" F  S PAROLD=$O(@GLNEW@(PAROLD)) Q:PAROLD=""  D
 .S PARNEW=$G(^(PAROLD))
 .K @GLNEW@(PAROLD,"ER")
 .I PARNEW="" S @GLNEW@(PAROLD,"ER")=1 Q
 .I $D(@GLPAR@(PARNEW)) S @GLNEW@(PAROLD,"ER")=2 Q
 .I $D(@GLNEW@(PARNEW)) S @GLNEW@(PAROLD,"ER")=3 Q
 ;
 S PAROLD="",I=0
 F  S PAROLD=$O(@GLNEW@(PAROLD)) Q:PAROLD=""  I $D(@GLNEW@(PAROLD,"ER")) D
 .S ER=$G(^("ER")),I=I+1
 .S PARNEW=$G(@GLNEW@(PAROLD))
 .S NAME=$$SHEM^W4P(PAROLD)_" "_PAROLD
 .I ER=1 D
 ..D PROT(" xcbed `l ycg cew : "_NAME)
 .I ER=2 D
 ..D PROT("zkxrna miiw xak "_PARNEW_" ycg cew : "_NAME)
 .I ER=3 D
 ..D PROT(" oyi cewk mipekcrd jeza `vnp "_PARNEW_" ycg cew : "_NAME)
 ;
 S OK=0,PAROLD="" 
 F  S PAROLD=$O(@GLNEW@(PAROLD)) Q:PAROLD=""  I '$D(@GLNEW@(PAROLD,"ER")) S OK=1 Q
 ;
 I 'OK G END
 ;
 S PAROLD="" F  S PAROLD=$O(@GLNEW@(PAROLD)) Q:PAROLD=""  I $$NEW(PAROLD) D
 .S PARNEW=$G(@GLNEW@(PAROLD))
 .D W^%W1GS($J(PAROLD,8)_" == > "_$J(PARNEW,8))
 .D SHIN1("P1BLRD",1)
 .D SHIN1("P1EZ",3)
 .D SHIN1("P1EZI",3)
 .D SHIN1("P1EZA",1)
 .D SHIN1("P1EZAI",2)
 .D SHIN1("P1EZH",1)
 .D SHIN1("P1EZP",1)
 .D SHIN1("P1EZPI",2)
 .D SHIN1("P1EZR",3)
 .D SHIN1("P1EZRI",3)
 .D SHIN1("P1EZT",1)
 .D SHIN1("P1EZTI",2)
 .
 .I '$D(PARCOPY) D
 ..D SHIN1("P1KEYi",1)
 ..D SHIN1("P1SET",2)
 ..D SHIN1("P1SETA",2)
 ..D SHIN1("P1SETAI",1)
 ..D SHIN1("P1SETP",2)
 ..D SHIN1("P1SETPI",1)
 ..D SHIN1("P1SETM",2)
 ..D SHIN1("P1SHYD",2)
 ..D SHIN1("P1TFRI",1)
 ..D SHIN1("P1TFRIM",2)
 .
 .D SHIN1("PAR",1)
 .D SHIN1("PARi",2)
 .I '$D(PARCOPY) D SHIN1("PARs",2)
 .D SHIN1("MHT",3)
 .D SHIN1("MHTSF",3)
 .Q:$D(PARCOPY)
 .
 .D SHIN1("PARLKH",2)
 .D SHIN1("PARSEND",2)
 .D SHIN1("PARSHA",2)
 .D SHIN1("PARNL",2)
 .D SHIN1("PARSLK",2)
 .D SHIN1("PRTEND",2)
 .D SHIN1("PRTNO",1)
 .D SHIN1("PARPROT1",1)
 .S N="" F  S N=$O(@$$^W4GL("P1KEY")@(N)) Q:N=""  I ^(N)=PAROLD S ^(N)=PARNEW
 .D SHIN2("P1MVC(1)",1)
 .D SHIN2("P1MVC(1)",4)
 .D SHIN2("P1MVC(3)",1)
 .D SHIN2("P1MVC(3)",4)
 .D SHIN2("P1MVC(2)",2)
 .;
 .D SHIN3("P1MVCA(1)",1)
 .D SHIN3("P1MVCA(1)",4)
 .D SHIN3("P1MVCA(3)",1)
 .D SHIN3("P1MVCA(3)",4)
 .D SHIN3("P1MVCA(2)",2)
 .;
 .D SHIN3("P1MVCHL",1)
 .D SHIN4("P1MVCHLA",1)
 .
 .D GLDEEP4("P1MVCL",PAROLD,PARNEW)
 .D GLDEEP4("P1MVCS",PAROLD,PARNEW)
 .
 .D SHIN4("P1TFRA",1)
 .D SHIN3("P1TFR",1)
 .D SHIN3("PARPROT",1)
 .;
 .;
 I $D(PARCOPY) G PN
 ;
 D W("CHANGINGCODESINORDERS")
 ;
 S N="" F  S N=$O(@$$^W4ORD@(N)) Q:N=""  D
 .I N>999,'(N#1000) D W^%W1GS(N)
 .S I="" F  S I=$O(@$$^W4ORD@(N,I))  Q:I=""  I I D
 ..S PAR=$P(^(I),"\") Q:PAR=""
 ..I $$NEW(PAR) D
 ...S PARNEW=$G(@GLNEW@(PAR))
 ...S $P(@$$^W4ORD@(N,I),"\")=PARNEW
 ...S $P(@$$^W4GL("P1HZ0")@(N,I),"\")=PARNEW
 ..S TSF="" F  S TSF=$O(@$$^W4ORD@(N,I,TSF)) Q:TSF=""  I TSF D
 ...N PAR S PAR=TSF D PAR^W4P Q:PAR=""
 ...I $$NEW(PAR) D
 ....S PARNEW=$G(@GLNEW@(PAR))
 ....S PARNEW1=PARNEW
 ....I TSF["-" D
 .....I TSF?1N.N1"-"1N.N S PARNEW1=PARNEW_"-"_$P(TSF,"-",2,4)
 ....S MAC1=$$^W4ORD_"(N,I,TSF)",MAC2=$$^W4ORD_"(N,I,PARNEW1)" D ^%S1GC1 K @$$^W4ORD@(N,I,TSF)
 ....S MAC1=$$^W4GL("P1HZ0")_"(N,I,TSF)",MAC2=$$^W4GL("P1HZ0")_"(N,I,PARNEW1)" D ^%S1GC1 K @$$^W4GL("P1HZ0")@(N,I,TSF)
 ....S NP="" F  S NP=$O(@$$^W4ORD@(N,I,TSF,NP)) Q:NP=""  I NP D
 .....N A S A=$G(^(NP))
 .....I $L($P(A,"\")) D  Q
 ......S PAR2=$P(A,"\")
 ......I $$NEW(PAR2) D
 .......S PARNEW=$G(@GLNEW@(PAR2))
 .......S $P(@$$^W4ORD@(N,I,TSF,NP),"\")=PARNEW
 .......S $P(@$$^W4GL("P1HZ0")@(N,I,TSF,NP),"\")=PARNEW
 .....S PAR2=$P(A,"\",4)
 .....I $$NEW(PAR2) D
 ......S PARNEW=$G(@GLNEW@(PAR2))
 ......S $P(@$$^W4ORD@(N,I,TSF,NP),"\",4)=PARNEW
 ......S $P(@$$^W4GL("P1HZ0")@(N,I,TSF,NP),"\",4)=PARNEW
 ;
 D W("CHANGINGCODESINWAITERSFILE")
 D GLDEEP3("P1MLZ")
 D W("CHANGINGCODESINSALEFILE")
 D GLDEEP3("PLUTOT")
 D GLDEEP3("PLUMRK")
 ;
PN ;
 K @$$^W4GL("P1PRNEW")@(IND),@$$^W4GL("P1PRNEWI")@(IND)
 ;
 S @$$^W4GL("P1PRNEW")@(IND)=MEPAR_"\"_ADPAR_"\"_SHIFT_"\"_NL
 M @$$^W4GL("P1PRNEW")@(IND,"PROT")=@TMP
 ;
 S N="" F  S N=$O(@GLNEW@(N)) Q:N=""  I $$NEW(N) D
 .S PARNEW=$G(@GLNEW@(N)) Q:'PARNEW  Q:'$D(@GLPAR@(PARNEW))
 .S @$$^W4GL("P1PRNEW")@(IND,N)=PARNEW_$S($D(PARCOPY):"(r)",1:"")_"\"_$$SHEM^W4P(PARNEW)
 .S @$$^W4GL("P1PRNEWI")@(IND,PARNEW)=N
 .S @$$^W4GL("P1PRNEW1")@(PARNEW,IND)=N
 ;
 G:$D(PARCOPY) END
 ;
 I NL D
 .S N="" F  S N=$O(@$$^W4GL("P1PRNEWI")@(IND,N)) Q:N=""  D
 ..S @$$^W4GL("W3PAR")@(N)=0
 ..S @$$^W4GL("W3PAR")@(N,"MVIND")=IND
 .
 .S GLSETA=$$^W4GL("P1SETA")
 .N OK S OK=0
 .S N="" F  S N=$O(@GLSETA@(N)) Q:N=""  D
 ..S PAR="" F  S PAR=$O(@GLSETA@(N,PAR)) Q:PAR=""  D  Q:OK
 ...I PAR'<MEPAR,PAR'>ADPAR S OK=1
 ..I 'OK D
 ...M @$$^W4GL("P1SETAO")@(IND,N)=@GLSETA@(N)
 ...K @GLSETA@(N)
 ;
END K @GLNEW,@GLNEWI L
 D W(FLAGEND,"blue")
 D PUT^%W1PRM(FLAGEND,1)
 Q
 ;
 ;
SHIN1(GLOB,PR) ;
 N GLOB1,N S GLOB1="^"_GLOB
 I PR#2 D
 .I $D(@GLOB1@(PAROLD)),$D(@GLOB1@(PARNEW)) K @GLOB1@(PARNEW)
 .
 .I $D(@GLOB1@(PAROLD)) D
 ..S MAC1=GLOB1_"(PAROLD)",MAC2=GLOB1_"(PARNEW)" D ^%S1GC1
 ..I '$D(PARCOPY) K @MAC1
 ;
 I PR\2 D
 .S N="" F  S N=$O(@GLOB1@(N)) Q:N=""  I $D(@GLOB1@(N,PAROLD)) D
 ..I '$D(@GLOB1@(N,PARNEW)) D
 ...S MAC1=GLOB1_"(N,PAROLD)",MAC2=GLOB1_"(N,PARNEW)" D ^%S1GC1
 ...I '$D(PARCOPY) K @MAC1
 Q
 ;
 ;
SHIN2(GLB,NM) ;
 N N,A
 S GLB1="^"_GLB
 S N="" F  S N=$O(@GLB1@(N)) Q:N=""  D
 .S A=$G(^(N)) I $P(A,"\",NM)=PAROLD S $P(@GLB1@(N),"\",NM)=PARNEW
 Q
 ;
SHIN3(GLB,NM) ;
 N N,A
 S GLB1="^"_GLB
 S N="" F  S N=$O(@GLB1@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLB1@(N,N1)) Q:N1=""  D
 ..S A=$G(^(N1)) I $P(A,"\",NM)=PAROLD S $P(@GLB1@(N,N1),"\",NM)=PARNEW
 Q
 ;
SHIN4(GLB,NM) ;
 N N,A
 S GLB1="^"_GLB
 S N="" F  S N=$O(@GLB1@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLB1@(N,N1)) Q:N1=""  D
 ..S N2="" F  S N2=$O(@GLB1@(N,N1,N2)) Q:N2=""  D
 ...S A=$G(^(N2)) I $P(A,"\",NM)=PAROLD S $P(@GLB1@(N,N1,N2),"\",NM)=PARNEW
 Q
 ;
SHIN5(GLB,NM) ;
 N N,A
 S GLB1="^"_GLB
 S N="" F  S N=$O(@GLB1@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLB1@(N,N1)) Q:N1=""  D
 ..S N2="" F  S N2=$O(@GLB1@(N,N1,N2)) Q:N2=""  D
 ...S N3="" F  S N3=$O(@GLB1@(N,N1,N2,N3)) Q:N3=""  D
 ....S A=$G(^(N3)) I $P(A,"\",NM)=PAROLD S $P(@GLB1@(N,N1,N2,N3),"\",NM)=PARNEW
 Q
 ;
MENU ;
 ;1; d ` i v i;
 ;1; ccea hixt cew iepiy;MN1;
 ;1; izveaw micew iepiy;MN2;
 ;1; izveaw micew zwzrd;MN4;
 ;1; micew zwzrd/iiepiy lewehext;MN3;
 Q  ;
 ;
GLDEEP3(GLNM)
 N GL S GL=$$^W4GL(GLNM)
 N N,N1,MAC1,MAC2,PAR,PAROLD,PARNEW,NEW
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D  I '(N#1000)
 .S N1="" F  S N1=$O(@GL@(N,N1)) Q:N1=""  D
 ..S PAR="" F  S PAR=$O(@GL@(N,N1,PAR)) Q:PAR=""  D
 ...I $$NEW(PAR) D  Q
 ....S PARNEW=$G(@GLNEW@(PAR))
 ....S PAROLD=PAR
 ....M @(GL_"(N,N1,PARNEW)")=@(GL_"(N,N1,PAROLD)")
 ....K @(GL_"(N,N1,PAROLD)")
 ...;
 ...I PAR["-" S PAROLD=$P(PAR,"-") D  Q
 ....I $L($G(PAROLD)),$$NEW(PAROLD) D  Q
 .....S PARNEW=$G(@GLNEW@(PAROLD))
 .....S NEW=PARNEW_"-"_$P(PAR,"-",2)
 .....M @(GL_"(N,N1,NEW)")=@(GL_"(N,N1,PAR)")
 .....K @(GL_"(N,N1,PAR)")
 Q
 ;
 ;
GLDEEP4(GLNM,PAROLD,PARNEW)
 N GL S GL=$$^W4GL("P1MVCL")
 N N1,N2,N3,N4
 S N1="" F  S N1=$O(@GL@(N1)) Q:N1=""  D
 .S N2="" F  S N2=$O(@GL@(N1,N2)) Q:N2=""  D
 ..S N3="" F  S N3=$O(@GL@(N1,N2,N3)) Q:N3=""  D
 ...S N4="" F  S N4=$O(@GL@(N1,N2,N3,N4)) Q:N4=""  D
 ....I $D(@GL(N1,N2,N3,N4,PAROLD)) D
 .....M @(GL_"(N1,N2,N3,N4,PARNEW)")=@(GL_"(N1,N2,N3,N4,PAROLD)")
 .....K @(GL_"(N1,N2,N3,N4,PAROLD)")
 Q
 ;
W(TXT,COLOR) ;
 N A
 S A="<div dir="""_$$^%W1DIR_""" style=""text-align:center;"_$$FONTFM^W3CSS
 I $L($G(COLOR)) S A=A_";color:"_COLOR
 S A=A_""">"
 S A=A_"<h3" N PRM S PRM=""
 S A=A_">"
 D 
  .I $E(TXT)="!" S A=A_$E(TXT,2,300) Q
  .I TXT[";" S PRM=$P(TXT,";",2,20)
  .S A=A_$$^%W1DICT($P(TXT,";"),PRM)
 S A=A_"</h3>"
 S A=A_"</div>"
 D TMP S SH=SH+1,@TMP@(SH)=A
 Q
 ;
W1(TXT) ;
 D TMP S SH=SH+1,@TMP@(SH)=TXT
 Q
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
PROT(TXT) ;
 D W("!"_$$H2U^%L1FRM(TXT))
 Q
 ;
NEW(PAR) ;
 I $G(PAR)="" Q 0
 I $D(@GLNEW@(PAR)),'$D(@GLNEW@(PAR,"ER")) Q 1
 Q 0
 ;
LIST ;
 W "<span>"_$$^%W1DICT("MOVINGITEMSPROTOCOL")_"</span>",!
 W "<br>",!
 W "<table id=""List"" border=""1""  width=""40%"" cellspacing=""0"" dir="""_$$^%W1DIR_""" "
 W ">"
  W "<tr>"
   W "<th>"_$$^%W1DICT("DATE")_"</th>"
   W "<th>"_$$^%W1DICT("TIME")_"</th>"
   W "<th>"_$$^%W1DICT("MEPAR")_"</th>"
   W "<th>"_$$^%W1DICT("ADPAR")_"</th>"
   W "<th>"_$$^%W1DICT("SHIFTHOWMUCH")_"</th>"
   W "<th>"_$$^%W1DICT("CLOSEAFTERMOVING")_"</th>"
  W "</tr>",!
  ;
  N GLPROT S GLPROT=$$^W4GL("P1PRNEW")
  S N="" F  S N=$O(@GLPROT@(N),-1) Q:N=""  D
  .S A=$G(^(N))
  .S DAT=$$^%L1DC($P(N,"-"),1)
  .S SHAA=$$T^%L1TIME($P(N,"-",2))
  .D PRS^%L1FRM(A,"MEPAR\ADPAR\SHIFT\NL","\")
  .S NL1=$$^%W1DICT($S(NL:"YES",1:"NO"))
  . 
  .W "<tr onClick=""ClickList('"_N_"')"" style=""cursor:pointer"" >"
  . W "<td>"_DAT_"</td>"
  . W "<td>"_SHAA_"</td>"
  . W "<td>"_MEPAR_"</td>"
  . W "<td>"_ADPAR_"</td>"
  . W "<td>"_SHIFT_"</td>"
  . W "<td>"_NL1_"</td>"
  .W "</tr>",!
 W "</table>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
