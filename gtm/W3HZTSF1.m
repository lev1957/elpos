W3HZTSF(STPAR) ; [ 19.06.23 12:23 ] [ 15.03.18 14:42 ] [ 14.03.18 11:55 ] 
 N (JB,NMB,STPAR,FOCUS,%ARG)
 Q:'$G(JB)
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
 I $L($G(NMB))<4,'$$^W3MENU S NMB=$$NMB^W3HZMST(JB)
 S PRMHNMB=NMB
 D KILL^%W3DEB("W3HZTSF")
 D PUT^%W3DEB("W3HZTSF","JB=JB & STPAR=STPAR & MSD=MSD &NMB=NMB & SHEDIT=SHEDIT")
 Q:$G(STPAR)=""
 ;
 N I,N2,MH
 N W3HZTSF S W3HZTSF="" D INIT^W3HZTFR
 ;
 S PRT=$P(STPAR,"~",2)
 ;
 D PUT^%W3DEB("W3HZTSF","PRT=PRT")
 Q:PRT=""
 ;
 I PRT?1N.N.".".N D
 .I $P(STPAR,"~",3)="" S $P(STPAR,"~",3)=$$SHEM^W3P(PRT)
 .I $P(STPAR,"~",4)="" S $P(STPAR,"~",4)=$$MH^W3P(PRT)
 .D PUT^%W1PRM("STPAR",STPAR)
 ;
 S KOT(3)=$$SHEM^W4P(PRT)_"~"_PRT
CR ;
 D CRTMP(PRT,$$^W3TMPTF)
 ;
 I $G(SHEDIT) D SETQN(SHEDIT)
 K RPL,%ARG("RPL")
 D VIEW
 Q
 ;
 ;
CRTMP(PRT,GL) ;
 N I,MH,N2,KOT S I=0
 I $G(PRT)="" Q
 ;
 K @GL@($$^%W1JB,UR)
 S @GL@($$^%W1JB,UR)=PRT
 ;
 I '$$CSR,$$ISSETPIZZA(PRT) D SET(PRT,1,GL),SBORKA Q  ; -- PIZZA FROM AI
 ;
 I $D(@$$^W4GL("P1EZH")@(PRT)) D  ;;Q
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
 I $D(@$$^W4GL("P1EZR")@(PRT)) D  Q
 .S I=I+1
 .S @GL@($$^%W1JB,UR,I)="A~"_$$TV^%W1DICT($$^%W1LNG,"ADDITIONS")
 .
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZR")@(PRT,N2)) Q:N2=""  D
 ..Q:$$NOHZG(N2)
 ..S MH=0 K PRMHNMB
 ..S I=I+1
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_$$NAMEIT(N2)_"~"_$J(MH,2,2)_"~~R"
 ..N IH,N3,I1 S N3="",I1=0
 ..F  S N3=$O(@$$^W4GL("P1SBR")@(N3)) Q:N3=""  D
 ...S I1=I1+1
 ...S @GL@($$^%W1JB,UR,I,I1)=N2_"-C"_N3_"~"_$$HBR^%L1FRM($G(@$$^W4GL("P1SBR")@(N3)),20)_"~~~"
 .D SBORKA
 ;
 I $D(@$$^W4GL("P1EZI")@(PRT))>9 D  Q
 .S I=I+1
 .S @GL@($$^%W1JB,UR,I)="A~"_$$TV^%W1DICT($$^%W1LNG,"ADDITIONS")
 .S $P(@GL@($$^%W1JB,UR,I),"~",4)=+$G(@$$^W4GL("P1EZI")@(PRT))
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZI")@(PRT,N2)) Q:N2=""  D
 ..Q:$$NOHZG(N2)
 ..S MH=+$$MH($G(NMB),N2,PRT)
 ..S I=$G(@$$^W4GL("P1EZI")@(PRT,N2)) I I S I=I+1
 ..I 'I!$D(@GL@($$^%W1JB,UR,I)) S I=$O(@GL@($$^%W1JB,UR,9999),-1)+1
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_$$NAMEIT(N2)_"~"_$J(MH,2,2)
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
 ..S MH=+$$MH(+$G(NMB),N2)
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_$$NAMEIT(N2)_"~"_$J(MH,2,2)
 ..D HR21(N2)
 ;
 Q
 ;
 ;
