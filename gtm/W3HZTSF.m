W3HZTSF(STPAR) ; [ 08.09.26 16:46 ] [ 07.09.26 14:34 ] [ 17.06.26 11:04 ] 
 N (JB,NMB,STPAR,FOCUS,%ARG)
 Q:'$G(JB)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $$^W6 D NOSELECT^%W1JS
 S SHEDIT=0
 S SHID=$G(%ARG("SHID"))
 I $L(SHID) D PUT^%W1PRM("SHID",SHID)
 ;
 D UR
 ;
 I SHID'="" S SHEDIT=$$FINDSH^W3HZORD(SHID)
 ;
 N PRA,EQA,CDA S PRA=0,EQA=0,BOX=0,CDA="",PIZZA=0
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;
 I $$^W4MSD($G(NMB)),'$$^W3MENU S NMB=$$NMB^W3HZMST(JB)
 S NMB=$G(NMB)
 S PRMHNMB=NMB
 D KILL^%W3DEB("W3HZTSF")
 D PUT^%W3DEB("W3HZTSF","JB=JB & STPAR=STPAR & MSD=MSD &NMB=NMB & SHEDIT=SHEDIT")
 ;
 Q:$G(STPAR)=""
 ;
 N I,N2,MH
 N W3HZTSF S W3HZTSF="" D INIT^W3HZTFR
 ;
 S PRT=$P(STPAR,"~",2)
 ;
 ;;S ^AA("W3HZTSF","PRT")=PRT
 Q:PRT=""
 ;
 I $$ISNUM^%L1FRM(PRT) D
 .S PRT=$$SPA^%L1FRM(PRT)
 .I $P(STPAR,"~",3)="" S $P(STPAR,"~",3)=$$SHEM^W3P(PRT)
 .I $P(STPAR,"~",4)="" S $P(STPAR,"~",4)=$$MH^W3P(PRT)
 .D PUT^%W1PRM("STPAR",STPAR)
 ;
 S KOT(3)=$$SHEM^W4P(PRT)_"~"_PRT
CR ;
 I $G(%ARG("FIRST")) D CRTMP(PRT,$$^W3TMPTF)
 ;
 I $G(SHEDIT)!($$LVTXT=1),$G(%ARG("FIRST")) D
 .D SETQN(SHEDIT)
 ;
 I '$G(SHEDIT) D SETFIRST(PRT)
 ;
 K RPL,%ARG("RPL")
 ;
 D VIEW
 W "</div>",!
 Q
 ;
 ;
LVTXT()
 Q $P($G(%ARG("TXT")),"~")
 ;
CDTXT()
 Q $P($G(%ARG("TXT")),"~",2)
 ;
 ;
