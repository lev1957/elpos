W3TREIDK ; [ 12.11.24 18:35 ] [ 05.08.23 12:36 ] [ 29.05.22 13:54 ] 
 N (JB,%ARG,SRCH)
 ;;W !,"W3TREIDK: PARENT="_$G(%ARG("PARENT"))_"  MSD="_$G(%ARG("MSD")),!
 D PUT^%W1PRM("SAVED",0)
 D TMPEZ
 I '$G(JB) W " JB number is not defined ! " Q
 N MSG S MSG=""
 N SRC S SRC=$$SPA^%L1FRM(%ARG("SEARCHTREE"))
 ;
 I '$G(%ARG("PARENT")),$$ISNUM^%L1FRM(SRC) D  Q:$L(MSG)
 .I $$SHEM^W4P(SRC)="" S MSG="LUNCHNUMBERISWRONG!"
 .I $$^W4TSF(SRC),'$$^W4EZAT(SRC) S MSG="ITSITEMADDONS!"
 .I $G(%ARG("EZT")),$$DD^W4EZA(SRC) S MSG="ITSLUNCH!"
 .I '$G(%ARG("EZT")),$$DD^W4EZT(SRC) S MSG="ITSITEMGROUPADDONS!"
 .
 .I MSG'="" D  Q
 ..W "<script>",!
 ..W " MsgA('"_MSG_"')",!
 ..W "</script>",!
 .
 .S %ARG("PARENT")=SRC
 ;
 D PUT^%W3DEB("W3TREIDK","%ARG=[%ARG")
 I '$G(%ARG("PARENT")) Q
 ;
 S MSD=%ARG("MSD")
 I 'MSD S MSD=$$GETP^%W1PRM("MSD")
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 ;
 D PUT^%W1PRM("PARENT",%ARG("PARENT"))
 S PARENT=%ARG("PARENT")
 ;
 I $G(%ARG("FIRST")) K @$$^W4MAIN("TMPMHQ"),@$$^W4MAIN("TMPEZ") D ^W3TREE
 ;
 W "<div align=""center"" >",!
 ;;W "<span dir="""_$$^%W1DIR_""" style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$TABLENAME^W3TREE_"</span>"
 W "<span dir="""_$$^%W1DIR_""" style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$PARENT_" "_$$H2U^%L1FRM($$SHEM^W4P($$PARENT))_"</span>"
 W "<table id=""TblTree"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""12%"">"_$$^%W1DICT("SETCODE")_"</th>"
 W "<th width=""65%"">"_$$^%W1DICT("SETNAME")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("DELETE")_"</th>"
 W "<th width=""13%"">&nbsp;</th>"
 W "</tr>",!
 ;
 N N,I
 D CRGL1(PARENT)
 ;
 S NP="",I=0 F  S NP=$O(@GL1@(NP)) Q:NP=""  D
 .S N=$G(^(NP)) ; -- N - "A"+SET NUMBER
 .
 .W "<tr id=""trtre"_N_""" >" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>",!
 .N CS,COLSET,EXCT S COLSET="",EXCT=0
 .S CS=$$COLSET(N) I CS["!" S EXCT=1,CS=+CS
 .I +CS=1 S COLSET=$$^%W1DICT("ONEITEMONLY")
 .I CS>1 S COLSET=$$^%W1DICT($S(EXCT:"ITEMSEXACTLY",1:"UNTILITEMS"),CS)
 .W "<td align=""center"">&nbsp;<span id=""name"_N_""">"
 . W $$H2U^%L1FRM($$NMSET(N))_"&nbsp;</span>"
 . W "<span style=""color:black;font-size:"_$$^W3FSZ(8)_""">"_COLSET_"</span>"
 .W "</td>",!
 .
 .N ID,PROC
 .S ID="chtre"_N
 .S PROC="OnClickTbl('"_N_"','TblTree','trtre','chtre')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .D ^W4VRXNIZ(N)
 .W "</tr>",!
 .I $G(%ARG("CONTENT")) D DET(N)
 ;
 W "</table>",!
 W "</div>",!
 ;
 I $D(GL1),$D(@GL1) K @GL1
 I $D(GL2),$D(@GL2) K @GL2
 I $D(GLS),$D(@GLS) K @GLS
 Q
 ;
GL S GL="^[$$^W3MAIN]TMPTREE($$^%W1JB)"
 Q
GL1 S GL1="^[$$^W3MAIN]TMPTREE1($$^%W1JB)"
 Q
GL2 S GL2="^[$$^W3MAIN]TMPTREE2($$^%W1JB)"
 Q
 ;
 ;
DET(NSET) ;
 Q:$G(NSET)=""
 S PRTREE=0 I $E(NSET)="A" S PRTREE=1,NSET=$$NOMSET(NSET)
 W "<tr><td>&nbsp;</td>"
 W "<td colspan=""2"">"
 W "<table id=""Tbls"_NSET_""" dir="""_$$^%W1DIR_""" border=""1"" rules=""cols"" style=""color:green;width:100%;border:none"" cellspacing=""0"" >",!
 W "<tr style=""background-color:eaeaea""><th>"_$$^%W1DICT("ITEMCODE")_"</th>"
 W " <th>"_$$^%W1DICT("ITEMNAME")_"</th>"
 W " <th>"_$$^%W1DICT("QNDEF")_"</th>"
 W " <th>"_$$^%W1DICT("ADDPRICE")_"</th>"
 W " <th>"_$$^%W1DICT("COMPSUBADD")_"</th>"
 W "</tr>",!
 ;
 D CRGLS(NSET)
 N PAR,II,NP S NP="",II=0 F  S NP=$O(@GLS@(NP)) Q:NP=""  D
 .S II=II+1,PAR=$G(^(NP)) Q:PAR=""
 .W "<tr"
 .D
 ..I '$$^W4PRTVW(PAR) W " style=""background-color:pink"" " Q
 ..I 'PRTREE W " style=""background-color:"_$S(II#2:"white",1:"eaeaea")_"""" Q
 .W ">"
 .W "<td>"_PAR_"</td>"
 .W "<td>"_$$ITEMNAME(PAR)_"</td>"
 .
 .I PRTREE D
 ..I $G(%ARG("FIRST"))!'$D(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"QN",PAR))!'$D(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"MH",PAR)) D
 ...D SETMHQ(PARENT,PAR,"QN",$$QNDEF(PARENT,NSET,PAR))
 ...D SETMHQ(PARENT,PAR,"MH",$$MHT(PARENT,NSET,PAR))
 ..
 ..W "<td align=""center"">"
 .. W "<input type=""text"" align=""center"" dir=""LTR"" size=""2"" id=""qn"_PAR_""" name=""set"_NSET_""" value="""_$$TMPMHQ(PARENT,PAR,"QN")_""" style=""text-align:center"" onClick=""this.select()"" onKeyUp=""ChnQn('"_PARENT_"','"_PAR_"')"" />"
 ..W "</td>",!
 ..W "<td align=""center"" >"
 .. W "<input type=""text"" align=""center"" dir=""LTR"" size=""2"" id=""mh"_PAR_""" value="""_$J($$TMPMHQ(PARENT,PAR,"MH"),2,2)_"""  style=""text-align:center"" onClick=""this.select()"" onKeyUp=""ChnMh('"_PARENT_"','"_PAR_"')"" />"
 ..W "</td>",!
 ..W "<td align=""center"" >"
 .. W "<input type=""checkbox"" align=""center"" "
 .. W " id=""comp"_PAR_""" "
 .. W $S($$TMPMHQ(PARENT,PAR,"MH")'["NO":"checked=""checked"" ",1:"")
 .. W " style=""text-align:center"" "
 .. W " onClick=""ChnMh('"_PARENT_"','"_PAR_"')"" />"
 ..W "</td>",!
 .
 .I 'PRTREE D
 ..W "<td align=""center"">"_$$QNSET(NSET,PAR)_"</td>"
 ..W "<td align=""center"">"_$$MHSET(NSET,PAR)_"</td>"
 .W "</tr>",!
 ;
 W "</td></tr></table>",!
 W "<td>&nbsp;</td>",!
 Q
 ;
ITEMNAME(PAR) ;
 N NM S NM=$$SHEM^W4P(PAR)
 ;;I NM="" Q "&nbsp;"
 Q $$H2U^%L1FRM(NM)
 ;
MHT(PARENT,NSET,PAR)
 N MHT S MHT=$G(@$$^W4GL("MHT")@(PARENT,PAR))
 I MHT="",$D(@$$^W4GL("P1EZT")@(PARENT,"A"_NSET))<10,$D(@$$^W4GL("P1EZA")@(PARENT,"A"_NSET))<10 S MHT=$$MHSET(NSET,PAR)
 ;;I MHT="" Q "&nbsp;"
 Q MHT
 ;
QNDEF(PARENT,NSET,PAR)
 N QNDEF ;;S QNDEF=$G(@$$^W4GL("QNDEF")@(PARENT,PAR))
 ;;I QNDEF="" S QNDEF=$$QNSET(NSET,PAR)
 S QNDEF=$$QNSET(NSET,PAR)
 I $$PRINT^W4P(PAR)[">>",QNDEF'[">" S QNDEF=QNDEF_">"
 ;;I QNDEF="" Q "&nbsp;"
 Q QNDEF
 ;
QNSET(SET,CD) ;
 S QN=$G(@$$^W4GL("QNSET")@(SET,CD))
 ;;I QN="" Q "&nbsp;"
 Q QN
 ;
MHSET(SET,CD) ;
 S SET=$$NOMSET(SET)
 S MH=$G(@$$^W4GL("MHSET")@(SET,CD))
 ;;I MH="" Q "&nbsp;"
 Q $J(MH,2,2)
 ;
FIRSTREE(STAM) ;
 D TMPEZ
 N N S N=$O(@TMPEZ@(""))
 Q N
 ;
 ;
SAVE(PRM) ;
 D GETPARENT,TMPEZ
 D PUT^%W3DEB("W3TREIDK-SAVE","PARENT=PARENT")
 I '$G(PARENT) Q 0
 ;;I $D(@TMPEZ@(PARENT))<10 Q 0
 ;
 K @$$^W4GL("QNDEF")@(PARENT)
 K @$$^W4GL("MHT")@(PARENT)
 ;
 I $D(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT))>9 D
 .N I,CD,QN,MH
 .N N S N="" F  S N=$O(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"QN",N)) Q:N=""  D
 ..N QN S QN=$G(^(N)) ;;I 'QN,QN'[">" Q
 ..S @$$^W4GL("QNDEF")@(PARENT,N)=QN
 ..N SET S SET=$$^W4SET(PARENT,N) I $E(SET)="A" S SET=$E(SET,2,20)
 ..I SET S @$$^W4GL("QNSET")@(SET,N)=QN
 .S N="" F  S N=$O(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"MH",N)) Q:N=""  D
 ..N MH S MH=$G(^(N)) Q:MH=""
 ..S @$$^W4GL("MHT")@(PARENT,N)=MH
 .
 N HD S HD=$G(@TMPEZ@(PARENT))
 ;
 I $$SUGA^W3TREE="T" D  Q 1
 .K @$$^W4GL("P1EZT")@(PARENT)
 .M @$$^W4GL("P1EZT")@(PARENT)=@TMPEZ@(PARENT)
 .S @$$^W4GL("P1EZT")@(PARENT)=+$G(@$$^W4GL("P1EZT")@(PARENT))
 .I $D(@$$^W4GL("P1EZT")@(PARENT))<10 K @$$^W4GL("P1EZT")@(PARENT)
 ;
 D
 .K @$$^W4GL("P1EZA")@(PARENT)
 .M @$$^W4GL("P1EZA")@(PARENT)=@TMPEZ@(PARENT)
 .S $P(@TMPEZ@(PARENT),"\",2)="A"
 .I '$P($G(@TMPEZ@(PARENT)),"\") S $P(@TMPEZ@(PARENT),"\",1)=1
 .I '$P($G(@$$^W4GL("P1EZA")@(PARENT)),"\") S $P(@$$^W4GL("P1EZA")@(PARENT),"\")=1
 .I $D(@$$^W4GL("P1EZA")@(PARENT))<10 K @$$^W4GL("P1EZA")@(PARENT)
 ;
 K @TMPEZ@(PARENT)
 K ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT)
 D PUT^%W1PRM("SAVED",1)
 Q 1
 ;
 ;
