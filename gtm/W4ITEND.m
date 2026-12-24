W4ITEND(CD) ; [ 19.01.23 19:13 ] [ 23.11.18 12:28 ] [ 22.11.18 11:54 ] 
 I $G(CD)="" Q "NO"
 N DT S DT=$$^W4DZ
 I $G(@$$^W4GL("PRTEND")@(DT,CD))'?1N.N Q "NO"
 Q $G(@$$^W4GL("PRTEND")@(DT,CD))
 ;
SET(CD,QN)
 D PUT^%W3DEB("W4ITEND-SET","CD=CD & QN=QN")
 I $G(CD)="" Q
 N DT S DT=$$^W4DZ
 I $G(@$$^W4GL("PRTEND")@(DT,CD))'?1N.N Q
 N VL S VL=$G(@$$^W4GL("PRTEND")@(DT,CD))
 N RM S RM=VL-QN I RM<0 S RM=0
 S @$$^W4GL("PRTEND")@(DT,CD)=RM
 Q
 ;
SETSH(SH,QN) ;
 D PUT^%W3DEB("W4ITEND-SETSH","SH=SH & QN=QN")
 N EX2K S EX2K=$$EX2KITCH^W3HZMST(JB,SH)
 D PUT^%W3DEB("W4ITEND-SETSH","EX2K=EX2K")
 I $$QN1(QN)<0,EX2K Q
 N CD S CD=$$CDST^W3HZMST(JB,SH)
 N QNOLD S QNOLD=$$QNST^W3HZMST(JB,SH)
 D PUT^%W3DEB("W4ITEND-SETSH","CD=CD & QNOLD=QNOLD")
 I CD="" Q
 I QN="-" S QN=0
 D SET(CD,$$QN1(QN)-$$QN1(QNOLD))
 Q
 ;