CRTMP(PRT,GL) ;
 N I,MH,N2,KOT S I=0
 I $G(PRT)="" Q
 D UR
 ;
 K @GL@($$^%W1JB,UR)
 S @GL@($$^%W1JB,UR)=PRT
 ;
 I '$$CSR,$$ISSETPIZZA(PRT) D SET(PRT,1,GL),SBORKA Q  ; -- PIZZA FROM AI
 ;
 I $D(@$$^W4GL("P1EZH")@(PRT)),'$$LVTXT D
 .S @GL@($$^%W1JB,UR,.5)="A~"_$$TV^%W1DICT($$^%W1LNG,"COMMENTS")_"~~1"
 .N IH S N2="" F IH=1:1 S N2=$O(@$$^W4GL("P1EZH")@(PRT,N2)) Q:N2=""  D
 ..S @GL@($$^%W1JB,UR,.5,IH)="H"_N2_"~"_$$HBR^%L1FRM($G(@$$^W4GL("P1CODH")@(N2)),20)_"~~~"
 ;
 ;
 I $D(@$$^W4GL("P1EZT")@(PRT))>9 D  Q
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZT")@(PRT,N2)) Q:N2=""  I N2?1"A"1N.E D
 ..S I=+$G(@$$^W4GL("P1EZT")@(PRT,N2))
 ..N NMSET S NMSET=$$NMSET(N2)
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_NMSET_"~"_$$MHT(PRT,N2)_"~"_$$QN^W3SETA(N2)
 ..D SET(N2,I,GL)
 .D SBORKA
 ;
 I $D(@$$^W4GL("P1EZA")@(PRT))>9 D  Q
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZA")@(PRT,N2)) Q:N2=""  I N2?1"A"1N.E D
 ..S I=+$G(@$$^W4GL("P1EZA")@(PRT,N2))
 ..N NMSET S NMSET=$$NMSET(N2)
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_NMSET_"~"_$$MHT(PRT,N2)_"~"_$$QN^W3SETA(N2)
 ..D SET(N2,I,GL)
 .D SBORKA
 ;
 ;;S ^AA("W3HZTSF-CRTMP","PRT")=PRT
 ;;S ^AA("W3HZTSF-CRTMP","UR")=UR
 ;;S ^AA("W3HZTSF-CRTMP","GL")=GL
 ;
 I $D(@$$^W4GL("P1EZI")@(PRT))>9 D  Q
 .S I=I+1
 .S @GL@($$^%W1JB,UR,I)="A~"_$$TV^%W1DICT($$^%W1LNG,"ADDITIONS")
 .S $P(@GL@($$^%W1JB,UR,I),"~",4)=$P($G(@$$^W4GL("P1EZI")@(PRT)),"\") ;; -- WAS =+ 29/03/22
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZI")@(PRT,N2)) Q:N2=""  D
 ..Q:$$NOHZG(N2)
 ..S MH=+$$MH($G(NMB),N2,PRT)
 ..;
 ..S I=$G(@$$^W4GL("P1EZI")@(PRT,N2)) I I S I=I+1
 ..I 'I S I=$O(@GL@($$^%W1JB,UR,9999),-1)+1
 ..I $D(@GL@($$^%W1JB,UR,I)) S I=$O(@GL@($$^%W1JB,UR,9999),-1)+1
 ..
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_$$NAMEIT(N2)_"~"_$J(MH,2,2)_"~"_$G(@$$^W4GL("QNDEF")@(PRT,N2))
 ..D HR21(N2)
 ;
 I $$P1EZKI(PRT) D  Q
 .S I=I+1
 .N SUG S SUG=+$$SUG^W4P(PRT)
 .S @GL@($$^%W1JB,UR,I)="A~"_$$TV^%W1DICT($$^%W1LNG,"ADDITIONS")
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZKI")@(SUG,N2)) Q:N2=""  D
 ..Q:$$NOHZG(N2)
 ..S I=$G(@$$^W4GL("P1EZKI")@(SUG,N2)) I I S I=I+1
 ..I 'I!$D(@GL@($$^%W1JB,UR,I)) S I=$O(@GL@($$^%W1JB,UR,9999),-1)+1
 ..S MH=+$$MH(+$G(NMB),N2,"G"_SUG)
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_$$NAMEIT(N2)_"~"_$J(MH,2,2)
 ..D HR21(N2)
 ;
 Q
 ;
 ;
RZD(DIV) ;
 I $G(DIV)=4 Q ":"
 Q "|"
 ;
NMSET(NS)
 I $$ENG Q $P($G(@$$^W4GL("P1SETA")@(NS)),"\",4)
 Q $$HBR^%L1FRM($$NM^W3SETA(NS),20)
 ;
NAMEIT(PRT)
 I $$ENG Q $$NAMENG^W3PRTPC(PRT)
 ;;Q $$HBR^%L1FRM($$SHEM^W4P(PRT),20)
 Q $$SHEM^W4P(PRT)
 ;
 ;
SET(N2,I,GL) ;
 N SET S SET=$E(N2,2,6)
 ;
 N N3,I1 S N3="",I1=0 F  S N3=$O(@$$^W4GL("P1SETA")@(SET,N3)) Q:N3=""  D
 .Q:$$NOHZG(N3)
 .N I1 S I1=$G(@$$^W4GL("P1SETA")@(SET,N3))
 .S @GL@($$^%W1JB,UR,I,I1)=N3_"~"_$$NAMEIT(N3)_"~"_$$MHT(PRT,N3)
 .D HR2(N3)
 .I $G(SHEDIT) D ADD(N3)
 Q
 ;
GORD ;
 S GORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
 ;
 ;
SETQN(SHED)
 N GORD,A,CODT,MQN,LV,CD,QN
 D TMPTF3
 D GORD
 ;
 I $$LVTXT=1 D SETQN4(%ARG("TXT")) Q  ; -- !!!
 ;
 N SH,MIN F SH=SHED+1:1 Q:'$D(@GORD@(SH))  S A=$G(^(SH)) Q:$P(A,"~")=0  D
 .S LV=$P(A,"~",1)
 .S CD=$P(A,"~",2)
 .S QN=$P(A,"~",5)
 .
 .I LV=1,CD'["-C" S CODT=CD
 .I LV=2,CD,CD'["-C",$L($G(CODT)) S CD=CODT_"-T"_CD 
 .
 .I QN["*" S QN=$P(QN,"*",2)
 .
 .I CD["-C",'QN S QN=1
 .I CD["-T",'QN S QN=1
 .
 .S QNP=QN ;;N QNP S QNP=$$QNP^W4PIZZA(QN)
 .
 .S MQN(CD)=QN
 ;
 ;;M ^AA("W3HZTSF","MQN")=MQN
 ;
 N I,CDT S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  I I D
 .S CDT=$$CDI(I)
 .I $D(MQN(CDT)) S @TMPTF3@(I,"QN")=MQN(CDT)
 ;
 K MQN
 Q
 ;
 ;
SETQN4(TXT)
 N A,MQN,LV,CD,QN
 N CDPAR S CDPAR=$P(TXT,"~",2)
 N TF3INF S TF3IND=$G(%ARG("TF3IND"))
 N TMPTF3 S TMPTF3=$$BG^W4MAIN("TMPTF")_"3)"
 N TMPTF4 S TMPTF4=$$BG^W4MAIN("TMPTF")_"4)"
 N CDT
 ;
 ;;S ^AA("W3HZTSF-SETQN4","TXT")=TXT
 ;;S ^AA("W3HZTSF-SETQN4","TMPTF3")=TMPTF3
 ;;S ^AA("W3HZTSF-SETQN4","TMPTF4")=TMPTF4
 ;;S ^AA("W3HZTSF-SETQN4","CDPAR")=CDPAR
 ;;M ^AA("W3HZTSF-SETQN4","TMPTF4")=@TMPTF4
 ;
 N SH,MIN,CDT1 S SH=TF3IND
 F  S SH=$O(@TMPTF3@(SH)) Q:SH=""  S A=$G(^(SH)) S CDT=$P(A,"~") Q:CDT'[(CDPAR_"-")  D
 .I CDT["-C" Q
 .I CDT'["-T" Q
 .S CDT1=$P(CDT,"-T",2) Q:CDT1=""
 .S QN=$G(@TMPTF3@(SH,"QN")) Q:QN=""
 .I QN["*" S QN=$P(QN,"*",2)
 .
 .N QNP S QNP=QN S QNP=$$QNP^W4PIZZA(QN)  ; ***
 .
 .I $L($G(PRT)) D  ; ***
 ..N DIV S DIV=$$^W4PIZZA(PRT) Q:'DIV
 ..N J,QNP1 S QNP1="" F J=1:1:DIV S $E(QNP1,J)=$S($E(QNP,J)="+":"+",1:"-")
 ..S QNP=QNP1
 .
 .S MQN(CDT1)=QNP
 ;
 ;;M ^AA("W3HZTSF","MQN4")=MQN
 ;
 N I,CDT S I="" F  S I=$O(@TMPTF4@(I)) Q:'I  I I D
 .S STT=$G(^(I))
 .S CDT=$P(STT,"~") Q:CDT=""
 .I $D(MQN(CDT)) S @TMPTF4@(I,"QN")=MQN(CDT)
 ;
 K MQN
 Q
 ; 
 ;
SETFIRST(PRT)
 I $G(PRT)="" Q
 N GORD,A,MQN,CD,QN
 D TMPTF3
 N MQN,N
 ;
 N NM S NM=$$SHEM^W4P(PRT)
 N PRPZ S PRPZ=0
 I NM["()" S PRPZ=2
 I NM["[]" S PRPZ=4
 ;
 S N="" F  S N=$O(@$$^W4GL("QNDEF")@(PRT,N)) Q:N=""  D
 .I $G(^(N)) D
 ..S MQN(N)=^(N)
 ..I PRPZ S MQN(N)=$TR($J("",PRPZ)," ","+")
 ;
 N I,CDT S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  I I D
 .S CDT=$$CDI(I)
 .I $D(MQN(CDT)) S @TMPTF3@(I,"QN")=MQN(CDT)
 ;
 Q
 ;
 ;
SETST(PRM) ;
 ;;S ^AA("W3HZTSF-SETST","PRM")=PRM
 N SHID
 N SHID S SHID=$P(PRM,"^")
 N ST S ST=$$CNWEB^%L1FRM($P(PRM,"^",2))
 N QN S QN=$P(PRM,"^",3)
 D PUT^%W1PRM("STPAR",ST)
 D SETPARST(QN)
 ;;I SHID'[";" S SHID=SHID_";"_$P(PRM,"^",2)
 Q $$SETGR(SHID)
 ;
SETPARST(PRM) ;
 N ST,CMNT,QN
 S ST=$$GETP^%W1PRM("STPAR")
 ;;S ^AA("W3HZTSF-SETPARST","ST")=ST
 I ST=""!(ST["<UNDEF") Q
 S CMNT=$$CLEAR^%L1FRM($$CNWEB^%L1FRM($P(PRM,";",2)))
 I $$^W6 S CMNT=$$GETP^%W1PRM("CMNTW6") D KILL^%W1PRM("CMNTW6")
 I $$^%W1DIR="RTL",$L(CMNT) S CMNT=$$INVH^%L1FRM(CMNT)
 N HRA,CD S CD=$P(ST,"~",2),HRA=""
 I $L(CD) S HRA=$$SPA^%L1FRM($$HRA^W4P(CD))
 I CMNT="",$L(HRA) S CMNT=HRA
 S QN=$P(PRM,";",1) S:'QN QN=1
 S $P(ST,"~",5)=QN
 N HN S HN=$$^W4HNHSHA(CD,$$NMB^W3HZMST(JB))
 I HN S $P(ST,"~",6)=HN
 S CMNT=$TR(CMNT,"~\","-/")
 ;;S CMNT=$TR(CMNT,"_",$C(10))
 S CMNT=$TR(CMNT,"_"," ")
 S $P(ST,"~",7)=$TR(CMNT,"?","")
 D PUT^%W1PRM("STPAR",ST)
 Q
 ;
NOHZG(N2) ;
 I $$NL^W4PRTVW(N2) Q 1
 I '$D(@$$^W4GL("PAR")@(N2)) Q 1
 I $$NOPAR^W4PRTVW(N2) Q 1
 Q 0
 ;
 ;
MHT(PRT,SUB)
 N MHT
 I $$DELIS^W4PRM Q $$MH^W4P(SUB)  ; -- 29/01/25
 S MHT=$G(@$$^W4GL("MHT")@(PRT,SUB))
 I MHT="" D
 .N NMG S NMG=""
 .I $$DD^W4EZA(PRT) S NMG="P1EZA"
 .I $$DD^W4EZT(PRT) S NMG="P1EZT"
 .I NMG'="" D
 ..N SET S SET="" F  S SET=$O(@$$^W4GL(NMG)@(SET)) Q:SET=""  D
 ...N NSET S NSET=$E(SET,2,10) Q:NSET=""
 ...I $D(@$$^W4GL("P1SETA")@(NSET,SUB)) D
 ....S MHT=$G(@$$^W4GL("MHSET")@(NSET,SUB))
 Q MHT
 ;
 ;
HR2(CODT,PRM)
 I $D(@$$^W4GL("P1EZH")@(CODT)) D  Q
 .N I2 S I2=0
 .N IH,N2 S N2="" F  S N2=$O(@$$^W4GL("P1EZH")@(CODT,N2)) Q:N2=""  D
 ..S I2=I2+1
 ..S @GL@($$^%W1JB,UR,I,I1,I2)=CODT_"-C"_N2_"~"_$$HBR^%L1FRM($G(@$$^W4GL("P1CODH")@(N2)),20)_"~~~"
 ;
 Q
 ;
 ;
HR21(CODT,PRM)
 I $D(@$$^W4GL("P1EZH")@(CODT)) D  Q
 .N IH,N2,I1 S N2="",I1=0
 .F  S N2=$O(@$$^W4GL("P1EZH")@(PRT,N2)) Q:N2=""  D
 ..S I1=I1+1
 ..S @GL@($$^%W1JB,UR,I,I1)=CODT_"-C"_N2_"~"_$$HBR^%L1FRM($G(@$$^W4GL("P1CODH")@(N2)),20)_"~~~"
 Q
 ;
 ;
ADD(CODT)
 I $D(@$$^W4GL("P1EZI")@(CODT)) D  Q
 .N I2 S I2=$O(@GL@($$^%W1JB,UR,I,I1,999),-1)
 .N IH,N2 S N2="" F  S N2=$O(@$$^W4GL("P1EZI")@(CODT,N2)) Q:N2=""  D
 ..S I2=I2+1
 ..S @GL@($$^%W1JB,UR,I,I1,I2)=CODT_"-T"_N2_"~"_$$HBR^%L1FRM($$NAMEIT(N2),20)_"~~~"
 Q
 ;
 ;
LI(STAM) Q $O(@GL@($$^%W1JB,UR,99999),-1)
 ;
 ;
SBORKA ;
 N I S I=0
 N GL0 S GL0=GL_"0" ; -- GL = ^TMPTF
 ;
 K @GL0@($$^%W1JB)
 M @GL0@($$^%W1JB,UR)=@GL@($$^%W1JB,UR)
 K @GL@($$^%W1JB,UR)
 ;
 N N,N1,N2
 ;
 S N="" F  S N=$O(@GL0@($$^%W1JB,UR,N)) Q:N=""  D
 .S I=I+1,@GL@($$^%W1JB,UR,I)=$G(@GL0@($$^%W1JB,UR,N))
 .S N1="" F  S N1=$O(@GL0@($$^%W1JB,UR,N,N1)) Q:N1=""  D
 ..S I=I+1,@GL@($$^%W1JB,UR,I)=$G(@GL0@($$^%W1JB,UR,N,N1))
 ..S N2="" F  S N2=$O(@GL0@($$^%W1JB,UR,N,N1,N2)) Q:N2=""  D
 ...S I=I+1,@GL@($$^%W1JB,UR,I)=$G(@GL0@($$^%W1JB,UR,N,N1,N2))
 ;
 I $D(@GL0@($$^%W1JB,UR))#2 S @GL@($$^%W1JB,UR)=@GL0@($$^%W1JB,UR)
 ;
 K @GL0@($$^%W1JB)
 Q
 ;
 ;
VIEW ;
 D TMPTF3
 ;
 K MTOT,MQ,NEWGR
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""height:98%;width:98%"
 I $$PRM^W3IMG("CLKAVADD")'?.P D
 .N CLRBRD S CLRBRD=$$PRM^W3IMG("CLKAVADD")
 .I CLRBRD?.P S CLRBRD="grey"
 .I $$^%W1DIR="RTL" W ";border-right:1px solid "_CLRBRD Q
 .W ";border-left:1px ridge grey;" Q
 W """"
 W ">",!
 ;
 I $$CSRMOUSE^W4PRM,$$LVTXT D BUT
 ;
 S PIZZA=0 S PIZZA=$$^W4PIZZA(+$G(PRT))
 ;
 I $$^W4SMALL D
 .N W5EDIT
 .S W5EDIT("QN")=$P(STPAR,"~",5)
 .S W5EDIT("CMNT")=$P(STPAR,"~",7)
 .D STR^W5HZPRT(PRT)
 ;
 ;;I PIZZA,'$$^W4DLVNPR(JB) D VWPIZZA(PRT) Q
 I PIZZA D VWPIZZA(PRT) Q; -- 18/03/26
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""99%"" id=""TblAdd"" "
 I $$^W4SMALL W " cellspacing=""20"" "
 D
 .N CLR S CLR=$$FGADD^W3CSS
 .I $$^W4SMALL S CLR="black"
 .W "style=""color:"_CLR
 ;
 W """ border=""0"">",!
 ;
 ;
 D KOT
 ;
 N PRCMT,BGA S BGA=0,PRCMT=0 S SELPAR=0
 ;;S ^AA("W3HZTSF","PRA")=PRA
 ;
 I $$^W4TSF(PRT) S PRA=$$MAX^W4TSF(PRT)
 ;
 N I S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  I I D
 .N VALUE,TXT,TXT1,HRF S TXT=$G(@TMPTF3@(I)) S HRF=0
 .I $$CMT(TXT) Q
 .I $$TSF(TXT) Q
 .S TXT1=$G(@TMPTF3@(I+1)) S HRF=0
 .S VALUE="&nbsp;"
 .;
 .N CDT S CDT=$P($P(TXT,"~"),"-")
 .
 .I '$$GRA(TXT) D  D:$$W6 TRRZD Q  ;
 ..W "<tr id=""trad"_I_""" style=""font-weight:"_$$ADDWEIGHT^W3CSS
 ..I $$^W4SMALL W ";font-size:"_$$^W3FSZ(14)
 ..W """>",!
 ..
 ..D TDNM(I)
 ..
 ..D TDMH
 ..
 ..D TDQN
 ..W "</tr>",!
 .
 .I $$GRA(TXT) D TRGRHD(I,TXT) ; --- START OF GROUP - HEADER
 ;
 D SUBMGR(1)
 ;
 W "</table>",!
 W "<br><br>",!
 W "</div>",!
 ;
 I $D(SCRY) D  K SCRY
 .W "<script>",!
 .W " self.window.scrollTo(100,"_(SCRY*10)_");",!
 .W "</script>",!
 ;
 I $D(MTOT) D  K MTOT
 .D PUT^%W3DEB("W3HZTSF","MTOT=[MTOT")
 .W "<script>",!
 .N N S N="" F  S N=$O(MTOT(N)) Q:N=""  D
 ..W "  SetTot("_N_");",!
 ..W "  ReadOnly('"_MTOT(N)_"');",!
 .W "</script>",!
 ;
 Q
 ;
 ;
TMPTF3 S TMPTF3="^[$$^W3MAIN]TMPTF($$^%W1JB,UR)"
 Q
 ;
 ;
TDNM(I) ;
 W "<td id='idad"_I_"'" ; ------- TD NAIM-YA --------------------
 W " style=""font-size:"_$$^W3FSZ(14)
 I $$1024^W4WDSCR W ";font-weight:bold"
 W """"
 ;
 I $$^W4SMALL W " width=""40%"" "
 ;
 I $G(CDT),'$$USCHK&'$$^W4PIZZA(PRT) D  ; --------------------- SETS
 .N CLR S CLR=$$GETCOLOR("FGADDNM")
 .W " style=""cursor:pointer;color:"_CLR_""" "
 . W " onClick=""qnClickNm("_+BGA_","_+I_",'"_PRA_"','"_EQA_"')""" ;; -- WAS +PRA 29/03/22
 ;
 W ">" ; ------ TD
 
 I '$$^W4SMALL,$G(CDT),$G(@$$^W4GL("L1TIP")@("MTK",CDT,1))'?.P D
 .W " <img src=""w3inf.png"" alt="""" style=""cursor:pointer"" onMouseOver=""OpenDescr('"_CDT_"')"" onMouseOut=""CloseDescr()"" >"
 ;
 I $G(CDT),$$USCHK,'$$^W4PIZZA(PRT) D
 .W "<label id=""lbnm"_I_""" for=""QNADD"_I_""" "
 .W "style=""cursor:pointer"
 .D
 ..I $$1024^W4WDSCR W ";font-weight:bold"
 ..I $$ORDERED(I) W ";color:"_$$GETCOLOR("FGADDNMCH") Q
 ..W ";color:"_$$GETCOLOR("FGADDNM") Q
 .W """>"
 ;
 D
 .N NMT S NMT=$$NM^W3TMPTF(TXT)
 .I $$ENG S NMT=$$VWENG^%L1FRM(NMT)
 .W $$H2U^%L1FRM(NMT) ; --- NAME
 ; 
 I $G(CDT),$$USCHK,'$$^W4PIZZA(PRT) D
 .W "</label>"
 ;
 I $$CMT(TXT1) D  ; --- HEAROT
 .S PRCMT=1
 .W "<br><select id=""sel"_I_""" onChange=""selChange("_I_")"""
 .;;I 'SELPAR W " disabled=""disabled"""
 .I '$$ORDERED(I) W " disabled=""disabled"""
 .W ">",!
 .N I1,CHC S CHC=0
 .;
 .N TXC S TXC=$$TV^%W1DICT($$^%W1LNG,"WITHOUTCOMMENTS")
 .W "<option id=""opt0"" value=""0"">"_$$H2U^%L1FRM(TXC)_"</option>",!
 .S I1=I F  S I1=$O(@TMPTF3@(I1)) Q:'I1  I I1 S TXC=$G(@TMPTF3@(I1)) Q:'$$CMT(TXC)  D
 ..W "<option id=""opt"_I1_""" value="""_TXC_""""
 ..I $$ORDERED(I1) W " selected=""selected""" S CHC=1
 ..W ">",$$H2U^%L1FRM($$NM^W3TMPTF(TXC)),"</option>",!
 .W "</select>",!
 .
 .W "<div id=""tsf"_I_""">",!
 . S I1=I1-1 F  S I1=$O(@TMPTF3@(I1)) Q:'I1  I I1 S TXTT=$G(@TMPTF3@(I1)) Q:'$$TSF(TXTT)  I $G(@TMPTF3@(I1,"QN"))>0 D TSFVW(TXTT,CDT,I)
 .W "</div>",! 
 ;
 I $$TSF(TXT1) D  ; --- TOSAFOT
 .W "<div id=""tsf"_I_""">",!
 . S I1=I F  S I1=$O(@TMPTF3@(I1)) Q:'I1  I I1 S TXTT=$G(@TMPTF3@(I1)) Q:'$$TSF(TXTT)  I $G(@TMPTF3@(I1,"QN"))>0 D TSFVW(TXTT,CDT,I)
 .W "</div>",!
 ;
 W "</td>",!
 Q
 ;
 ;
TDMH ;
 W "<td style=""color:"_$$FGMHADD^W3CSS_""" "
 I $$^W4SMALL!$$W6 W " width=""12%"" "
 W ">"_$$MHVIEW(TXT)_"</td>",! ; --- MAHIR
 Q
 ;
 ;
TDQN ;
 I $$USCHK D TDQNCHK ; --- QUANTITY RADIO & CHKBOX
 ;
 I '$$USCHK D TDQNINP ; --- QUANTITY INPUT BOX -----
 Q
 ;
 ;
USCHK(STAM) ;
 I $$W6 Q 1
 I $G(I),$$MAXGR(I)["." Q 1
 I +$G(PRA)=1,$G(BOX)'>1 Q 1  ; WAS PRA=1
 Q 0
 ;
 ;
TDQNCHK ;
 W "<td align=""center"" >"
 N CHKBOX,CHECKED S CHKBOX=0
 ;
 I EQA=1 W "<input type=""radio"" name=""QNADD"_BGA_""" id=""QNADD"_I_""""
 I EQA'=1 W "<input type=""checkbox"" name=""QNADD"_BGA_""" id=""QNADD"_I_""""
 ;
 S SELPAR=0 
 ;
 I $$ORDERED(I) D
 .W " checked=""checked""" S SELPAR=1 D SIGNFIRST(I)
 ;
 I $$DFLTADD1^W4PRM D
 .I $$NEWGR(BGA),$$NOQNDEF(BGA,PRT),I=(BGA+1),'$G(SHEDIT),EQA=1 D
 ..W " checked=""checked"" " S SELPAR=1 I $$SETTMPTF(I_";"_1)
 .I $$NEWGR(BGA),'$$NOQNDEF(BGA,PRT),$$QNDEF(I,PRT),'$G(SHEDIT) D
 ..W " checked=""checked"" " S SELPAR=1 I $$SETTMPTF(I_";"_1)
 ;
 I EQA=1 W " onClick=""radClick("_BGA_","_I_",'!')"" "
 I EQA'=1 W " onClick=""radClick("_BGA_","_I_",'"_PRA_"','"_EQA_"')"" ";;  -- WAS +PRA 29/03/22
 ;
 I $$^W4SMALL!$$W6 W " style=""display:none"" "
 W " />"
 ;
 I $$^W4SMALL!$$W6 D
 .W "<label for=""QNADD"_I_""" id=""lb"_I_""" "
 .W " style=""cursor:pointer"" "
 .
 .D 
 ..I $$^W4SMALL D  Q
 ...I +EQA'=1 W "class=""bgbtn"" "
 ...I +EQA=1 W "class=""bgradio"" "
 ...W ">"
 ...I SELPAR D
 ....W $$SHOWV^W3CSM(EQA)
 ...I 'SELPAR D
 ....W $$SHOWO^W3CSM
 ..
 ..I $$W6 D  Q
 ...W ">"
 ...N RZ S RZ=30
 ...I 'SELPAR W "<img src=""w4chkboxn.png"" alt="""" height="""_RZ_""" width="""_RZ_""">"
 ...I SELPAR W "<img src=""w4chkboxc.png"" alt="""" height="""_RZ_""" width="""_RZ_""" >"
 .
 .W "</label>",!
 ;
 W "</td>",!
 Q
 ;
 ;
TDQNINP ;
 W "<td align=""center"">"
 N HRFA S HRFA=0
 D  ; +
 .W "<span "
 .W " onClick=""qnClickNm("_+BGA_","_+I_",'"_PRA_"','"_EQA_"')""" ;; -- WAS +PRA
 .N FSZ S FSZ=11 I $$SMALL^W4SMALL S FSZ=16
 .I $$W6 S FSZ=26
 .W " style=""cursor:pointer;font-size:"_$$^W3FSZ(FSZ)
 .W ";color:"_$$FGPLUS^W3CSS_";font-weight:bold"">"
 .W "+"
 .W "&nbsp;"
 .W "</span>"
 
 W "<input type=""text"" name=""QNADD"_BGA_""" id=""QNADD"_I_""""
  I '$$^W4SMALL D
 .  W " style=""background-color:"_$$BGQNADD^W3CSS($$COLOR^W4GETCLR)
 .  I '$$W6 W ";width:22px;"
 .  I $$W6 W ";width:30px;font-weight:bold;font-size:"_$$^W3FSZ(16)
 .  W """ onKeyUp=""OnKeyUp("_I_","_BGA_",'"_PRA_"','"_EQA_"')""" ;; -- WAS +PRA
 .  W " onClick=""QntClick(this,"_I_","_BGA_",'"_PRA_"','"_EQA_"')""" ;; -- WAS +PRA
 I $$^W4SMALL D
 . W " readonly=""readonly"" "
 . W " onClick=""qnClickNm("_+BGA_","_+I_",'"_PRA_"','"_EQA_"')""" ;; -- WAS +PRA
 . W " style=""font-size:"_$$^W3FSZ(14)
 . W """ "
 W " size=""2"" maxlength=""2"" "
   D VL(I,PRA,BGA,PRT)
 W " />"
 
 D  ; -
 .W "<span "
 .W " onClick=""qnMin("_+I_","_BGA_",'"_PRA_"','"_EQA_"')""" ;; -- WAS +PRA
 .N FSZ S FSZ=16 I $$SMALL^W4SMALL S FSZ=22
 .I $$W6 S FSZ=40
 .W " style=""cursor:pointer;font-size:"_$$^W3FSZ(FSZ)
 .W ";color:"_$$FGMIN^W3CSS_";font-weight:bold"">"
 .W "&nbsp;-</span>" S HRFA=0
 
 W "</td>",! ; ----------- END QUANTITY INPUT BOX --------------
 Q  ;
 ;
 ;
TRGRHD(I,TXT) ;
 N BGAO
 I $G(BGA) D SUBMGR(0)
 S BGAO=$G(BGA)
 N PRA0 S PRA0=$$PR^W3TMPTF($G(@TMPTF3@(I)))
 S PRA=PRA0 ;;  WAS +PRA0 -- 29/03/22
 ;
 S BGA=I,EQA=$$EQ^W3TMPTF($G(@TMPTF3@(I))),SELPAR=0
 ;
 S BOX=$$BOX^W3TMPTF($G(@TMPTF3@(I))) ; -- QN
 ;
 I '$$CSR D
 .W "<tr><td><a name=""B"_BGA_"""></a></td></tr>",!
 .
 .W "<tr id=""trai"_I_""" name=""trai"" >",!
 .W " <td id='idai"_I_"' abbr='"_PRA0_"' class='hdai' colspan=3>" ;--- GROUP HEADER
 .I BGAO W "<a name=""G"_$G(BGAO)_""" id=""G"_$G(BGAO)_""">"
 .W:I>2 "<br>" W $$H2U^%L1FRM($$NM^W3TMPTF(TXT))_" &nbsp;"
 .
 .N TX S TX=""
 .
 .I $G(PRA),EQA=1 D
 ..I PRA>1 S TX=$$^W3MSG("QNEXACTLY~"_PRA) Q
 ..S TX=""
 .
 .I $G(PRA),EQA=2 D
 ..S TX=$$^W3MSG("QNMIN~"_PRA)
 .
 .I $G(PRA),'EQA D
 ..I PRA S TX=$$^W3MSG("QNMAX~"_PRA) Q
 ..S TX=""
 .
 .W "<span style=""color:"_$$FGMAXADD^W3CSS_";font-size:"_$$^W3FSZ(9)_""">"_TX_"</span>",!
 .I $G(PIZZA) D
 ..W "<br>"
 ..S TX=$S($$^W4PIZZA(PRT)=4:$$^%W1DICT("PIZZAPRICE24"),$$^W4PIZZA(PRT)=2:$$^%W1DICT("PIZZAPRICE22"),1:"")
 ..W "<span style=""color:"_$$FGMAXADD^W3CSS_";font-size:"_$$^W3FSZ(9)_""">"_TX_"</span>",!
 .W "</td>",!
 .W "</tr>",!
 Q
 ;
 ;
SUBMGR(PRZ) ;
 W "<tr id=""trend"_BGA_""">",!
 W "<td>&nbsp;</td></tr>",!
 ;
 ;;S ^AA("W3HZTSF-SUBMGR","PRZ")=PRZ
 ;;S ^AA("W3HZTSF-SUBMGR","LVTXT")=$$LVTXT
 ;
 I $G(PRA)>1,'$G(PIZZA) D
 .W "<tr id=""trtot"_BGA_""">",!
 .W "<td style=""font-size:"_$$^W3FSZ_";color:"_$$FGTOTADD^W3CSS_""" >"
 .W $$^%W1DICT("ITEMSTOT")_"</td><td>&nbsp;</td>"
 .W "<td><input type=""text"" style=""width:"_$$KF^W3CSM(90)_"px;font-size:"_$$^W3FSZ_";color:red"""
 . W " name=""totgr"_BGA_""" id=""totgrid"_BGA_""" />"
 .S MTOT(BGA)="totgrid"_BGA
 .W "</td></tr>",!
 W !
 D
 .I $$CSRMOUSE^W4PRM,$$LVTXT W "<tr>" D TRBUT1 W "</tr>",! Q
 .I $G(PRZ),'$$CSR D TRBUT ; -- LAST BUTTON
 Q
 ;
 ;
TRRZD ;
 W "<tr>"
  W "<td colspan=""4"">"
   W "<hr style=""border:dotted 1px grey"">",!
  W "</td>"
 W "</tr>",!
 Q
 ;
 ;
TRBUT ;
 W "<tr id=""trbut"_BGA_""">"
 ;
 I '$$^W4SMALL,'$$^W6 D TRBUT1
 ;
 I $$^W4SMALL D
 .W "<td>",!
 .W " <input type=""button"" id=""Back"" "
 .W "  class=""btnsmall"" style=""color:red"" "
 .
 .I '$G(SHEDIT) D
 ..W "  onClick=""Back2Menu()"" "
 ..W "  value="""_$$^%W1DICT("BACK2MENU")_""" "
 .
 .I $G(SHEDIT) D
 ..W "  onClick=""ShowSmallOrd()"" "
 ..W "  value="""_$$^%W1DICT("CANCELCHANGES")_""" "
 .W " />",!
 .W "</td>",!
 .W "<td colspan=""2"">",!
 .W " <input type=""button"" id=""Submit"" "
 .W "  class=""btnsmall"" style=""color:green"" "
 .I '$G(SHEDIT) W "  value="""_$$^%W1DICT("ORDERIT")_""" "
 .I $G(SHEDIT) W "  value="""_$$^%W1DICT("SUBMITCHANGES")_""" "
 .W "onClick=""Submit()"" />",!
 .W "</td>"
 ;
 W "</tr>",!
 Q
 ;
 ;
TRBUT1 ;
 W " <td align=""center"">",!
 D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDBACK"),"Submit()","color:green;font-weight:bold",",,,160px")
 W "</td>"
 W " <td align=""center"">",!
 D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red;font-weight:bold",",,,100px")
 W "</td>"
 Q
 ;
 ;
VWPIZZA(PRT) ;
 N BGA,PRA S BGA=1,PRA=$$MAX^W4TSF(PRT)
 N VRM S VRM=$$^W4MAIN("VRMADD") K @VRM
 N RZ S RZ=10
 I $$W6 S RZ=22
 I $$ONECOL S RZ=99
 ;
 I $$IMBLI(PRT) D
 .N NV,TX,A,NM,K
 .S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  I I D
 ..S A=$G(^(I))
 ..S NM=$P(A,"~",2) 
 ..S NV=$S($$BLI(NM):2,1:1)
 ..I $$ONECOL S NV=1
 ..S @VRM@(NV,I)=$G(@TMPTF3@(I))
 ;
 I '$$IMBLI(PRT) D
 .N NV,TX,A,NM,K
 .S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  I I D
 ..S NV=$S(I'>RZ:1,1:2)
 ..I $$ONECOL S NV=1
 ..S @VRM@(NV,I)=$G(@TMPTF3@(I))
 ;
 W "<table id=""TblAdd"" width=""99%"" dir="""_$$^%W1DIR_""" >",!
  D KOT
  ;
  N WD S WD=50 I $$ONECOL S WD=100
  W "<tr>"
   W "<td width="""_WD_"%"">"
    D TBLPIZZA(1)
   W "</td>",!
   I '$$ONECOL D
   .W "<td>"
   . D TBLPIZZA(2)
   .W "</td>"
  W "</tr>",!
 ;
 W "</table>",!
 ;
 I $$CSRMOUSE^W4PRM,$$LVTXT D BUT
 Q
 ;
 ;
TSFVW(TXTT,CDT,I) ;
 W "<br><span style=""cursor:pointer;color:green;font-size:"_$$^W3FSZ(11)_""" "
 W $$^W4TOUCH_"=ShowTsf('"_CDT_"','"_I_"')"
 W ">",$$H2U^%L1FRM($$NM^W3TMPTF(TXTT))
 W "</span>",!
 Q
 ;
ONECOL(STAM)
 I $G(%ARG("OPWIN"))="PZ" Q 1
 I $$W6 Q 1
 Q 0
 ;
 ;
TBLPIZZA(IND) ;
 N HG S HG=$$^W4KF(600)
 I $$W6 S HG="98%"
 N WD S WD=45
 ;;S ^AA("TBLPIZZA","IND")=IND
 ;;S ^AA("TBLPIZZA","PRT")=$G(PRT)
 I $$ONECOL S WD=98
 S TOP=50 ;; I $$W6 S TOP=50
 I $$LVTXT=1 S TOP=100
 ;
 I '$$ONECOL W "<div style=""position:absolute;top:"_TOP_";height:"_HG_"px;width:"_WD_"%;overflow:auto"">"
 W "<table id=""TblAdd"_IND_""" width=""99%"" dir="""_$$^%W1DIR_""" >",!
 ;
 F  S I=$O(@VRM@(IND,I)) Q:'I  I I D
 .N TXT S TXT=$G(@VRM@(IND,I))
 .N CDT S CDT=$P($P(TXT,"~"),"-")
 .I $$GRA(TXT)!$$CMT(TXT) Q
 .
 .W "<tr "
 .I $$^W4TABLET=2 W "height="""_$$^W4KF(40)_""" "
 .W " >" D  W "</tr>",!
 ..S COLOR="color:"_$$GETCOLOR("FGADDNM")
 ..I $$QNPZ(I) S COLOR="color:"_$$GETCOLOR("FGADDNMCH")
 ..W " <td id='idad"_I_"' style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;"_COLOR
 .. I $$^W4TABLET=2 W ";width:35%"
 ..W """ " ; ------- TD NAIM-YA --------------------
 ..W ">"
 .. W $$H2U^%L1FRM($$NM^W3TMPTF(TXT)) ; --- NAME
 ..W " </td>" 
 ..
 ..W "<td style=""color:"_$$FGMHADD^W3CSS_""" "
 ..I $$^W4SMALL W " width=""12%"" "
 ..I $$^W4TABLET=2 W " width=""25%"" "
 ..W ">"_$$MHVIEW(TXT)_"</td>",! ; --- MAHIR
 ..
 ..D SHOWPIZZA(I,BGA,PRA,$$^W4PIZZA(PRT))
 ;
 I $$^W4TABLET=1 F JJ=1:1:5 D
 .W "<tr><td>&nbsp;</td></tr>",!
 ;
 W "</table>",! 
 I '$$ONECOL W "</div>",!
 Q
 ;
 ;
IMBLI(PRT)
 Q $$IMBLI^W3PTSIDK(PRT)
 ;
BLI(NM) ;
 I $E(NM,$L(NM)-3,$L(NM))=" ila" Q 1  
 Q 0
 ;
 ;
VL(I,PRA,BGA,PRT)
 D TMPTF3
 I '$D(@TMPTF3@(I)) Q
 N CD S CD=$$CD^W3TMPTF(@TMPTF3@(I))
 ;
 I $$NEWGR(BGA) S NEWGR(BGA)=""
 N QNDEF S QNDEF=$$QNDEF(I,PRT)
 ;
 I $D(PRT),$D(NEWGR(BGA)),CD,QNDEF,$G(PRA)>1 D  Q
 .I $$SETTMPTF(I_";"_QNDEF)
 .W " value="""_QNDEF_""""
 ;
 I $$ORDERED(I) D
 .N VL S VL=$$QN(I)
 .D
 ..W " value="""_VL_""""
 ..S MQ("QNADD"_I)=VL
 ..S MQ("QNADD"_I,"PRA")=PRA ;; -- WAS +PRA
 Q
 ;
QNDEF(I,PRT) ;
 I '$G(PRT) Q ""
 N CD S CD=$$CD^W3TMPTF($G(@TMPTF3@(I))) I 'CD Q ""
 N A S A=$$^W4QNDEF(PRT,CD)
 I A Q +A
 Q ""
 ;
MH(NMB,COD,MAIN) ;
 Q $$MH^W4HZTSF(NMB,COD,$G(MAIN))
 ;
 N PRMHNMB,ZMANK
 S PRMHNMB=NMB S MH=$J($$MH^W4P(COD),2,2)
 Q MH
 ;
MHVIEW(TXT) ;
 ;;S ^AA("W3HZTSF",TXT)=""
 N MH S MH=$$MH^W3TMPTF(TXT)
 I $$GETP^%W1PRM("LMAM") S MH=$J(MH*100/(100+$$GETP^%W1PRM("AHMAM")),2,2)
 I '$$W6,MH,$G(PRT),$$SHEM^W4P(PRT)["()" S MH=$J(MH*2,2,2)_" ("_MH_")"
 I 'MH,$$NOMHTSF^W3PRM S MH="&nbsp;"
 Q MH
 ;
ORDERED(I1)
 N A
 S A=$G(@$$^W3TMPTF@($$^%W1JB,UR,I1,"QN"))
 I A Q 1
 I A["+" Q 1
 Q 0
 ;
NOOD(I1)
 I $$TOTGR(I1)'<$$MAXGR(I1) Q 1
 Q 0
 ;
PIZZA(PRT) ;
 I '$D(^W1DICT("PIZZA",$$^%W1LNG)) Q 0
 N SHEM S SHEM=$$SHEM^W4P(PRT)
 I SHEM["()"!(SHEM["[]") Q 1
 I $$SUG1^W4P(PRT)[^W1DICT("PIZZA",$$^%W1LNG) Q 1
 Q 0
 ;
SETPIZZA(PRM) ;
 ;;S ^AA("W3HZTSF-SETPIZZA","PRM")=PRM
 N PRZ,PRUR,LN,NOM,ST,DIV,ST
 S PRZ=$P(PRM,";",2)
 S DIV=$P(PRM,";",3)
 S PRUR=$P(PRM,";",4)
 ; 
 S PRM=$P(PRM,";")
 S LN=+$P(PRM,"pizza",2)
 S NOM=+$P(PRM,"img",2)
 ;
 N TMPTF3 D TMPTF3
 D UR
 ;
 S ST=$G(@TMPTF3@(LN,"QN"))
 I ST[$$RZD(DIV) S ST=$P(ST,$$RZD(DIV),2)
 ;
 I NOM'>DIV S $E(ST,NOM)=$S(PRZ="c":"-",1:"+")
 ;
 I NOM>DIV,PRZ="" S ST=$TR($J("",DIV)," ","+")
 I NOM>DIV,PRZ="c" S ST=$TR($J("",DIV)," ","-")
 ;
 S ST=ST_$J("",DIV-$L(ST))
 S ST=$TR(ST," ","-")
 ;;S ^AA("W3HZTSF-SETPIZZA","LN")=LN
 ;;S ^AA("W3HZTSF-SETPIZZA","STQN")=ST
 ;;S ^AA("W3HZTSF-SETPIZZA","TMPTF3")=TMPTF3
 ;;S ^AA("W3HZTSF-SETPIZZA","UR")=UR
 N J,K S K=0 F J=1:1:$L(ST) I $E(ST,J)="+" S K=K+1
 S ST=K_$$RZD(DIV)_ST
 S @TMPTF3@(LN,"QN")=ST
 Q $$QNPIZZA(ST)
 ;
 ;
QNPIZZA(QN) ;
 N QNPIZZA S QNPIZZA=0
 N J F J=1:1:4 I $E(QN,J)="+" S QNPIZZA=QNPIZZA+1
 Q QNPIZZA
 ;
QNPZ(LN) ;
 N UR S UR=3
 I '$G(LN) Q 0
 D TMPTF3
 N QN S QN=$G(@TMPTF3@(LN,"QN"))
 N QN1 S QN1=0
 N J F J=1:1:$L(QN) I $E(QN,J)="+" S QN1=QN1+1
 Q QN1
 ;
PIZZATOOMUCH(PRM) ;
 N BG S BG=$P(PRM,";")
 N MAX S MAX=$P(PRM,";",2) I 'MAX Q 0
 N IDTD S IDTD=$P(PRM,";",3)
 N LN S LN=+$P(IDTD,"pizza",2)
 I $$TOTGR(LN)>MAX Q 1
 I '$$QN3(LN),$$TOTGR(LN)'<MAX Q 1
 Q 0
 ;
P1EZI(COD)
 I $D(@$$^W4GL("P1EZI")@(COD))>9 Q 1
 Q 0
 ;
P1EZKI(COD) ;
 Q $$^W3EZKI(COD)
 ;
 ;
P1EZKIG(COD) ;
 Q $$G^W3EZKI(COD)
 ;
 ;
SETTMPTF(PRM) ;
 N I,MAX,VL,ONE,BG,END,CD,UR
 S I=$P(PRM,";")
 S VL=$P(PRM,";",2)
 S UR=$P(PRM,";",3)
 S PRUR=0 I UR S PRUR=UR
 ;
 D TMPTF3
 ;
 S CD=$$CDI(I)
 S MAX=$$MAXGR(I)
 S TOT=$$TOTGR(I)
 S BG=$$GETBG(I)
 S END=$$GETEND(I)
 ;;W "CD="_CD_" BG="_BG_" END="_END_"  I="_I_" MAX="_MAX_" TOT="_TOT,! ;
 ;
 I 'VL D  Q 1
 .K @TMPTF3@(I,"QN")
 .N I2 S I2=I
 .F  S I2=$O(@TMPTF3@(I2)) Q:I2=""  Q:$$CDI(I2)'["-T"&($$CDI(I2)'["-C")  D
 ..K @TMPTF3@(I2,"QN")
 ;
 I CD["-C" D  Q 1; -- ???
 .S @TMPTF3@(I,"QN")=VL ; -- 12.03.26
 .N I1 F I1=I-1:-1:1 Q:$$CDI(I1)'["-C"
 .N I2 F I2=I1+1:1 Q:$$CDI(I2)'["-C"  D
 ..I I2'=I K @TMPTF3@(I2,"QN")
 ;
 I MAX["1!"!(MAX["1=") D  Q 1
 .N N S N=BG-1 F  S N=$O(@TMPTF3@(N)) Q:N=""  Q:N>END  D
 ..I N=I,VL S @TMPTF3@(N,"QN")=1 D SIGNFIRST(N) Q
 ..I $$CDI(N)["-C" Q
 ..I N=I&'VL!(N'=I&VL) D
 ...S @TMPTF3@(N,"QN")=0
 ...D CLRCMT(N)
 ;
 ;
 I MAX,MAX'["^",MAX'[">",TOT+VL-$P(TOT,";",2)>MAX Q -1
 ;
 S @TMPTF3@(I,"QN")=VL
 ;
 ;;I 'VL D CLRCMT(I)
 I VL D SIGNFIRST(I)
 Q 1
 ;
CDI(I) ;
 D UR
 D TMPTF3
 Q $P($G(@TMPTF3@(I)),"~")
 ;
CDCI(I)
 N CD S CD=$$CDI(I)
 I CD["-C" Q 1
 Q 0
 ;
CDHI(I)
 N CD S CD=$$CDI(I)
 I CD["-H" Q 1
 Q 0
 ;
CDAI(I)
 N CD S CD=$$CDI(I)
 I $E(CD)="A" Q 1
 Q 0
 ;
CLRCMT(N) ;
 D UR
 N N1 S N1=$O(@TMPTF3@(N)) Q:'N1
 N CD S CD=$$CDI(N)
 I $$CDI(N1)[(CD_"-C") D
 .K @TMPTF3@(N1,"QN")
 .F  S N1=$O(@TMPTF3@(N1)) Q:N1=""  Q:$$CDI(N1)'["-C"  K @TMPTF3@(N1,"QN")
 .F  S N1=$O(@TMPTF3@(N1)) Q:N1=""  Q:$$CDI(N1)'["-T"  K @TMPTF3@(N1,"QN")
 Q
 ;
SIGNFIRST(N)
 D UR
 N N1 S N1=$O(@TMPTF3@(N)) Q:'N1
 N CD S CD=$$CDI(N)
 I $$CDI(N1)[(CD_"-C") D
 .N NEWC S NEWC=1
 .N IC,N2 S N2=N F IC=1:1 S N2=$O(@TMPTF3@(N2)) Q:N2=""  Q:$$CDI(N2)'["-C"  D
 ..I $G(@TMPTF3@(N2,"QN")) S NEWC=0
 .;;I NEWC S @TMPTF3@(N1,"QN")=1; ***
 Q
 ;
GETBG(I)
 N UR D UR
 N BG S BG=1
 D TMPTF3
 N N S N=I I $G(@TMPTF3@(N))?1"A"1N.E Q (N+1)
 F  S N=$O(@TMPTF3@(N),-1) Q:N=""  I $G(^(N))?1"A"1N.E Q
 I N S BG=N+1
 Q BG
 ;
GETEND(I)
 N UR D UR
 N END,NO
 N N S N=I
 D TMPTF3
 I $G(@TMPTF3@(N))?1"A"1N.E S N=N+1
 F  S:N NO=N S N=$O(@TMPTF3@(N)) Q:N=""  I $G(^(N))?1"A"1N.E Q
 S END=NO
 Q END
 ;
TOTGR(I)
 N UR D UR
 N BG,END
 D TMPTF3
 S BG=$$GETBG(I)
 S END=$$GETEND(I)
 N N,TOT S N=BG-1,TOT=0
 ;;W "BG="+BG+" END="_END,!
 F  S N=$O(@TMPTF3@(N)) Q:N=""  Q:N>END  I N?."-"1N.E D
 .N CD S CD=$$CDI(N) Q:CD["-"
 .S TOT=TOT+$$QN3(N)
 Q TOT_";"_$$QN3(I)
 ;
MAXGR(I)
 D UR
 N BG S BG=$$GETBG(I)
 D TMPTF3
 I $G(BG)<1 Q 9999
 Q $P($G(@TMPTF3@(BG-1)),"~",4)
 ;
STADD0(PRM)
 N SHED,TXT
 S SHED=$P(PRM,";")
 S TXT=$P(PRM,";",2,20)
 N NM,CMNT
 S NM=$P(TXT,"~",3)
 S CMNT=$P(TXT,"~",7)
 S NM=$$CNWEB^%L1FRM(NM)
 S CMNT=$$CNWEB^%L1FRM(CMNT)
 S NM=$$INVH^%L1FRM(NM)
 S CMNT=$$INVH^%L1FRM(CMNT)
 S $P(TXT,"~",3)=NM
 S $P(TXT,"~",7)=CMNT
 D PUT^%W1PRM("STPAR",TXT)
 Q $$SETGR(SHED)
 ;
 ;
SETGR(PRM); --- AFTER SUBMIT
 ;;S ^AA("W3HZTSF-SETGR","PRM")=PRM
 I PRM?1"LV0".E G SETGR1
 ;
 N TXT S TXT=$P(PRM,";")
 N LVTXT S LVTXT=$P(TXT,"~",1)
 ;
 S PRM=$P(PRM,";",2,200)
 I LVTXT G SETGR4
 ;
SETGR1 N LISTIT S LISTIT=$P(PRM,";",2)
 S PRM=$P(PRM,";")
 ;;S ^AA("W3HZTSF-SETGR","PRM1")=PRM
 ;
 N GORD D GORD,UR ; -- !!!
 ;
 N I,LI
 S LI=$O(@GORD@(9999),-1)
 N STPAR S STPAR=$$GET^%W1PRM("STPAR")
 ;
 I $$EDIT(PRM) D  I LI<1 Q -1  ; -- EDIT
 .S LI=$$FINDSH^W3HZORD(PRM)
 ;
 ;;S ^AA("W3HZTSF-SETGR","STPAR")=STPAR
 I STPAR'?1"0~"1N.E Q -2
 ;
 N CDPAR S CDPAR=$P(STPAR,"~",2)
 I CDPAR="" Q -2.5
 S CM0=$P(STPAR,"~",5)
 I 'CM0 S CM0=1
 ;
 D TMPTF3
 ;
 N OK S OK=0
 S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  I I D  Q:OK
 .I $$ORDERED(I) S OK=1
 ;
 I 'OK,$D(@$$^W4GL("P1EZA")@(CDPAR))>9 Q -3; --- LO NIVHERU TOSAFOT
 I 'OK,$D(@$$^W4GL("P1EZT")@(CDPAR))>9,'$$NOADD^W3PRM Q -3
 ;
 ;;S ^AA("W3HZTSF-SETGR","LISTIT")=LISTIT
 I LISTIT G GRADD
 ;
 ;;S ^AA("W3HZTSF-SETGR","EDIT")=$$EDIT(PRM)
 ;;S ^AA("W3HZTSF-SETGR","LI")=LI
 ;
 I $$EDIT(PRM) D  ;-- EDIT
 .D DELROW^W3HZORD(PRM)
 .N ST S ST=STPAR S $P(STPAR,"~",5)=CM0
 .D ADD^%L1GSEQ(GORD,LI,ST,1)
 .
 ;
 D
 .N CMNT S CMNT=$P(STPAR,"~",7)
 .
 .I CMNT'["[",$$GET^%W1PRM("CHECKER") D
 ..N LK S LK=$$GET^%W1PRM("CODE") Q:LK=""
 ..S CMNT=CMNT_"["_$$H2U^%L1FRM($$SHORT^W3L(LK))_"]"
 .
 .I '$L(PRM) D
 ..S @GORD@(LI+1)=$P(STPAR,"~",1,4)_"~"_CM0_"~"_$P(STPAR,"~",6)_"~"_CMNT_"~"_$P(STPAR,"~",8,9)
 ;
 ;;M ^AA("W3HZTSF-SETGR","TMPORD")=@GORD
GRADD ;
 N CDPAR S CDPAR=$$SPA^%L1FRM($P(STPAR,"~",2))
 N MXHINAM S MXHINAM=$$ADDSFREE^W4HZTSF(CDPAR)
 ;
 N I,STT,QN,K,LV S K=0
 S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  I I S STT=$G(^(I)) D
 .S QN=$G(^(I,"QN")) I '$$ORDERED(I) Q
 .
 .I QN["+" D
 ..S:QN["|" QN=$P(QN,"|",2)
 ..S:QN[":" QN=$P(QN,":",2)
 ..N CM,I S CM=0 F I=1:1:$L(QN) I $E(QN,I)="+" S CM=CM+1
 ..S QN=CM_"|"_QN
 .
 .S LV=1 I $G(LISTIT) S LV=0
 .S K=K+1
 .I K'>$G(MXHINAM) S $P(STT,"~",3)=0
 .
 .N CDT S CDT=$P(STT,"~") 
 .
 .I CDT["-T" D
 ..S LV=2
 ..S $P(STT,"~")=$P(CDT,"-T",2)
 .
 .N ST S ST=LV_"~"_STT
 .S $P(ST,"~",5)=$S(CM0>1:CM0_"*"_QN,1:QN)
 .
 .;;I $G(PRM)="" D  Q
 .I '$$EDIT(PRM) D  Q
 ..S @GORD@($O(@GORD@(99999),-1)+1)=ST
 .
 .D ADD^%L1GSEQ(GORD,LI+K,ST,1)
 Q 1
 ;
 ;
SETGR4 ; 
 N CDPAR S CDPAR=$P(TXT,"~",2)
 N TF3INF S TF3IND=$P(TXT,"~",3)
 N LISTIT S LISTIT=$P(PRM,";",2)
 S PRM=$P(PRM,";")
 ;
 ;;S ^AA("W3HZTSF-SETGR4","LISTIT")=LISTIT
 ;;S ^AA("W3HZTSF-SETGR4","PRM")=PRM
 ;
 I CDPAR="" Q -2.5
 ;
 N TMPTF3,TMPTF4
 S TMPTF3=$$BG^W4MAIN("TMPTF")_"3)"
 S TMPTF4=$$BG^W4MAIN("TMPTF")_"4)"
 ;
 ;;S ^AA("W3HZTSF-SETGR4","TMPTF3")=TMPTF3
 ;;S ^AA("W3HZTSF-SETGR4","TMPTF4")=TMPTF4
 ;;S ^AA("W3HZTSF-SETGR4","CDPAR")=CDPAR
 ;;S ^AA("W3HZTSF-SETGR4","LISTIT")=LISTIT
 ;;S ^AA("W3HZTSF-SETGR4","PRM2")=PRM
 ;;M ^AA("W3HZTSF-SETGR4","TMPTF4")=@TMPTF4
 ;
 ;
 I LISTIT G GRADD4
 ;
 ;;S ^AA("W3HZTSF-SETGR4","EDIT")=$$EDIT(PRM)
 ;
GRADD4 ;
 N MXHINAM S MXHINAM=$$ADDSFREE^W4HZTSF(CDPAR)
 ;
 N I,LI,STT S I=TF3IND,LI=I
 ;
 F  S I=$O(@TMPTF3@(I)) Q:'I  S STT=$G(^(I)) D
 .N CDT S CDT=$P(STT,"~")
 .I CDT[(CDPAR_"-T") K @TMPTF3@(I)
 ;
 S I=TF3IND
 F  S I=$O(@TMPTF3@(I)) Q:'I  S STT=$G(^(I)) Q:$P(STT,"~")'[(CDPAR_"-C")  S LI=LI+1
 ;
 ;;S ^AA("W3HZTSF-SETGR4","LI0")=LI
 ;
 N QN,K,LV S K=0
 ;
 S I="" F  S I=$O(@TMPTF4@(I)) Q:'I  I I S STT=$G(^(I)) D
 .S CDT=$P(STT,"~")
 .S QN=$G(^(I,"QN")) I QN=""!(QN=0) Q
 .
 .I QN["+" D
 ..S:QN["|" QN=$P(QN,"|",2)
 ..S:QN[":" QN=$P(QN,":",2)
 ..N CM,I S CM=0 F I=1:1:$L(QN) I $E(QN,I)="+" S CM=CM+1
 ..S QN=CM_$S($L(QN)<3:"|",1:":")_QN
 .
 .S K=K+1
 .I K'>$G(MXHINAM) S $P(STT,"~",3)=0
 .N ST S ST=STT
 .S $P(ST,"~")=CDPAR_"-T"_CDT
 .
 .S LI=LI+1
 .D ADD^%L1GSEQ(TMPTF3,LI,ST,1)
 .S @TMPTF3@(LI,"QN")=QN
 ;
 Q 1
 ;
 ;
EDIT(PRM) ;
 I $E($G(PRM),1,3)="LV0" Q 1
 Q 0
 ;
NEWGR(BGA) ;
 N II,OK S OK=1
 D TMPTF3
 F II=BGA+1:1 Q:'$D(@TMPTF3@(II))  Q:$$GRA($G(@TMPTF3@(II)))  D  Q:'OK
 .I $$ORDERED(II) S OK=0 Q
 Q OK
 ;
NOQNDEF(BGA,PRT)
 N II,OK S OK=1
 I '$D(PRT) Q 1
 S II=BGA
 F  S II=$O(@$$^W3TMPTF@($$^%W1JB,UR,II)) Q:II=""  Q:$$GRA($G(@$$^W3TMPTF@($$^%W1JB,UR,II)))  D  Q:'OK
 .N CD S CD=$P($G(@$$^W3TMPTF@($$^%W1JB,UR,II)),"~") Q:CD=""
 .I $G(@$$^W4GL("QNDEF")@(PRT,CD)) S OK=0
 Q OK
 ;
GRA(TXT) I $E(TXT)="A" Q 1
 Q 0
 ;
CMT(TXT) I $P(TXT,"~")["-C" Q 1
 Q 0
 ;
CMTY(TXT,I) I '$$CMT(TXT) Q 0
 N NN S NN=I-1
 F  S NN=$O(@$$^W3TMPTF@($$^%W1JB,UR,I),-1) Q:NN=""  Q:'$$CMT(@$$^W3TMPTF@($$^%W1JB,UR,I))
 I NN="" Q 0
 I '$D(@$$^W3TMPTF@($$^%W1JB,UR,I,1)) Q 0
 Q 1
 ;
ADDS(CD) ;
 I $G(CD)="" Q 0
 I $$P1EZI(CD)!$$P1EZKI(CD) Q 1
 Q 0
 ;
TSF(TXT) I $P(TXT,"~")["-T" Q 1
 Q 0
 ;
TMPTFI(I) Q "^[$$^W3MAIN]TMPTF($$^%W1JB,UR,"_I_")"
 ;
QN3(I) ;
 N QN3 S QN3=$$QN(I)
 I $$CDCI(I)!$$CDHI(I)!$$CDAI(I) Q 0
 I QN3 Q QN3
 N K,J S K=0
 I QN3["+" Q 1
 Q 0
 ;
QN(I) ;
 N UR D UR
 N TMPTF3
 D TMPTF3
 Q $G(@TMPTF3@(I,"QN"))
 ;
CSR(STAM) ;
 I $G(%ARG("CSR")) Q 1
 I $$PAPJ^W4PRM Q 1
 I $$GETP^%W1PRM("ELPOS")=1,'$$^W4DLVNPR(JB),$$^W4DLVCSR'=2 Q 1
 Q 0
 ;
CLRQN(QN) ;
 S QN=$Q(QN)
 I QN[":" Q $P(QN,":",2)
 Q QN
 ;
ISSETPIZZA(STPAR) ;
 Q $$^W4SETPIZ(STPAR)
 ;
 ;
SHOWPIZZA(I,BGA,PRA,DIV)
 N PRT,UR,QNPIZZA
 D UR
 ;
 S QNPIZZA=$$QN(I)
 I QNPIZZA["|" S QNPIZZA=$P(QNPIZZA,"|",2)
 I QNPIZZA[":" S QNPIZZA=$P(QNPIZZA,":",2)
 ;
 S SELPAR=0
 ;
 W "<td "
  I $$^W4TABLET=2 W "width=""20%"" "
 W ">"
 W " <table dir=""LTR"">",!
 W "  <tr id=""pizza"_I_""">",!
 ;
 N CHC,J F J=1:1:DIV I $E(QNPIZZA,J)="+" S CHC(J)="c",SELPAR=1
 ;
 I DIV=4,$D(CHC(1)),$D(CHC(2)),$D(CHC(3)),$D(CHC(4)) S CHC(5)="c"
 I DIV=2,$D(CHC(1)),$D(CHC(2)) S CHC(3)="c"
 ;
 N SMB
 F J=1:1:DIV+1 D
 . N TDID S TDID="pizza"_I_"img"_J
 . W "  <td id="""_TDID_""" "
 . I DIV=4 W "style=""width:38px"" "
 . W ">"
 .  W $$PIZZAIMG(TDID_";"_J_";"_$G(CHC(J))_";"_DIV_";"_$G(BGA)_";"_$G(PRA))
 .  W "&nbsp;"
 .W "  </td>"
 W "  </tr>",!
 ;
 W " </table>"
 W "</td>",!
 Q
 ;
 ;
PIZZAIMG(PRM);
 N DIV,J,PRZ,SMB,ST,DIV,BGA,PRA
 ;
 S TDID=$P(PRM,";")
 S J=$P(PRM,";",2)
 S PRZ=$P(PRM,";",3)
 S DIV=$P(PRM,";",4)
 S BGA=$P(PRM,";",5)
 S PRA=$P(PRM,";",6)
 ;
 N IMGPIZZA S IMGPIZZA="w3pizza" I $$CSR S IMGPIZZA="w4pizza"
 N IMGSIZE S IMGSIZE=""
 S IMGSIZE="height=""25"" width=""20"" "
 I $$CSR D
 .I DIV=2 S IMGSIZE="height=""40"" width=""40"" " Q
 ;
 S SMB=$S(DIV=4:J,1:"h"_J)
 ;
 S ST=" <img src="""_IMGPIZZA_SMB_PRZ_".png"" "_IMGSIZE_" alt="""" "
 S ST=ST_" style=""cursor:pointer"" "
 S ST=ST_" onClick=""ClickPizza('"_TDID_"',"_J_",'"_PRZ_"',"_+$G(BGA)_","_+$G(PRA)_",'"_DIV_"')"" />"
 S ST=ST_$$NBSP^%L1FRM(5)
 Q ST
 ;
UR ;
 I $G(PRUR),$$CSRMOUSE^W4PRM S UR=PRUR Q 
 S UR=3
 I $$CSR S SHID=$$GETP^%W1PRM("SHID"),UR=$$UR^W4MENU
 I UR<3 S UR=3
 I $$CSRMOUSE^W4PRM,$$LVTXT=1 S UR=4
 Q
 ;
ENG(STAM) ;
 Q $$ENG^W4P
 ;
 ;
KOT ; 
 N NMPRT S NMPRT=$$SHEM^W4P(PRT)
 S NMPRT=$$RPL^%L1FRM(NMPRT,"()","")
 S NMPRT=$$RPL^%L1FRM(NMPRT,"[]","")
 I $$ENG S NMPRT=$$VWENG^%L1FRM(NMPRT)
 ;
 N COLSPAN S COLSPAN=3
 I $G(PIZZA),'$$ONECOL S COLSPAN=6
 W "<tr class=""tdth"">",!
  W " <td style='font-size:"_$$^W3FSZ(16)_";color:black;text-align:center' colspan='"_COLSPAN_"'>"
        W $$RPL^%L1FRM($$^%W1DICT("ADDITIONSTO")," ","&nbsp;")_" "
        I '$$CSR W "<span class=""hdaddit"" >"
        I $$CSR W "<span style=""color:green;font-size:"_$$^W3FSZ(16)_""" >"
        W "&nbsp;"_$$H2U^%L1FRM(NMPRT)_"&nbsp;"
        W "</span>"
  W "</td>",!
 W "</tr>",!
 ;
 I $$^W4TSF(PRT) D
 .S PRA=$$MAX^W4TSF(PRT)
 .S TX=""
 .I $G(PRA),EQA=1 D
 ..I PRA>1 S TX=$$^W3MSG("QNEXACTLY~"_PRA) Q
 ..S TX=""
 .
 .I $G(PRA),EQA=2 D
 ..S TX=$$^W3MSG("QNMIN~"_PRA)
 .
 .I $G(PRA),'EQA D
 ..S TX=$$^W3MSG("QNMAX~"_PRA)
 .
 .I $L(TX) D
 ..W "<tr>"
 .. W "<td colspan=""3"" style=""color:black;text-align:center"">"
 ..  W TX
 .. W "</td>"
 ..W "</tr>",!
 Q
 ;
 ;
W6() ;
 I $$^W6 Q 1 
 I $G(%ARG("W6")) Q 1 
 Q 0 
 ;
BUT ;
 W "<p></p>",!
 W "<table><tr>",! 
  D TRBUT1
 W "</tr></table>",! 
 Q
 ;
COLOR() ;  
 Q $$COLOR^W4GETCLR 
 ;
GETCOLOR(PRM) ; 
 Q $$^W4GETCLR($G(PRM))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
