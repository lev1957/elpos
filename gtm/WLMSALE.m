WLMSALE(PRM) ; [ 28.09.25 21:12 ] [ 23.09.25 19:45 ] [ 08.09.25 10:04 ] 
 N (PRM,JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D PUT^%W1PRM("MVC","LM")
 ;
 I $G(%ARG("MVC"))="LM" D
 .N LK,LK1,NKD0,NKD
 .S LK=$$LKMCARD^W3HZMST(JB)
 .S LK1=$$LKMNAME^W3HZMST(JB)
 .S NKD0=$$LKMNKD^W3HZMST(JB)
 .S NKD=$$TSHL^W3HZMST(JB)-$$LKMBON^W3HZMST(JB)+NKD0
 .
 .W "<p align=""center"">",!
 . W $$^%W1DICT("CLMNKD",LK_"<>"_LK1_"<>"_NKD)
 .W "</p>",!
 ;
 N SIGNIT
 S SIGNIT="SIGNCLUBSALEITEM"
 ;
 W "<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"_$$^%W1DICT(SIGNIT)_"</span>",!
 W "<br><br>",!
 W " <table id=""TbMvc"" width=""90%"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""7"">",!
 W "  <tr class=""tblordhd"">"
 W "   <th width=""40%"">"_$$^%W1DICT("NAME")_"</th>",!
 ;
 W "   <th>"_$$^%W1DICT("QUANT")_"</th>",!
 ;
 W "   <th>"_$$^%W1DICT("NORMALPRICE")_"</th>",!
 W "   <th>"_$$^%W1DICT("SALEPRICE")_"</th>",!
 W "   <th>"_$$^%W1DICT("DIFFERENCE")_"</th>",!
 W "   <th>"_$$^%W1DICT("EREHNKD")_"</th>",!
 ;
 W "   <th>"_$$^%W1DICT("SIGN")_"</th>",!
 W "  </tr>",!
 ;
 I $G(%ARG("MTN")) D MTN G ETB
 ;
 S GL=$$GL
 S NMB=$$GETP^%W1PRM("NMB")
 ;
 I NMB D
 .S I=0
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D VIB(N)
 ;
 D PUT^%W1PRM("WASLMVC",1)
 ;
ETB W " </table>",!
 W "<br>",!
 D ^W4SBMBCK("AddMvcLM()")
 W "</div>",!
 ;
 Q
 ;
 ;
MTN ;
 N CD,NM,PRC,QN,TXT
 S CD=$P(PRM,"~")
 S NM=$$CNWEB^%L1FRM($P(PRM,"~",2))
 S PRC=$J($P(PRM,"~",3),2,2)
 S QN=$P(PRM,"~",4)
 S TXT="0~"_CD_"~"_$P(PRM,"~",2)_"~"_PRC_"~"_QN
 D SETMVC^W3ST("TXT","MVCLM")
 W "  <tr>"
 W "   <td id=""nm"_CD_""">"_$$H2U^%L1FRM(NM)_"</td>"
 ;
 I $$^W6 D TDPIC(CD)
 ;
 W "   <td id=""qn"_CD_""" align=""center"">"_QN_"</td>"
 N SUMN S SUMN=$$MH^W4P(CD)*QN
 N SUMM S SUMM=PRC*QN
 W "   <td id=""cost"_CD_""">"_$J(SUMN,2,2)_"</td>"
 W "   <td id=""prc"_CD_""" style=""color:green;text-align:center"">"_$J(SUMM,2,2)_"</td>"
 W "   <td id=""dif"_CD_""" style=""color:red;text-align:center"">"_$J(SUMM-SUMN,2,2)_"</td>"
 ;
 W "   <td align=""center""><input type=""radio"" name=""rad"_CD_""" >"
 W "   </td>"
 W "  </tr>",!
 Q
 ;
 ;
GET(RKVZ,STR) ;
 Q $$GET2^W3MVC($G(RKVZ),$G(STR))
 ;
 ;
VIB(N,US)
 N (JB,%ARG,N,OKVIB,US)
 ;
 S OKVIB=0
 S NMB=$$GETP^%W1PRM("NMB")
 S GL=$$GL
 S A=$G(@GL@(N))
 S DT1=$$^%L1DC($$GET("DAT1",A),3)
 S DT2=$$^%L1DC($$GET("DAT2",A),3)
 S DZ=$$^W4DZ
 ;
 I DZ<DT1!(DZ>DT2) Q
 I $$WASLMVC Q
 ;
 S THUM=$$GET("THUM",A)
 I $$^W4MSL(NMB),THUM=1!(THUM=3) Q
 I $$^W4MSD(NMB),THUM=2 Q
 I '$$^W6,THUM=3 Q
 ;
 S CHK=$$GET("ISHUR",A) ; -- BHIRA AUTOMATIT
 ;
 S LKMCARD=$$LKMCARD^W3HZMST(JB)
 N BG S BG=$$LASTLMVC
 S TOT=$$TOTORD^W4GETSUM(JB,"","",BG)+$$LKMNKD^W3HZMST(JB)
 ;
 S SUMMVC=$$GET("SUMMVC",A) I TOT<SUMMVC Q
 S OKVIB=1
 I $G(US) Q
 ;
 S CD=$$GET("CDMTN",A)
 S QN=$$GET("KAMMTN",A)
 S MH=$J($$MH^W4P(CD)*QN,2,2)
 S PRC=$P(A,"\",6)
 S NM=$$SHEM^W4P(CD)
 ;
 D TRMTN(N,CD,QN,SUMMVC,MH,PRC,NM,CHK)
 Q
 ;
 ;
TRMTN(N,CD,QN,SUMMVC,MH,PRC,NM,CHK)
 W "<tr id=""tr"_N_""" >" 
  W "<td style=""padding-right:10px"">"_$$H2U^%L1FRM(NM)_"</td>"
  I $$^W6 D TDPIC(CD)
  W "<td>"_QN_"</td>"
  W "<td>"_MH_"</td>"
  W "<td id=""mhmvc"_N_""">"_PRC_"</td>"
  ;
  W "<td dir=""LTR"" style=""text-align:right;color:red"">"
   W $J(PRC-MH,2,2)
  W "</td>"
  ;
  W "<td dir=""LTR"" style=""text-align:right;color:red"">"
   W $J(SUMMVC,0,0)
  W "</td>"
  ;
  W "<td align=""center"" >"
   D ^W4LBLRAD("lbl"_N,"sign"_N,$G(CHK))
  W "</td>" 
 W "</tr>",!
 Q
 ;
 ;
TDPIC(CD) ;
 N HG,WD S HG="55px",WD="60px"
 N PIC S PIC=$P($$GETPIC^W3ENTER(CD),"~",2)
 W "<td align=""center"" "
  W "   >" 
   W "  <img src="""_PIC_""" width="""_WD_""" height="""_HG_""" " ; -- WAS 100%
   W "  style=""border:2px solid grey;cursor:pointer"" "
   W "  />"
 W "</td>",!
 Q
 ;
 ;
GL()
 Q $$^W4GL("WLMVC")
 ;
US(TOT) ;
 I $$GET^%W1PRM("WASLMVC") Q 0
 N LKMCARD S LKMCARD=$$LKMCARD^W3HZMST(JB)
 I 'LKMCARD Q 0
 N GL,OKVIB S GL=$$GL
 S OKVIB=0
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D VIB(N,1) Q:OKVIB
 Q OKVIB
 ;
 ;
ADDMVC(PRM) ;
 N (JB,%ARG,PRM)
 N GL S GL=$$GL
 S OK=0
 F I=1:1:$L(PRM,";")-1 D
 .S N=$P(PRM,";",I) Q:'N 
 .S A=$G(@GL@(N))
 .S SUMMVC=$$GET("SUMMVC",A)
 .;;S ^AA("WLMSALE-ADDMVC",N,"A")=A
 .S ST=$$STMTN(A) Q:ST=""
 .;;S ^AA("WLMSALE-ADDMVC",N,"ST")=ST
 .S $P(ST,"~",7-1)=$$TV^%W1DICT($$^%W1LNG,"LMVC")
 .S $P(ST,"~",17-1)="LMVC"
 .S LAST=$O(@$$^W4TMPORD@(99999),-1)+1
 .S ST=$$CNWEB^%L1FRM(ST)
 .S @$$^W4TMPORD@(LAST)="0~"_ST,OK=1
 .S @$$^W4TMPORD@("LKM","BON")=$G(@$$^W4TMPORD@("LKM","BON"))+$J(SUMMVC,0,0)
 ;
 S @$$^W4TMPORD@("LMVC")=$H
 Q OK
 ;
 ;
WASLMVC()
 N LAST S LAST=$O(@$$^W4TMPORD@(99999),-1)
 I $$LASTLMVC'<LAST Q 1
 Q 0
 ;
STMTN(A) ; 
 N ST 
 S ST=$$GET("CDMTN",A)_"~"_$$CLWEB^%L1FRM($$GET("NMMTN",A))
 N MHMTN S MHMTN=$$GET("MHMTN",A)
 N KAMMTN S KAMMTN=$$GET("KAMMTN",A)
 I KAMMTN,MHMTN'["%" S MHMTN=$J(MHMTN/KAMMTN,5,5)
 ;
 I MHMTN["%" D
 .S MHMTN=$$TOTORD^W4GETSUM(JB)*MHMTN*.01
 .I MHMTN>0 S MHMTN=-MHMTN
 .S MHMTN=$J(MHMTN,2,2)
 .S KAMMTN=1
 ;
 S ST=ST_"~"_MHMTN_"~"_KAMMTN
 Q ST 
 ;
 ;
CLRMVC ;
 N I F I=1:1 Q:'$D(@$$^W4TMPORD@(I))  D
 .I $$LMVC^W3HZMST(JB,I) D DELROW^W3HZORD("LV0"_I)
 K @$$^W4TMPORD@("LMVC")
 K @$$^W4TMPORD@("LKM","BON")
 D KILL^%W1PRM("LMVC")
 Q
 ;
TESTMVC ;
 N OK S OK=0
 N I F I=1:1 Q:'$D(@$$^W4TMPORD@(I))  D  Q:OK
 .I $$LMVC^W3HZMST(JB,I) S OK=I
 I OK,'$D(@$$^W4TMPORD@("LMVC")) S ^("LMVC")=$H
 Q
 ;
 ;
LASTLMVC() ;
 N N,OK S OK=0
 S N="" F  S N=$O(@$$^W4TMPORD@(N),-1) Q:N=""  I N D  Q:OK
 .I N,$$LMVC^W3HZMST(JB,N) S OK=N
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