DEL(STAM) ;
 D GETPARENT,TMPEZ
 D PUT^%W3DEB("W3TREIDK-DEL","PARENT=PARENT")
 I '$G(PARENT) Q 0
 ;
 K @$$^W4GL("QNDEF")@(PARENT)
 K @$$^W4GL("MHT")@(PARENT)
 K @TMPEZ@(PARENT)
 K ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT)
 ;
 K @$$^W4GL("P1EZT")@(PARENT)
 K @$$^W4GL("P1EZA")@(PARENT)
 Q 1
 ;
MV2TREE(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 N PARENT D GETPARENT
 I '$G(PARENT) Q 0
 D TMPEZ D CRGL1(PARENT)
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK,NP S OK=0
 I PRM="" Q 0
 S NP=$O(@GL1@(99999999),-1)
 ;
 K ^[$$^W3MAIN]TMPRT($$^%W1JB)
 N SET,NSET S SET="" F  S SET=$O(@TMPEZ@(PARENT,SET)) Q:SET=""  D
 .S NSET=$$NOMSET(SET)
 .N PRT S PRT="" F  S PRT=$O(@$$^W4GL("P1SETA")@(NSET,PRT)) Q:PRT=""  D
 ..S ^[$$^W3MAIN]TMPRT($$^%W1JB,PRT)=NSET
 ;
 N I,ER S ER=0
 F I=1:1:$L(PRM,";") D  Q:ER
 .S SET=$P(PRM,";",I) Q:SET=""
 .S NSET=$$NOMSET(SET)
 .N PRT S PRT="" F  S PRT=$O(@$$^W4GL("P1SETA")@(NSET,PRT)) Q:PRT=""  D  Q:ER
 ..I $D(^[$$^W3MAIN]TMPRT($$^%W1JB,PRT)),$G(^(PRT))'=NSET D
 ...S ER=PRT_";"_$G(^(PRT))
 I ER Q ER
 ;
 N I,SET F I=1:1:$L(PRM,";") D
 .S SET=$P(PRM,";",I) Q:SET=""
 .S NP=NP+1,OK=1
 .S:$E(SET)'="A" SET="A"_SET
 .S $P(@TMPEZ@(PARENT,SET),">")=NP
 .S @GL1@(NP)=SET
 .D CLEARMHQ(PARENT,SET)
 Q OK
 ;
MV2SET(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D TMPEZ,GETPARENT Q:'PARENT 0
 D CRGL1(PARENT)
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,SET F I=1:1:$L(PRM,";") D
 .S SET=$P(PRM,";",I) Q:SET=""
 .N NP S NP=+$G(@TMPEZ@(PARENT,SET))
 .K @TMPEZ@(PARENT,SET) S OK=1
 .D CLEARMHQ(PARENT,SET)
 ;
 D CRGL1(PARENT)
 Q OK
 ;
CLEARMHQ(PARENT,SET) ;
 S SET=$$NOMSET(SET)
 N PRT S PRT="" F  S PRT=$O(@$$^W4GL("P1SETA")@(SET,PRT)) Q:PRT=""  D
 .D KILLMHQ(PARENT,PRT)
 Q
KILLMHQ(PARENT,CD) ;
 K ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"QN",CD)
 K ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"MH",CD)
 K @$$^W4GL("QNDEF")@(PARENT,CD)
 K @$$^W4GL("MHT")@(PARENT,CD)
 Q