MSG(PRM,QNNEW,NOMAIN) ;
 D PUT^%W3DEB("W4ITEND-MSG","PRM=PRM & QNNEW=QNNEW & NOMAIN=NOMAIN")
 N A,CD,CD1,CDT,QNOLD,QNO,QN1,ITRA1,ITRAT,STOLD
 S MSG="",QNOLD=0
 N UR S UR=$$UR^W4MENU
 N TMPTFUR D TMPTFUR^W4HZTSF(UR)
 I QNNEW["*" S QNNEW=$$^W4QNR(QNNEW)
 ;
 I $$^W4AIN,$G(NOMAIN)'="NOCHK" D CHKQN(PRM,QNNEW) I MSG'="" Q MSG
 ;
 I PRM["CD=" D
 .S CD=$P(PRM,"CD=",2)
 ;
 I PRM["SH=" D
 .S SH=$P(PRM,"SH=",2)
 .S CD=$$CDST^W3HZMST(JB,SH)
 ;
 I PRM["SH=" D
 .S QNOLD=$$QNST^W3HZMST(JB,SH)
 .S QNOLD=$$QN1(QNOLD)
 .S SH1=SH F  S SH1=$O(@$$^W4TMPORD@(SH1)) Q:SH1=""  I SH1 S A=$G(^(SH1)) Q:'$$LV^W4HZTSF(A)  D
 ..S OLD($$CD^W4HZTSF(A))=$$QN1(A)
 .
 .I $D(@TMPTFUR)<10,$D(OLD)>9 D
 ..F SH1=SH+1:1 Q:'$D(@$$^W4TMPORD@(SH1))  S A=$G(^(SH1)) Q:'$$LV^W4HZTSF(A)  D
 ...S QNO=$P(A,"~",5),CDT=$P(A,"~",2)
 ...S ITRAT=$$W4ITEND(CDT) Q:ITRAT="NO"
 ...I QNO["*",(QNNEW-QNOLD)*$P(QNO,"*",2)>ITRAT S MSG(CDT)=ITRAT
 ...I QNO'["*",'$$PREZATI^W3HZMST(JB,SH1)!$$^W4MULTY,(QNNEW-QNOLD)*QNO>ITRAT S MSG(CDT)=ITRAT
 ;
 I $G(CD)="" Q ""
 ;
 I '$G(NOMAIN) D
 .S QNNEW=$$QN1(QNNEW)
 .N ITRA S ITRA=$$^W4ITEND(CD) I ITRA="NO" Q
 .I QNNEW-QNOLD>ITRA S MSG(CD)=ITRA 
 ;
 N N S N="" F  S N=$O(@TMPTFUR@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S CD1=$P(A,"~"),QN1=$G(^(N,"QN")) Q:'QN1
 .S ITRA1=$$W4ITEND(CD1) Q:ITRA1="NO"
 .I QN1-$G(OLD(CD1))>ITRA1 S MSG(CD1)=ITRA1
 ;
 I $D(MSG)>9 D
 .S MSG="ITEMREMAINDER;"
 .S N="" F  S N=$O(MSG(N)) Q:N=""  D
 ..S MSG=MSG_"&PRT"_N_"="_MSG(N)
 ;
 Q MSG
 ;
 ;
QN1(QN) ;
 I QN["*" D
 .N QN1,QN2,QN3
 .S QN1=$P(QN,"*")
 .S QN2=$P(QN,"*",2) I QN2="" S QN2=1
 .S QN3=$P(QN,"*",3)
 .I QN3="" S QN3=1
 .S QN=QN1*QN2*QN3
 Q QN
 ;
SHOW ;
 W "<div align=""center"" >",!
 W "<span "
 W " style=""font-size:"_$$^W3FSZ(14)_""""
 W ">"_$$^%W1DICT("ITEMSLISTTOBEENDED")_"</span>",!
 W "<br>",!
 ;
 W " <table dir="""_$$^%W1DIR_""" width=""80%"">",!
 ;
 W "  <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W "  ;color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W "  >"
 W "   <th width=""15%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "   <th width=""65%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "   <th width=""20%"">"_$$^%W1DICT("ITRA")_"</th>"
 W " </tr>",!
 ;
 N N,ITRA,CD
 S N="" F  S N=$O(%ARG(N)) Q:N=""  D
 .S CD=$P(N,"PRT",2) Q:'CD
 .D SHOWLINE(CD,$G(%ARG(N)),1)
 ;
 N P1DZ S P1DZ=$$^W4DZ
 S N="" F  S N=$O(@$$^W4GL("PRTEND")@(P1DZ,N)) Q:N=""  D
 .I $D(%ARG("PRT"_N)) Q
 .S ITRA=$G(^(N))
 .D SHOWLINE(N,ITRA)
 W " </table>",!
 W "<br>"
 W "<input type=""button"" class=""btn"" value="""_$$^%W1DICT("CLOSE")_""" "_$$^W4TOUCH_"=""CloseRm()"" />",!
 W "</div>",!
 Q
 ;
SHOWLINE(CD,ITRA,PR) ;
 N STYLE S STYLE=""
 I $G(PR) S STYLE=" style=""border:solid 2px red;font-weight:bold"" "
 E  S STYLE=" style=""font-weight:bold"" "
 W "  <tr "
 W " >"
  W " <td "_STYLE_"> "_CD_" </td>"
  W " <td "_STYLE_"> "_$$H2U^%L1FRM($$SHEM^W4P(CD))_" </td>"
  W " <td align=""center"" "_STYLE_"> "_ITRA_" </td>"
 W "  </tr>",!
 Q
 ;
CHKQN(PRM,QN) ;
 N (JB,%ARG,%REM,PRM,QN,MSG)
 D PUT^%W3DEB("W4ITEND-CHKQN","PRM=PRM & QN=QN")
 S MSG="",NSET=""
 N STPAR0 S STPAR0=$$^W4RSTPAR
 N QN0 S QN0=+$P(STPAR0,"~",5)
 N I0 S I0=1
 ;
 I PRM["CD=" D
 .S STPAR40=$$GET^%W1PRM("STPAR40")
 .S SET=$P(STPAR40,";") Q:$E(SET)'="A"
 .S NSET=$E(SET,2,10) Q:NSET'?1N.N
 ;
 I PRM["SH=" D
 .N SH S SH=$P(PRM,"SH=",2)
 .F I=SH:-1:0 Q:'$D(@$$^W4TMPORD@(I))  Q:$P($G(^(I)),"~",2)?1"A"1N.N
 .N SET S SET=$P($G(^(I)),"~",2) Q:$E(SET)'="A"
 .S NSET=$E(SET,2,10)
 ;
 Q:'NSET
 ;
 ;
 N MAXQN S MAXQN=$$QNMAXN^W3SET(NSET) Q:'MAXQN
 S EQ=$$EQ^W3SET(NSET)
 I '$$^W4MULTY S MAXQN=QN0*MAXQN
 D PUT^%W3DEB("W4ITEND-CHKQN","MAXQN=MAXQN&EQ=EQ")
 ;
 N TOTQN S TOTQN=0,CD="-"
 ;
 N A,I,QNORD
 F I=1:1 Q:'$D(@$$^W4TMPORD@(I))  D
 .S A=$G(^(I))
 .N CDORD S CDORD=$P(A,"~",2) Q:CDORD=""
 .Q:$$LV^W3HZMST(A)>0
 .I $$QNR^W3HZMST(JB,I)<0 Q
 .Q:$E(CDORD)="A"  Q:CDORD["-C"
 .S QNORD=$$ITRAST^W3HZMST(JB,I)
 .I QNORD["*" S QNORD=QNORD*$P(QNORD,"*",2)
 .;
 .I $D(@$$^W4GL("P1SETA")@(NSET,CDORD)) S TOTQN=TOTQN+QNORD ;;S ^DB(CDORD)=QNORD_"\"_TOTQN
 ;
 I TOTQN+QN>MAXQN,EQ'=2 S MSG="QNTOOMUCH"
 D PUT^%W3DEB("W4ITEND-CHKQN","MSG=MSG")
 Q
 ;
STATUS(STAM) ;
 N N,DT,ST,A S DT=$$^W4DZ,ST=""
 S N="" F  S N=$O(@$$^W4GL("PRTEND")@(DT,N)) Q:N=""  D
 .S A=$G(^(N))
 .S ST=ST_N_":"_A_";"
 S ST=$E(ST,1,$L(ST)-1)
 Q ST
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