NMSET(NS)
 I $$ENG Q $P($G(@$$^W4GL("P1SETA")@(NS)),"\",4)
 Q $$HBR^%L1FRM($$NM^W3SETA(NS),20)
 ;
NAMEIT(PRT)
 I $$ENG Q $$NAMENG^W3PRTPC(PRT)
 Q $$HBR^%L1FRM($$SHEM^W4P(PRT),20)
 ;
SET(N2,I,GL) ;
 N SET S SET=$E(N2,2,6)
 N N3,I1 S N3="",I1=0 F  S N3=$O(@$$^W4GL("P1SETA")@(SET,N3)) Q:N3=""  D
 .Q:$$NOHZG(N3)
 .N I1 S I1=$G(@$$^W4GL("P1SETA")@(SET,N3))
 .S @GL@($$^%W1JB,UR,I,I1)=N3_"~"_$$NAMEIT(N3)_"~"_$$MHT(PRT,N3)
 .D HR2(N3)
 Q
 ;
GORD ;
 S GORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
 ;
SETQN(SHED)
 N GORD,A,MQN,CD,QN
 D TMPTF3
 D GORD
 N SH F SH=SHED+1:1 Q:'$D(@GORD@(SH))  S A=$G(^(SH)) Q:$P(A,"~")=0  D
 .S CD=$P(A,"~",2)
 .S QN=$P(A,"~",5)
 .I QN["*" S QN=$P(QN,"*",2)
 .I CD["-C",'QN S QN=1
 .N QNP S QNP=$$QNP^W4PIZZA(QN)
 .I $L($G(PRT)) D
 ..N DIV S DIV=$$^W4PIZZA(PRT) Q:'DIV
 ..N J,QNP1 S QNP1="" F J=1:1:DIV S $E(QNP1,J)=$S($E(QNP,J)="+":"+",1:"-")
 ..S QNP=QNP1
 .S MQN(CD)=QNP
 ;
 N I,CDT S I="" F  S I=$O(@TMPTF3@(I)) Q:'I   D
 .S CDT=$$CDI(I)
 .I $D(MQN(CDT)) S @TMPTF3@(I,"QN")=MQN(CDT)
 K MQN
 Q
 ;
SETPARST(PRM) ;
 N ST,CMNT,QN
 S ST=$$GET^%W1PRM("STPAR")
 I ST=""!(ST["<UNDEF") Q
 S CMNT=$$CLEAR^%L1FRM($$CNWEB^%L1FRM($P(PRM,";",2)))
 I $$^%W1DIR="RTL",$L(CMNT) S CMNT=$$INVH^%L1FRM(CMNT)
 S QN=$P(PRM,";",1) S:'QN QN=1
 S $P(ST,"~",5)=QN
 S CMNT=$TR(CMNT,"~\","-/")
 S $P(ST,"~",7)=$TR(CMNT,"?","")
 D PUT^%W1PRM("STPAR",ST)
 Q
 ;
NOHZG(N2) ;
 I $D(^[$$^%W1UCI(JB)]PRTNO(N2)) Q 1
 I '$D(^[$$^%W1UCI(JB)]PAR(N2)) Q 1
 I $$NOPAR^W4PRTVW(N2) Q 1
 Q 0
 ;
 ;
MHT(PRT,SUB)
 Q $J($G(@$$^W4GL("MHT")@(PRT,SUB)),2,2)
 ;
 ;
HR2(CODT,PRM)
 I $D(@$$^W4GL("P1EZH")@(CODT)) D  Q
 .N I2 S I2=0
 .N IH,N2 S N2="" F  S N2=$O(@$$^W4GL("P1EZH")@(CODT,N2)) Q:N2=""  D
 ..S I2=I2+1
 ..S @GL@($$^%W1JB,UR,I,I1,I2)=CODT_"-C"_N2_"~"_$$HBR^%L1FRM($G(@$$^W4GL("P1CODH")@(N2)),20)_"~~~"
 ;
 ;;I $D(@$$^W4GL("P1EZH")@(CODT)) D  Q
 .N IH,N2 S N2="" F  S N2=$O(@$$^W4GL("P1EZH")@(CODT,N2)) Q:N2=""  D
 ..S I1=I1+1
 ..S @GL@($$^%W1JB,UR,I,I1)=CODT_"-C"_N2_"~"_$$HBR^%L1FRM($G(@$$^W4GL("P1CODH")@(N2)),20)_"~~~"
 Q
 ;
HR21(CODT,PRM)
 I $D(@$$^W4GL("P1EZH")@(CODT)) D  Q
 .N IH,N2,I1 S N2="",I1=0
 .F  S N2=$O(@$$^W4GL("P1EZH")@(PRT,N2)) Q:N2=""  D
 ..S I1=I1+1
 ..S @GL@($$^%W1JB,UR,I,I1)=CODT_"-C"_N2_"~"_$$HBR^%L1FRM($G(@$$^W4GL("P1CODH")@(N2)),20)_"~~~"
 Q
 ;
LI(STAM) Q $O(@GL@($$^%W1JB,UR,99999),-1)
 ;
 ;
SBORKA ;
 N I S I=0
 N GL0 S GL0=GL_"0" ; -- GL = ^TMPTF
 K @GL0@($$^%W1JB)
 M @GL0@($$^%W1JB,UR)=@GL@($$^%W1JB,UR)
 K @GL@($$^%W1JB,UR)
 N N,N1,N2
 ;
 S N="" F  S N=$O(@GL0@($$^%W1JB,UR,N)) Q:N=""  D
 .S I=I+1,@GL@($$^%W1JB,UR,I)=$G(@GL0@($$^%W1JB,UR,N))
 .S N1="" F  S N1=$O(@GL0@($$^%W1JB,UR,N,N1)) Q:N1=""  D
 ..S I=I+1,@GL@($$^%W1JB,UR,I)=$G(@GL0@($$^%W1JB,UR,N,N1))
 ..S N2="" F  S N2=$O(@GL0@($$^%W1JB,UR,N,N1,N2)) Q:N2=""  D
 ...S I=I+1,@GL@($$^%W1JB,UR,I)=$G(@GL0@($$^%W1JB,UR,N,N1,N2))
 I $D(@GL0@($$^%W1JB,UR))#2 S @GL@($$^%W1JB,UR)=@GL0@($$^%W1JB,UR)
 K @GL0@($$^%W1JB)
 Q
 ;
 ;
VIEW ;
 D TMPTF3
 ;
 K MTOT,MQ,NEWGR
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""height:98%"
 I $$PRM^W3IMG("CLKAVADD")'?.P D
 .N CLRBRD S CLRBRD=$$PRM^W3IMG("CLKAVADD")
 .I CLRBRD?.P S CLRBRD="grey"
 .I $$^%W1DIR="RTL" W ";border-right:1px solid "_CLRBRD Q
 .W ";border-left:1px ridge grey;" Q
 W """"
 W ">",!
 ;
 S PIZZA=0 S PIZZA=$$^W4PIZZA(+$G(PRT))
 ;
 I $$^W4SMALL D
 .N W5EDIT
 .S W5EDIT("QN")=$P(STPAR,"~",5)
 .S W5EDIT("CMNT")=$P(STPAR,"~",7)
 .D STR^W5HZPRT(PRT)
 .W "<br>",!
 ;
 I $D(@TMPTF3)<10 D:$$^W4SMALL  W "</div>" Q
 .N BGA S BGA=1
 .W "<table>",!
 .D SUBMGR(1)
 .W "</table>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""95%"" id=""TblAdd"" name=""TblAdd"" "
 I $$^W4SMALL W " cellspacing=""20"" "
 D
 .N CLR S CLR=$$FGADD^W3CSS
 .I $$^W4SMALL S CLR="black"
 .W "style=""color:"_CLR
 ;
 W """ border=""0"">",!
 ;
 N NMPRT S NMPRT=$$SHEM^W4P(PRT)
 S NMPRT=$$RPL^%L1FRM(NMPRT,"()","")
 S NMPRT=$$RPL^%L1FRM(NMPRT,"[]","")
 W "<tr class=""tdth"">",!
  W " <td style='font-size:"_$$^W3FSZ_";color:"_$$FGADDTO^W3CSS_"' colspan='3'>"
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
 .I $G(PRA),EQA D
 ..I PRA>1 S TX=$$^W3MSG("QNEXACTLY~"_PRA) Q
 ..S TX="" ;$$^W3MSG("QNEXACTLY1~"_PRA) Q
 .
 .I $G(PRA),'EQA D
 ..S TX=$$^W3MSG("QNMAX~"_PRA)
 .
 .I $L(TX) W "<tr><td colspan=""4"" style=""color:black;text-align:center"">"_TX_"</td></tr>",!
 ;
 N PRCMT,BGA S BGA=0,PRCMT=0 S SELPAR=0
 ;
 N I S I="" F  S I=$O(@TMPTF3@(I)) Q:I=""  I I D
 .N VALUE,TXT,HRF S TXT=$G(@TMPTF3@(I)) S HRF=0
 .S VALUE="&nbsp;"
 .;
 .N CDT S CDT=$P($P(TXT,"~"),"-")
 .
 .I '$$GRA(TXT) D  W "</tr>",! Q  ;
 ..I '$$CMT(TXT) W "<tr id=""trad"_I_""" style=""font-weight:"_$$ADDWEIGHT^W3CSS
 ..I $$CMT(TXT) W "<tr id=""trcm"_I ; S HEAROT
 ..W """>",!
 ..
 ..W "<td id='idad"_I_"'" ; ------- TD NAIM-YA --------------------
 ..I $$CSR W " style=""font-weight:bold"" "
 ..
 ..I $$^W4SMALL W " width=""55%"" "
 ..;
 ..I $$CMT(TXT) D  Q  ; --- HEAROT
 ...S PRCMT=1
 ...W "><select id=""sel"_I_""" onChange=""selChange("_I_")"""
 ...I 'SELPAR W " disabled=""disabled"""
 ...W ">",!
 ...N I1,CHC S CHC=0
 ...S I1=I-1 F  S I1=$O(@TMPTF3@(I1)) Q:'I1  I I1 S TXT=$G(@TMPTF3@(I1)) Q:'$$CMT(TXT)  D
 ....W "<option id=""opt"_I1_""" value="""_TXT_""""
 ....I $$ORDERED(I1) W " selected=""selected""" S CHC=1
 ....W ">",$$H2U^%L1FRM($$NM^W3TMPTF(TXT)),"</option>",!
 ...W "</select>",!
 ...W "</td>"
 ...S I=I1-1
 ..;
 ..I $G(CDT),'$$USCHK&'$$^W4PIZZA(PRT) D  ; --------------------- SETS
 ...N CLR S CLR=$$FGADD^W3CSS I $$^W4SMALL S CLR="black"
 ...W " style=""cursor:pointer;color:"_CLR_""" "
 ... W " onClick=""qnClickNm("_+BGA_","_+I_","_+PRA_")"""
 ..
 ..W ">" ; ------ TD
 ..
 ..I '$$^W4SMALL,$G(CDT),$G(@$$^W4GL("L1TIP")@("MTK",CDT,1))'?.P D
 ...W " <img src=""w3inf.png"" style=""cursor:pointer"" onMouseOver=""OpenDescr('"_CDT_"')"" onMouseOut=""CloseDescr()"" >"
 ..
 ..I $G(CDT),$$USCHK,'$$^W4PIZZA(PRT) D
 ...W "<label id=""lbnm"_I_""" for=""QNADD"_I_""" style=""cursor:pointer"
 ....I $$ORDERED(I) W ";color:black" Q
 ....W ";color:brown" Q
 ...W """>"
 ..
 ..W $$H2U^%L1FRM($$NM^W3TMPTF(TXT)) ; --- NAME
 ..
 ..I $G(CDT),$$USCHK,'$$^W4PIZZA(PRT) D
 ...W "</label>"
 ..;
 ..W "</td>",!
 ..Q:'$G(CDT)
 ..;-------------------------------- KONEC NAIM-YA ------------------
 ..
 ..W "<td style=""color:"_$$FGMHADD^W3CSS_""" "
 ..I $$^W4SMALL W " width=""16%"" "
 ..W ">"_$$MHVIEW(TXT)_"</td>",! ; --- MAHIR
 ..
 ..;------------------------ QUANTUTY --------------------------------
 ..;
 ..I $$^W4PIZZA(PRT) D SHOWPIZZA(I,BGA,PRA,$$^W4PIZZA(PRT)) Q  ; --- CHOICE PIZZA ADDONS
 ..
 ..I $$USCHK D  ; --- QUANTITY RADIO
 ...W "<td align=""center"" >"
 ...N CHKBOX,CHECKED S CHKBOX=0
 ...I EQA W "<input type=""radio"" name=""QNADD"_BGA_""" id=""QNADD"_I_""""
 ...I 'EQA W "<input type=""checkbox"" name=""QNADD"_BGA_""" id=""QNADD"_I_""""
 ...S SELPAR=0 I $$ORDERED(I) D
 ....W " checked=""checked""" S SELPAR=1 D SIGNFIRST(I)
 ...I $$NEWGR(BGA),$$NOQNDEF(BGA,PRT),I=(BGA+1),'$G(SHEDIT),EQA D
 ....W " checked=""checked"" " S SELPAR=1 I $$SETTMPTF(I_";"_1)
 ...I $$NEWGR(BGA),'$$NOQNDEF(BGA,PRT),$$QNDEF(I,PRT),'$G(SHEDIT) D
 ....W " checked=""checked"" " S SELPAR=1 I $$SETTMPTF(I_";"_1)
 ...I EQA W " onClick=""radClick("_BGA_","_I_",'!')"""
 ...I 'EQA W " onClick=""radClick("_BGA_","_I_",'"_+PRA_"')"""
 ...W " />"
 ...I $$^W4SMALL D
 ....W "<label for=""QNADD"_I_""" id=""lb"_I_""" "
 ....I +EQA'=1 W "class=""bgbtn"" "
 ....I +EQA=1 W "class=""bgradio"" "
 ....W " style=""cursor:pointer"">"
 ....I SELPAR D
 .....W $$SHOWV^W3CSM(EQA)
 ....I 'SELPAR D
 .....W $$SHOWO^W3CSM
 ....W "</label>",!
 ...W "</td>",!
 ..
 ..
 ..I '$$USCHK D  ; --- QUANTITY INPUT BOX -----
 ...W "<td align=""center"">"
 ...N HRFA S HRFA=0
 ...D  ; +
 ....W "<span "
 ....W " onClick=""qnClickNm("_+BGA_","_+I_","_+PRA_")"""
 ....N FSZ S FSZ=11 I $$SMALL^W4SMALL S FSZ=16
 ....W " style=""cursor:pointer;font-size:"_$$^W3FSZ(FSZ)
 ....W ";color:"_$$FGPLUS^W3CSS_";font-weight:bold"">"
 ....W "+"
 ....W "&nbsp;"
 ....W "</span>"
 ...
 ...W "<input type=""text"" name=""QNADD"_BGA_""" id=""QNADD"_I_""""
 ... I '$$^W4SMALL D
 ....  W " style=""width:22px;background-color:"_$$BGQNADD^W3CSS($$COLOR^W3CSS)
 ....  W """ onKeyUp=""OnKeyUp("_I_","_BGA_","_+PRA_")"""
 ....  W " onClick=""QntClick(this,"_I_","_BGA_","_+PRA_")"""
 ... I $$^W4SMALL D
 .... W " readonly=""readonly"" "
 .... W " style=""font-size:"_$$^W3FSZ(14)
 .... I $$^W4SIMUL W ";width:22px"
 .... W """ "
 .... W " size=""1"" maxlength=""2"" "
 ...  D VL(I,PRA,BGA,PRT)
 ...W " />"
 ...
 ...D  ; -
 ....W "<span "
 ....W " onClick=""qnMin("_+I_","_BGA_","_+PRA_")"""
 ....N FSZ S FSZ=16 I $$SMALL^W4SMALL S FSZ=22
 ....W " style=""cursor:pointer;font-size:"_$$^W3FSZ(FSZ)
 ....W ";color:"_$$FGMIN^W3CSS_";font-weight:bold"">"
 ....W "&nbsp;-</span>" S HRFA=0
 ...
 ...W "</td>",! ; ----------- END QUANTITY INPUT BOX --------------
 .
 .
 .I $$GRA(TXT) D  ; --- START OF GROUP - HEADER
 ..N BGAO
 ..I $G(BGA) D SUBMGR(0)
 ..S BGAO=$G(BGA)
 ..N PRA0 S PRA0=$$PR^W3TMPTF($G(@TMPTF3@(I)))
 ..S PRA=+PRA0
 ..S BGA=I,EQA=$$EQ^W3TMPTF($G(@TMPTF3@(I))),SELPAR=0
 ..S BOX=$$BOX^W3TMPTF($G(@TMPTF3@(I))) ; -- QN
 ..
 ..I '$$CSR D
 ...W "<a name=""B"_BGA_"""></a>",!
 ...W "<tr id=""trai"_I_""" name=""trai"" >",!
 ...W "<td id='idai"_I_"' abbr='"_PRA0_"' class='hdai' colspan=3>" ;--- GROUP HEADER
 ...
 ...I BGAO W "<a name=""G"_$G(BGAO)_""" id=""G"_$G(BGAO)_""">"
 ...W:I>2 "<br>" W $$H2U^%L1FRM($$NM^W3TMPTF(TXT))
 ...
 ...N TX S TX=""
 ...
 ...I $G(PRA),EQA D
 ....I PRA>1 S TX=$$^W3MSG("QNEXACTLY~"_PRA) Q
 ....S TX="" ;$$^W3MSG("QNEXACTLY1~"_PRA) Q
 ...
 ...I $G(PRA),'EQA D
 ....I PRA S TX=$$^W3MSG("QNMAX~"_PRA) Q
 ....S TX="" ;$$^W3MSG("QNMAX~"_PRA) Q
 ...
 ...W "<span style=""color:"_$$FGMAXADD^W3CSS_";font-size:"_$$^W3FSZ(9)_""">"_TX_"</span>",!
 ...I $G(PIZZA) D
 ....W "<br>"
 ....S TX=$S($$^W4PIZZA(PRT)=4:$$^%W1DICT("PIZZAPRICE24"),$$^W4PIZZA(PRT)=2:$$^%W1DICT("PIZZAPRICE22"),1:"")
 ....W "<span style=""color:"_$$FGMAXADD^W3CSS_";font-size:"_$$^W3FSZ(9)_""">"_TX_"</span>",!
 ...W "</td>",!
 ..W "</tr>",!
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
USCHK(STAM) ;
 ;;I +$G(PRA)=1&EQA&BGA!('EQA&'BOX) Q 1
 ;I +$G(PRA)=1&EQA&BGA Q 1
 I +$G(PRA)=1,$G(BOX)'>1 Q 1
 Q 0
 ;
SUBMGR(PRZ) ;
 W "<tr id=""trend"_BGA_""">",!
 W "<td>&nbsp;</td></tr>",!
 ;
 I $G(PRA)>1,'$G(PIZZA) D
 .W "<tr id=""trtot"_BGA_""">",!
 .W "<td style=""font-size:"_$$^W3FSZ_";color:"_$$FGTOTADD^W3CSS_""" ><span>"
 .W $$^%W1DICT("ITEMSTOT")_"</td><td>&nbsp;</span></td>"
 .W "<td><input type=""text"" style=""width:"_$$KF^W3CSM(90)_";font-size:"_$$^W3FSZ_";color:red"""
 . W " name=""totgr"_BGA_""" id=""totgrid"_BGA_""" />"
 .S MTOT(BGA)="totgrid"_BGA
 .W "</td></tr>",!
 W !
 I $G(PRZ),'$$CSR D TRBUT ; -- LAST BUTTON
 Q
 ;
 ;
TRBUT ;
 W "<tr id=""trbut"_BGA_""">"
 ;
 I '$$^W4SMALL D
 .W " <td colspan=""2""><br />",!
 .D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDBACK"),"Submit()","color:green",",,,160")
 .W "</td>"
 ;
 I $$^W4SMALL D
 .W "<td>",!
 .W " <input type=""button"" id=""Back"" "
 .W "  class=""btnsmall"" style=""color:red"" "
 .I '$G(SHEDIT) D
 ..W "  onClick=""Back2Menu()"" "
 ..W "  value="""_$$^%W1DICT("BACK2MENU")_""" "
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
VL(I,PRA,BGA,PRT)
 D TMPTF3
 I '$D(@TMPTF3@(I)) Q
 N CD S CD=$$CD^W3TMPTF(@TMPTF3@(I))
 ;
 I $$NEWGR(BGA) S NEWGR(BGA)=""
 N QNDEF S QNDEF=$$QNDEF(I,PRT)
 I $D(PRT),$D(NEWGR(BGA)),CD,QNDEF,$G(PRA)>1 D  Q
 .I $$SETTMPTF(I_";"_QNDEF)
 .W " value="""_QNDEF_""""
 ;
 I $$ORDERED(I) D
 .N VL S VL=$$QN(I)
 .D
 ..W " value="""_VL_""""
 ..S MQ("QNADD"_I)=VL
 ..S MQ("QNADD"_I,"PRA")=+PRA
 Q
 ;
QNDEF(I,PRT) ;
 I '$G(PRT) Q ""
 N CD S CD=$$CD^W3TMPTF($G(@TMPTF3@(I))) I 'CD Q ""
 N A S A=$G(@$$^W4GL("QNDEF")@(PRT,CD))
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
 N MH S MH=$$MH^W3TMPTF(TXT)
 I $$GETP^%W1PRM("LMAM") S MH=$J(MH*100/(100+$$GETP^%W1PRM("AHMAM")),2,2)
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
 I $$SUG1^W4P(PRT)[^W1DICT("PIZZA",$$^%W1LNG) Q 1
 Q 0
 ;
SETPIZZA(PRM) ;
 N PRZ,LN,NOM,ST,DIV,ST
 S PRZ=$P(PRM,";",2)
 S DIV=$P(PRM,";",3)
 S PRM=$P(PRM,";")
 S LN=+$P(PRM,"pizza",2)
 S NOM=+$P(PRM,"img",2)
 ;
 N TMPTF3 D TMPTF3
 D UR
 ;
 S ST=$G(@TMPTF3@(LN,"QN"))
 ;
 I NOM'>DIV S $E(ST,NOM)=$S(PRZ="c":"-",1:"+")
 ;
 I NOM>DIV,PRZ="" S ST=$TR($J("",DIV)," ","+")
 I NOM>DIV,PRZ="c" S ST=$TR($J("",DIV)," ","-")
 ;
 S ST=ST_$J("",DIV-$L(ST))
 S ST=$TR(ST," ","-")
 S @TMPTF3@(LN,"QN")=ST
 Q $$QNPIZZA(ST)
 ;
 ;
QNPIZZA(QN) ;
 N QNPIZZA S QNPIZZA=0
 N J F J=1:1:4 I $E(QN,J)="+" S QNPIZZA=QNPIZZA+1
 Q QNPIZZA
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
P1EZKI(COD) ;
 Q $$^W3EZKI(COD)
 ;
 ;
P1EZKIG(COD) ;
 Q $$G^W3EZKI(COD)
 ;
 ;
SETTMPTF(PRM) ;
 N I,MAX,VL,ONE,BG,END,CD
 D TMPTF3
 S I=$P(PRM,";")
 S VL=$P(PRM,";",2)
 S CD=$$CDI(I)
 S MAX=$$MAXGR(I)
 S TOT=$$TOTGR(I)
 S BG=$$GETBG(I)
 S END=$$GETEND(I)
 ;;W "BG="_BG_" END="_END_"  I="_I_" MAX="_MAX_" TOT="_TOT,!
 ;
 I CD["-C" D  Q 1
 .N BGC,ENDC
 .S @TMPTF3@(I,"QN")=1
 .N I1 F I1=I-1:-1:1 Q:$$CDI(I1)'["-C"
 .N I2 F I2=I1+1:1 Q:$$CDI(I2)'["-C"  D
 ..I I2'=I S @TMPTF3@(I2,"QN")=0
 ;
 I MAX["1!"!(MAX["1=") D  Q 1
 .N N S N=BG-1 F  S N=$O(@TMPTF3@(N)) Q:N=""  Q:N>END  D
 ..I N=I,VL S @TMPTF3@(N,"QN")=1 D SIGNFIRST(N) Q
 ..I $$CDI(N)["-C" Q
 ..S @TMPTF3@(N,"QN")=0
 ..D CLRCMT(N)
 ;
 ;
 I MAX,TOT+VL-$P(TOT,";",2)>MAX Q -1
 ;
 S @TMPTF3@(I,"QN")=VL
 ;
 I 'VL D CLRCMT(I)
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
 .I NEWC S @TMPTF3@(N1,"QN")=1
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
 F  S N=$O(@TMPTF3@(N)) Q:N=""  Q:N>END  I N D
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
 N GORD D GORD,UR
 N I,LI
 S LI=$O(@GORD@(9999),-1)
 N STPAR S STPAR=$$GET^%W1PRM("STPAR")
 ;
 I $$EDIT(PRM) D  I LI<1 Q -1  ; -- EDIT
 .S LI=$$FINDSH^W3HZORD(PRM)
 .;;S STPAR=@GORD@(LI)
 ;
 I STPAR'?1"0~"1N.E Q -2
 ;
 N CDPAR S CDPAR=$P(STPAR,"~",2)
 I CDPAR="" Q -2.5
 S CM0=$P(STPAR,"~",5)
 I 'CM0 S CM0=1
 D TMPTF3
 ;
 N OK S OK=0
 S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  D:I  Q:OK
 .I $$ORDERED(I) S OK=1
 ;
 I 'OK,$D(@$$^W4GL("P1EZT")@(CDPAR))>9!($D(@$$^W4GL("P1EZA")@(CDPAR))>9),'$$NOADD^W3PRM Q -3
 ;
 I $$EDIT(PRM) D  ;-- EDIT
 .D DELROW^W3HZORD(PRM)
 .N ST S ST=STPAR S $P(STPAR,"~",5)=CM0
 .D ADD^%L1GSEQ(GORD,LI,ST,1)
 .
 ;
 D
 .N CMNT S CMNT=$P(STPAR,"~",7)
 .I CMNT'["[",$$GET^%W1PRM("CHECKER") D
 ..N LK S LK=$$GET^%W1PRM("CODE") Q:LK=""
 ..S CMNT=CMNT_"["_$$H2U^%L1FRM($$SHORT^W3L(LK))_"]"
 .I '$L(PRM) D
 ..S @GORD@(LI+1)=$P(STPAR,"~",1,4)_"~"_CM0_"~"_$P(STPAR,"~",6)_"~"_CMNT_"~"_$P(STPAR,"~",8,9)
 ;
 N I,STT,QN,K S K=0
 S I="" F  S I=$O(@TMPTF3@(I)) Q:'I  I I S STT=$G(^(I)) D
 .S QN=$G(^(I,"QN")) I '$$ORDERED(I) Q
 .N ST S ST="1~"_STT_"~"_$S(CM0>1:CM0_"*"_QN,1:QN)
 .S K=K+1
 .I $G(PRM)="" D  Q
 ..S @GORD@($O(@GORD@(99999),-1)+1)=ST
 .D ADD^%L1GSEQ(GORD,LI+K,ST,1)
 Q 1
 ;
EDIT(PRM) ;
 I $E($G(PRM),1,3)="LV0" Q 1
 Q 0
 ;
NEWGR(BGA) ;
 N II,OK S OK=1
 D TMPTF3
 S II=BGA F II=$O(@TMPTF3@(II)) Q:II=""  I II Q:$$GRA($G(@TMPTF3@(II)))  D  Q:'OK
 .I $$ORDERED(II) S OK=0 Q
 Q OK
 ;
NOQNDEF(BGA,PRT)
 N II,OK S OK=1
 I '$D(PRT) Q 1
 F II=BGA+1:1 Q:'$D(@$$^W3TMPTF@($$^%W1JB,UR,II))  Q:$$GRA($G(@$$^W3TMPTF@($$^%W1JB,UR,II)))  D  Q:'OK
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
TMPTFI(I) Q "^[$$^W3MAIN]TMPTF($$^%W1JB,UR,"_I_")"
 ;
QN3(I) ;
 N QN3 S QN3=$$QN(I)
 I $$CDCI(I)!$$CDHI(I)!$$CDAI(I) Q 0
 I QN3 Q QN3
 N K,J S K=0
 I QN3["+" Q 1  ;D  Q K
 .F J=1:1:$L(QN3) I $E(QN3,J)="+" S K=K+1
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
 ;
 S SELPAR=0
 ;
 W "<td>"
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
 . W "  <td id="""_TDID_""">"
 .  W $$PIZZAIMG(TDID_";"_J_";"_$G(CHC(J))_";"_DIV_";"_$G(BGA)_";"_$G(PRA))
 .W "&nbsp;"
 .W "  </td>"
 W "  </tr>",!
 W " </table>"
 W "</td>",!
 Q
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
 S IMGSIZE="height=""25px"" width=""20px"" "
 I $$CSR S IMGSIZE="height=""65px"" width=""60px"" "
 S SMB=$S(DIV=4:J,1:"h"_J)
 ;
 S ST=" <img src="""_IMGPIZZA_SMB_PRZ_".jpg"" "_IMGSIZE
 S ST=ST_" style=""cursor:pointer"" "
 S ST=ST_" onClick=""ClickPizza('"_TDID_"',"_J_",'"_PRZ_"',"_+$G(BGA)_","_+$G(PRA)_",'"_DIV_"')"" />"
 Q ST
 ;
UR ;
 S UR=3
 I $$CSR S SHID=$$GETP^%W1PRM("SHID"),UR=$$UR^W4MENU
 I UR<3 S UR=3
 Q
 ;
ENG(STAM) ;
 Q $$ENG^W4P
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