TREE ;
 N GLOB,TREEONLY
 S GLOB="^[$$^W3MAIN]TMPEZ($$^%W1JB)"
 S TREEONLY=1 I '$G(%ARG("TREEONLY")) S TREEONLY=0,GLOB=$$^W4GL("PAR")
 ;;W !,"GLOB="_GLOB,!
 W $$^%W1DICT("MEAL")_" : "
 W !,"<select id=""parent"" onChange=""AskSave();ShowTree(1);ShowSet()"" >",!
 N NN,II S NN="",II=0 F  S NN=$O(@GLOB@(NN)) Q:NN=""  D
 .N OK S OK=1 I 'TREEONLY D  Q:'OK
 ..I $D(^[$$^W3MAIN]TMPEZ($$^%W1JB,NN)) Q
 ..;;I $D(@$$^W4GL("P1EZ")@(NN)) S OK=0 Q
 ..I $D(@$$^W4GL("P1EZI")@(NN)) S OK=0 Q
 ..I $$SUGA^W3TREE="T",$D(@$$^W4GL("P1EZA")@(NN)) S OK=0 Q
 ..I $$SUGA^W3TREE="A",$D(@$$^W4GL("P1EZT")@(NN)) S OK=0 Q
 .
 .N SRCH S SRCH=$G(%ARG("SEARCHTREE"))
 .I SRCH?1N.N,NN=SRCH G TREEOPT
 .I SRCH?1N.N," "_$$NMTREE(NN)_" "'[(" "_SRCH_" "),NN'=SRCH Q
 .I SRCH'?.P,$$NMTREE(NN)'[$$INVH^%L1FRM(SRCH),NN'=SRCH Q
 .S II=II+1
TREEOPT .W "<option value="""_NN_""""
 .I $$PARENT,NN=$$PARENT W " selected=""selected"""
 .I '$$PARENT,$G(FIRSTREE),II=1 W " selected=""selected"""
 .W " >"_$$RPL^%L1FRM($J(NN,6)," ","&nbsp;")_" "_$$H2U^%L1FRM($$NMTREE(NN))_"</option>",!
 W "</select>",!
 Q
 ;
NMTREE(NN) ;
 Q $P($G(@$$^W4GL("PAR")@(NN)),"**")
 ;
NMSET(CD) D TMPEZ
 N CDN S CDN=$E(CD,2,5)
 Q $P($G(@$$^W4GL("P1SETA")@(CDN)),"\")
 ;
COLSET(CD) D TMPEZ
 N CDN S CDN=$E(CD,2,5)
 Q $P($G(@$$^W4GL("P1SETA")@(CDN)),"\",2)
 ;
 ;
SWAP(CD,DRC) ;
 D GETPARENT,TMPEZ D CRGL1(PARENT)
 S NST=$$GETPN(CD)
 S NST0=$O(@GL1@(NST),DRC) Q:'NST0
 S CD0=$G(@GL1@(NST0))
 S @GL1@(NST0)=CD
 S @GL1@(NST)=CD0
 S $P(@TMPEZ@(PARENT,CD0),">")=NST
 S @TMPEZ@(PARENT,CD0,"CUR")=1
 S $P(@TMPEZ@(PARENT,CD),">")=NST0
 N MH,QN
 ;
 S QN=$G(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"QN",CD))
 S MH=$G(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"MH",CD))
 S ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"QN",CD)=$G(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"QN",CD0))
 S ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"MH",CD)=$G(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"MH",CD0))
 S ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"QN",CD0)=QN
 S ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,"MH",CD0)=MH
 S @GL1@(NST0,"CUR")=1
 Q
 ;
