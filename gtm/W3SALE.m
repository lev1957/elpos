W3SALE(PRM) ; [ 28.09.25 21:06 ] [ 19.11.24 13:27 ] [ 31.10.23 08:37 ] 
 N (PRM,JB,%ARG,%REM)
 D DEFNOMVC
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D PUT^%W3DEB("W3SALE","PRM=PRM")
 ;
 I PRM["COUP" D COUP(PRM) Q
 D PUT^%W1PRM("MVC",2)
 ;
 ;
 N SIGNIT
 S SIGNIT="SIGNSALEITEM"
 I $$NOMVC S SIGNIT="W6SIGNITEMS"
 W "<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"_$$^%W1DICT(SIGNIT)_"</span>",!
 W "<br><br>",!
 W " <table id=""TbMvc"" width=""90%"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""7"">",!
 W "  <tr class=""tblordhd"">"
 W "   <th width=""40%"">"_$$^%W1DICT("NAME")_"</th>",!
 I $$^W6 D
 .W "    <th>"_$$^%W1DICT("PICTURE")_"</th>"
 ;
 W "   <th>"_$$^%W1DICT("QUANT")_"</th>",!
 ;
 I '$$NOMVC D
 .W "   <th>"_$$^%W1DICT("NORMALPRICE")_"</th>",!
 .W "   <th>"_$$^%W1DICT("SALEPRICE")_"</th>",!
 .W "   <th>"_$$^%W1DICT("DIFFERENCE")_"</th>",!
 ;
 I $$NOMVC D
 .W "   <th>"_$$^%W1DICT("PRICE")_"</th>",!
 ;
 W "   <th>"_$$^%W1DICT("SIGN")_"</th>",!
 W "  </tr>",!
 ;
 I $G(%ARG("MTN")) D MTN G ETB
 ;
 S GL=$$^W4GL("W3MVC")
 S NMB=$$GETP^%W1PRM("NMB")
 ;
 I NMB D
 .S I=0
 .S N="" F  S N=$O(@GL@(2,N)) Q:N=""  I N D VIB(N,2)
 ;
 D PUT^%W1PRM("WASMVC2",1)
 ;
ETB W " </table>",!
 W "<br>",!
 D ^W4SBMBCK("AddMvc2()")
 W "</div>",!
 ;
 D CLEARNOMVC
 Q
 ;
 ;
COUP(PRM) ;
 D PUT^%W3DEB("W3MVC-COUP","PRM=PRM")
 N MVC
 S MVC=PRM
 W "<table border=""0"" dir="""_$$^%W1DIR_""" align=""center"" >"
  W "<tr><td colspan=""2"" style=""color:red;font-size:"_$$^W3FSZ(14)_""">"_$$H2U^%L1FRM($$GETHD^W3MVC(MVC))_"<td><tr>",!
  W "<tr>"
   W "<td colspan=""2"" align=""center"">"
   W " <input type=""text"" id=""salecode"" maxlength=""7"" size=""7"""
   W " onKeyPress=""if (event.keyCode==13) {SubmCoup('"_MVC_"')}"" "
   W "  style=""font-size:"_$$^W3FSZ(14)_""">"
   W "<td>",!
  W "</tr>",!
  W "<tr><td>&nbsp;</td><td>&nbsp;</td></tr>",!
  W "<tr><td align=""left"" width=""50%"">"
   D ROUNDBUT^%W1JS("submit",$$^%W1DICT("SUBMIT"),"SubmCoup('"_MVC_"')","color:green","wh,22")
  W "</td>",!
  W "<td>&nbsp;</td>"
  W "<td align=""right"">"
   D ROUNDBUT^%W1JS("backid",$$^%W1DICT("SKIP"),"Back('"_MVC_"')","color:red","wh,22")
  W "</td>",!
  W "</tr>",!
 W "</table>",!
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
 D SETMVC^W3ST("TXT","MVC2")
 W "  <tr>"
 W "   <td id=""nm"_CD_""">"_$$H2U^%L1FRM(NM)_"</td>"
 ;
 I $$^W6 D TDPIC(CD)
 ;
 W "   <td id=""qn"_CD_""" align=""center"">"_QN_"</td>"
 N SUMN S SUMN=$$MH^W3P(CD)*QN
 N SUMM S SUMM=PRC*QN
 I '$$NOMVC D
 .W "   <td id=""cost"_CD_""">"_$J(SUMN,2,2)_"</td>"
 .W "   <td id=""prc"_CD_""" style=""color:green;text-align:center"">"_$J(SUMM,2,2)_"</td>"
 .W "   <td id=""dif"_CD_""" style=""color:red;text-align:center"">"_$J(SUMM-SUMN,2,2)_"</td>"
 ;
 I $$NOMVC D
 .W "   <td id=""prc"_CD_""" style=""color:green;text-align:center"">"_$J(SUMM,2,2)_"</td>"
 ;
 W "   <td align=""center""><input type=""radio"" name=""rad"_CD_""" >"
 W "   </td>"
 W "  </tr>",!
 Q
 ;
 ;
GET(RKVZ,STR,MVC) ;
 I $G(MVC)=2 Q $$GET2^W3MVC($G(RKVZ),$G(STR))
 Q ""
 ;
 ;
VIB(N,MVC,CHKMVC)
 I MVC=2 S A=$G(@GL@(2,N))
 N DT1,DT2,DZ,THUM,TOT,CD,QN,MH,PRC,NM,CHK
 S DT1=$$^%L1DC($$GET("DAT1",A,MVC),3)
 S DT2=$$^%L1DC($$GET("DAT2",A,MVC),3)
 S DZ=$$^W4DZ
 I DZ<DT1!(DZ>DT2) Q
 S THUM=$$GET("THUM",A,MVC)
 I $$^W4MSL(NMB),THUM=1!(THUM=3) Q
 I $$^W4MSD(NMB),THUM=2 Q
 I '$$^W6,THUM=3 Q
 ;
 S CHK=$$GET("ISHUR",A,MVC)
 ;
 S TOT=$$TOTORD^W4GETSUM(JB)
 I MVC=2 S SUMMVC=$$GET("SUMMVC",A,MVC) I TOT<SUMMVC Q
 ;
 S CD=$$GET("CDMTN",A,MVC)
 S QN=$$GET("KAMMTN",A,MVC)
 S MH=$J($$MH^W4P(CD)*QN,2,2)
 S PRC=$P(A,"\",6)
 I PRC<MH,$G(CHKMVC) D PUT^%W1PRM("W3SALENOMVC",0) Q
 S NM=$$SHEM^W4P(CD)
 Q:$G(CHKMVC)
 ;
 D TRMTN(N,CD,QN,MH,PRC,NM,CHK)
 Q
 ;
 ;
TRMTN(N,CD,QN,MH,PRC,NM,CHK)
 W "<tr id=""tr"_N_""" >" 
  W "<td style=""padding-right:10px"">"_$$H2U^%L1FRM(NM)_"</td>"
  I $$^W6 D TDPIC(CD)
  W "<td>"_QN_"</td>"
  I '$$NOMVC W "<td>"_MH_"</td>"
  W "<td id=""mhmvc"_N_""">"_PRC_"</td>"
  ;
  I '$$NOMVC D 
  .W "<td dir=""LTR"" style=""text-align:right;color:red"">"
  . W $J(PRC-MH,2,2)
  .W "</td>"
  ;
  W "<td align=""center"" >"
   D ^W4LBLCHK("lbl"_N,"sign"_N,$G(CHK))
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
NOMVC() ;
 Q +$$GETP^%W1PRM("W3SALENOMVC")
 ;
 I $$^W6 Q 1
 Q $G(%ARG("NOMVC")) 
 ;
 ;
CLEARNOMVC ; 
 D KILL^%W1PRM("W3SALENOMVC") 
 Q 
 ;
DEFNOMVC ; 
 N N,NMB
 S NMB=$$GETP^%W1PRM("NMB")
 D PUT^%W1PRM("W3SALENOMVC",1)
 N GL S GL=$$^W4GL("W3MVC")
 S N="" F  S N=$O(@GL@(2,N)) Q:N=""  I N D VIB(N,2,1)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
