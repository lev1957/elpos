W4SALE(MVC) ; [ 19.11.24 11:17 ] [ 11.04.24 05:26 ] [ 23.01.24 14:24 ] 
 N (MVC,JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"_$$^%W1DICT("SIGNSALEITEM")_"</span>",!
 W "<br><br>",!
 D ^W4SBMBCK("AddMvc"_MVC_"()")
 W "<br>",!
 ;
 W " <table id=""TbMvc"" width=""90%"" dir="""_$$^%W1DIR_""" border=""0"" cellspacing=""0"" cellpadding=""7"">",!
 W "  <tr class=""tblordhd"">"
 W "   <th width=""40%"">"_$$^%W1DICT("NAME")_"</th>",!
 W "   <th>"_$$^%W1DICT("NORMALPRICE")_"</th>",!
 W "   <th>"_$$^%W1DICT("SALEPRICE")_"</th>",!
 W "   <th>"_$$^%W1DICT("DIFFERENCE")_"</th>",!
 W "   <th>"_$$^%W1DICT("SIGN")_"</th>",!
 W "  </tr>",!
 ;
 D PUT^%W1PRM("MVC",MVC)
 S GL=$$GL(MVC)
 S NMB=$$GETP^%W1PRM("NMB") Q:'NMB
 ;
 S I=0
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D VIB(N,MVC)
 ;
ETB W " </table>",!
 D PUT^%W1PRM("WASMVC3",1)
 W "<br>",!
 D ^W4SBMBCK("AddMvc"_MVC_"()")
 W "</div>",!
 Q
 ;
 ;
GET(RKVZ,STR,MVC) ;
 I $G(MVC)=3,RKVZ="SET1" Q $P(STR,"\",1)
 I $G(MVC)=3,RKVZ="SQN" Q $P(STR,"\",2)
 I $G(MVC)=3,RKVZ="SET2" Q $P(STR,"\",3)
 I $G(MVC)=3,RKVZ="PRC" Q $P(STR,"\",4)
 I $G(MVC)=3,RKVZ="DAT1" Q $P(STR,"\",5)
 I $G(MVC)=3,RKVZ="DAT2" Q $P(STR,"\",6)
 Q ""
 ;
 ;
VIB(N,MVC)
 I '$$USVIB(N,MVC) Q
 ;
 N A S A=$G(@GL@(N,1))
 S SET2=$$GET("SET2",A,MVC)
 ;
 S PRC=$$GET("PRC",A,MVC)
 ;
 N GLSET S GLSET=$$^W4GL("P1SETM")
 N CD S CD="" F  S CD=$O(@GLSET@(SET2,CD)) Q:CD=""  D
 .S MH=$J($$MH^W4P(CD),2,2)
 .S NM=$$SHEM^W4P(CD)
 .D TRMTN(N,CD,MH,PRC,NM)
 W "<tr><td colspan=""6""><hr></td></tr>",!
 Q
 ;
 ;
USVIB(N,MVC) ;
 N (JB,%ARG,N,MVC)
 N GL S GL=$$GL(MVC) ; -- W4MVC3
 N A S A=$G(@GL@(N,1))
 N DT1,DT2,DZ,THUM,SET1,SET2,NMB
 ;
 S DT1=$$^%L1DC($$GET("DAT1",A,MVC),3)
 S DT2=$$^%L1DC($$GET("DAT2",A,MVC),3)
 S DZ=$$^W4DZ
 ;
 I DZ<DT1!(DZ>DT2) Q 0
 ;
 S THUM=$$GET("THUM",A,MVC)
 S NMB=$$GETP^%W1PRM("NMB")
 I NMB,$$^W4MSL(NMB),THUM=1 Q 0
 I NMB,$$^W4MSD(NMB),THUM=2 Q 0
 ;
 S PRC=$$GET("PRC",A,MVC)
 ;
 N LKHN,SUGL S LKHN="",SUGL=""
 S LKHN=$$LKHN^W3HZMST(JB)
 I $L(LKHN)>3,$D(@$$^W4GL("PARLKH")@(LKHN)),$G(@$$^W4PRM@("NOLKMVC1")) Q 0
 I $L(LKHN)>3 S SUGL=$$SUGL^W4L(LKHN) I SUGL,$D(@$$^W4GL("PARSLK")@(SUGL)),$G(@$$^W4PRM@("NOLKMVC1")) Q 0
 ;
 S SET1=$$GET("SET1",A,MVC)
 S SET2=$$GET("SET2",A,MVC)
 S QNMVC=$$GET("SQN",A,MVC)
 ;
 N SQN S SQN=$$SQN(SET1,MVC,QNMVC,PRC)
 I SQN<QNMVC Q 0
 Q 1
 ;
 ;
TRMTN(N,CD,MH,PRC,NM)
 W "<tr id=""tr"_N_"-"_CD_""" >" 
  W "<td>"_$$H2U^%L1FRM(NM)_"</td>"
  W "<td>"_$J(MH,2,2)_"</td>"
  W "<td>"_$J(PRC,2,2)_"</td>"
  W "<td dir=""LTR"" style=""text-align:right;color:red"">"
   W $J(PRC-MH,2,2)
  W "</td>"
  W "<td align=""center"">"
   D LBLCHK("lbl"_N_"-"_CD,"sign"_N_"-"_CD)
  W "</td>" 
 W "</tr>",!
 Q
 ;
 ;
SQN(SET,MVC,QNMVC,PRC) ;
 I $G(SET)="" Q 0
 N A,CD,LV,QN
 N SQN S SQN=0
 N TMPORD S TMPORD=$$^W4TMPORD
 N NP S NP="" F  S NP=$O(@TMPORD@(NP)) Q:NP=""  I NP D
 .S A=$G(^(NP))
 .S LV=$$LV(A),CD=$$CD(A),QN=$$QN(A)
 .I LV=0,CD,$D(@$$^W4GL("P1SETM")@(SET,CD)) S SQN=SQN+QN
 .
 .I $$MVCST(A)=("MVC"_MVC) D
 ..N QNST S QNST=$P(A,"~",5) S:'QNST QNST=1
 ..I $G(PRC)'["%" S SQN=$S($G(QNMVC):SQN-(QNMVC*QNST),1:0)
 ..I SQN<0 S SQN=0
 Q SQN
 ;
 ;
SSUM(SET,MVC,STMVC) ;
 N PR S PR=0
 N SQN S SQN=0
 N SSQN S SSQN=0
 I $G(SET)="" Q 0
 N CD,LV,SUM
 N SSUM S SSUM=0
 N SSSUM S SSSUM=0
 N SIZL S SIZL=0
 N QNMVC S QNMVC=$$GET("SQN",STMVC,MVC)
 N PRCMVC S PRCMVC=$$GET("PRC",STMVC,MVC)
 N PRCMVC1 S PRCMVC1=$TR(PRCMVC,"=","")
 ;
 N TMPORD S TMPORD=$$^W4TMPORD
 ;
 N NP S NP="" F  S NP=$O(@TMPORD@(NP)) Q:NP=""  I NP D
 .N A S A=$G(^(NP))
 .N QN S QN=$$QN(A)
 .S LV=$$LV(A),CD=$$CD(A),SUM=QN*$$PRC(A)
 .I PR,SUM<0 S PR=0 Q
 .S PR=0
 .
 .I LV=0,CD,$D(@$$^W4GL("P1SETM")@(SET,CD)) D
 ..S SSSUM=SSSUM+SUM
 ..S SSQN=SSQN+QN
 ..
 ..I PRCMVC["=",SQN'<QNMVC Q
 ..
 ..I PRCMVC["=",SQN+QN>QNMVC D
 ...N QN1 S QN1=SQN+QN-QNMVC
 ...N QN2 S QN2=SSQN#QNMVC
 ...N IZL S IZL=QN1*$$PRC(A)
 ...N IZL2 S IZL2=QN2*$$PRC(A)
 ...;
 ...S SIZL=IZL2
 ...S SUM=SUM-IZL
 ...S QN=QN-QN1
 ..S SQN=SQN+QN
 ..S SSUM=SSUM+SUM
 .
 .I $$MVCST(A)=("MVC"_MVC) D
 ..I PRCMVC["=" D
 ...S SSUM=SSSUM-(PRCMVC1*QN)+($$PRC(A)*QN),SSSUM=SSUM
 ..I PRCMVC'["=" S SSUM=0 Q
 ..;
 ..S SQN=SQN-QNMVC
 ..S SSQN=SSQN#QNMVC I SSQN'>0 S SIZL=0
 ..I SQN'>0 S SQN=0,SSUM=0
 ..S PR=1
 ;
 S SIZL=SIZL
 I PRCMVC["=",SSUM<PRCMVC1 S SSUM=SSUM+SIZL 
 Q SSUM
 ;
 ;
US(MVC) ;
 I '$G(MVC) Q 0
 N GL,HZM
 S GL=$$GL(MVC)
 I $G(GL)="" Q 0
 ;
 S HZM=$$GETP^%W1PRM("HZM")
 I HZM>0,$$CLOSE^W4HZMST(HZM) Q 0
 ;
 I $$GETP^%W1PRM("WASMVC3") Q 0
 ;
 N N,OK,PRC S OK=0
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D  I OK Q
 .N GL S GL=$$GL(MVC)
 .N A S A=$G(@GL@(N,1))
 .S PRC=$$GET("PRC",A,MVC)
 .I PRC<0!(PRC["=") Q
 .I $$USVIB(N,MVC) S OK=1
 Q OK
 ;
 ;
GL(MVC) ;
 S GL=$$^W4GL("W4MVC3")
 Q GL
 ;
LBLCHK(IDL,IDC) ;
 W "<input type=""checkbox"" id="""_IDC_""" style=""display:none"">"
 I '$G(RZ) S RZ=30
 W "<label id ="""_IDL_""" for="""_IDC_""" onClick=""ClickLblChk('"_IDL_"','"_IDC_"','"_RZ_"')"""">"
  I '$G(CHK) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
  I $G(CHK) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
 W "</label>"
 Q
 ;
 ;
ADDMVC(PRM) ;
 ;;N I,IND,N,A,ST,LAST,OK,MVC,NMMVC,QN,CD
 N (JB,%ARG,PRM)
 S OK=0,A=""
 S MVC=$$MVC
 ;
 F I=1:1:$L(PRM,";")-1 D
 .S IND=$P(PRM,";",I)
 .S N=$P(IND,"-"),CD=$P(IND,"-",2),NMMVC="" I 'N!'CD Q
 .S QN=1,SSUM=0,SQN=0,PRC=""
 .
 .I MVC=3 D
 ..S A=$G(@$$^W4GL("W4MVC3")@(N,1)),NMMVC=$G(@$$^W4GL("W4MVC3")@(N))
 ..S PRC=$$GET("PRC",A,MVC)
 ..N QNMVC S QNMVC=$$GET("SQN",A,MVC)
 ..I PRC<0!(PRC["=") D
 ...S SET1=$$GET("SET1",A,MVC)
 ...S SET2=$$GET("SET2",A,MVC)
 ...S SQN=$$SQN(SET1,MVC,QNMVC,PRC)
 ...S SSUM=$$SSUM(SET1,MVC,A)
 ...I QNMVC>0,SQN>0,SQN>QNMVC,PRC'["%" S QN=SQN\QNMVC
 .
 .S ST=""
 .I PRC'["%",PRC'["=" S ST=$$STMTN(CD,A,QN)
 .I PRC["%",SSUM>0 S ST=$$STMTNS(CD,A,SSUM,PRC)
 .I PRC["=",SSUM>0 S ST=$$STMTNE(CD,A,SSUM,QN)
 .Q:ST=""
 .;;S $P(ST,"~",7-1)=$$TV^%W1DICT($$^%W1LNG,"SALEITEM",NMMVC)
 .S $P(ST,"~",17-1)="MVC"_$$MVC
 .S $P(ST,"~",2)=""""_NMMVC_""" "_$$TV^%W1DICT($$^%W1LNG,"SALEDISCOUNT",NMMVC)
 .S LAST=$O(@$$^W4TMPORD@(99999),-1)+1
 .S @$$^W4TMPORD@(LAST)="0~"_ST,OK=1
 .;;S @$$^W4TMPORD@(LAST+1)="1~"_CD_"-C~"_$$TV^%W1DICT($$^%W1LNG,"SALEITEM",NMMVC)
 ;
 S @$$^W4TMPORD@("MVC"_$$MVC)=$H
 Q OK
 ;
 ;
STMTN(CD,A,QN) ; 
 N ST 
 S ST=CD_"~"_$$SHEM^W4P(CD)_"~"_$$GET("PRC",A,$$MVC)_"~"_QN
 Q ST 
 ;
 ;
STMTNS(CD,A,SUM,AH) ; 
 N ST 
 I AH>0 S AH=-AH
 N SUMAH S SUMAH=$J(SUM*AH*.01,2,2)
 S ST=CD_"~"_$$SHEM^W4P(CD)_"~"_SUMAH_"~1"
 Q ST 
 ;
 ;
STMTNE(CD,A,SUM,QN) ; 
 N ST 
 N MHMVC S MHMVC=$$GET("PRC",A,$$MVC)
 S MHMVC=$TR(MHMVC,"=","")
 N RZN S RZN=MHMVC-SUM
 S ST=CD_"~"_$$SHEM^W4P(CD)_"~"_RZN_"~"_QN
 Q ST
 ;
 ;
ITWASMVC(NP) ; ;
 ;;S ^AA("W4SALE-ITWASMVC","NP")=$G(NP)
 N TMPORD S TMPORD=$$^W4TMPORD
 N MVC S MVC=$$MVC I 'MVC Q 0
 N A,A1,C,NP1,LV,CD,QN,GL,SET,OK
 ;
 I '$$WASMVC(MVC) Q 0
 S OK=0
 ;
 I NP D
 .S A=$G(@TMPORD@(NP))
 .I $$MVCST(A)=("MVC"_MVC) Q
 .S LV=$$LV(A),CD=$$CD(A),QN=$$QN(A)
 .N N S N="",GL=$$GL(MVC) F  S N=$O(@GL@(N)) Q:N=""  D  Q:OK
 ..S C="",SET=""
 ..I MVC=3 S C=$G(@GL@(N,1)),SET=$$GET("SET1",C,MVC)
 ..I C=""!(SET="") Q
 ..I LV=0,CD,$D(@$$^W4GL("P1SETM")@(SET,CD)) D
 ...S NP1=NP F  S NP1=$O(@TMPORD@(NP1)) Q:NP1=""  I NP1 D  Q:OK
 ....S A1=$G(^(NP1)) I $$MVCST(A1)=("MVC"_MVC) S OK=NP1
 Q OK
 ;
 ;
MVC(STAM) ;
 Q +$$GETP^%W1PRM("MVC")
 ;
LV(A) ;
 Q $P(A,"~")
 ;
CD(A) ;
 Q $P(A,"~",2)
 ;
PRC(A) ;
 Q $P(A,"~",4)
 ;
QN(A) ;
 Q $P(A,"~",5)
 ;
MVCST(A) ;
 Q $P(A,"~",17)
 ;
WASMVC(MVC) ;
 N OK S OK=0
 N TMPORD S TMPORD=$$^W4TMPORD
 N A,N S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D  Q:OK
 .S A=$G(^(N))
 .I $$MVCST(A)[("MVC"_MVC) S OK=1
 Q OK
 ;
USAH(STAM) ;
 N (JB,%ARG)
 S SUMHZ=$$TOTORD^W4GETSUM(JB)
 S GLMVC=$$^W4GL("W3MVCSAH")
 S OKMVC=0
 S DZ=$$^W4DZ
 S NMB=$$GETP^%W1PRM("NMB")
 ;
 N N S N="" F  S N=$O(@GLMVC@(N)) Q:N=""  D  Q:OKMVC
 .S A=$G(@GLMVC@(N))
 .S DAT1=$P(A,"\",1) Q:'DAT1
 .S DAT2=$P(A,"\",2) Q:'DAT2
 .S DT1=$$^%L1DC(DAT1,3)
 .S DT2=$$^%L1DC(DAT2,3)
 .I DZ<DT1!(DZ>DT2) Q
 .S SUMMVC=$P(A,"\",3)
 .I SUMHZ<SUMMVC Q
 .S AH=$P(A,"\",4)
 .S THUM=$P(A,"\",5)
 .I NMB,$$^W4MSL(NMB),THUM=1 Q
 .I NMB,$$^W4MSD(NMB),THUM=2 Q
 .S OKMVC=N,OKMVC("AH")=AH
 ;
 S HNHAH=$$AHUZ^W3HZMST(JB)
 ;
 I '$G(OKMVC("AH"))!(HNHAH'<$G(OKMVC("AH"))) Q 0
 ;
 D PUT^W3HZMST(JB,"AHUZ",OKMVC("AH"))
 ;
 Q OKMVC
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