GETPN(CD) ;
 D TMPEZ,GETPARENT
 Q +$G(@TMPEZ@(PARENT,CD))
 ;
CLEAR ;
 D GL1 N N S N="" F  S N=$O(@GL1@(N)) Q:N=""  K ^(N,"CUR")
 Q
 ;
CRGL1(PARENT) ; --- SIDUR SETIM BETOH TREE
 D GETPARENT,TMPEZ,GL1,GL2 K @GL1,@GL2
 N SET,NP,I S I=1
 ;
 S SET="" F  S SET=$O(@TMPEZ@(PARENT,SET)) Q:SET=""  D
 .S NP=+$G(^(SET)) ; -- MISP SIDURI
 .I $D(@GL2@(NP)) S NP=1000+I,I=I+1
 .S @GL2@(NP)=SET
 ;
 S I=0
 S NP="" F  S NP=$O(@GL2@(NP)) Q:NP=""  D
 .N SET S SET=$G(^(NP)) Q:SET=""
 .S I=I+1,@GL1@(I)=SET S $P(@TMPEZ@(PARENT,SET),">")=I
 ;
 K @GL2
 Q
 ;
 ;
TMPEZ S TMPEZ="^[$$^W3MAIN]TMPEZ($$^%W1JB)" ; -- COPY ^P1EZT OR ^P1EZA
 Q
 ;
GETPARENT S PARENT=$$GETP^%W1PRM("PARENT") ; --- MAIN ITEM
 Q
 ;
CRGLS(SET) ; -- > P1SETA - > GLS ; ---  SIDUR PRITIM BETOH SET
 N GL,GL2
 S GL=$$^W4GL("P1SETA")
 S GLS="^[$$^W3MAIN]TMPSET($$^%W1JB)"
 S GL2="^[$$^W3MAIN]TMPSET2($$^%W1JB)"
 K @GLS,@GL2
 N N,NP,I,PRT S I=1
 S PRT="" F  S PRT=$O(@GL@(SET,PRT)) Q:PRT=""  D
 .S NP=+$G(^(PRT))
 .I $D(@GL2@(NP)) S NP=1000+I,I=I+1
 .S @GL2@(NP)=PRT
 S I=0
 S NP="" F  S NP=$O(@GL2@(NP)) Q:NP=""  D
 .N PRT S PRT=$G(^(NP)) Q:PRT=""
 .S I=I+1,@GLS@(I)=PRT
 .S @GL@(SET,PRT)=I
 K @GL2
 Q
 ;
SETMHQ(PARENT,PAR,IND,VL) ;
 I $G(NRZ)="" S NRZ=1
 S VL=$$SPA^%L1FRM(VL)
 S VL=$$RPL^%L1FRM(VL,"&nbsp;","")
 S VL=$TR(VL,"~","")
 S ^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,IND,PAR)=VL
 Q
 ;
TMPMHQ(PARENT,PAR,IND) ;
 I $G(PARENT)="" Q ""
 I $G(PAR)="" Q ""
 I $G(IND)="" Q ""
 Q $G(^[$$^W3MAIN]TMPMHQ($$^%W1JB,PARENT,IND,PAR))
 ;
GETQN(PRM) ;
 N PARENT,PAR,VL
 S PARENT=$P(PRM,";")
 S PAR=$P(PRM,";",2)
 Q $$TMPMHQ(PARENT,PAR,"QN") ;
 ;
SETQN(PRM) ;
 N PARENT,PAR,VL
 S PARENT=$P(PRM,";")
 S PAR=$P(PRM,";",2)
 S VL=$P(PRM,";",3)
 D SETMHQ(PARENT,PAR,"QN",VL)
 Q
 ;
SETMH(PRM) ;
 N PARENT,PAR,VL,COMP
 S PARENT=$P(PRM,";")
 S PAR=$P(PRM,";",2)
 S VL=$P(PRM,";",3)
 S COMP=$P(PRM,";",4)
 S COMP=$S(COMP:"",1:"NO")
 S VL=VL_";"_COMP
 D SETMHQ(PARENT,PAR,"MH",VL)
 Q
 ;
NOMSET(SET) ;
 I $E(SET)="A" S SET=$E(SET,2,10)
 Q SET
 ;
PARENT(STAM) ;
 I $G(%ARG("PARENT")) Q %ARG("PARENT")
 Q $$GETP^%W1PRM("PARENT")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
