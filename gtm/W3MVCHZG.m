W3MVCHZG ; [ 30.10.10 08:06 ] [ 28.03.08 20:25 ] [ 24.03.08 06:12 ]
 N (JB,%ARG)
 ;;W "JB="_$G(JB),!
 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W3DEB("W3MVCHZG","JB=JB & MSD=MSD & %ARG=[%ARG")
 W "<div align=""center"">",!
 W "<br /><br />",!
 W "<table id=""TblMvc"" border=""0"" width=""80%"" dir="""_$$^%W1DIR_""" style=""background-color:white;color:black"">"
 S GL=$$^W4GL("W3MVC")
 S LI=$O(@GL@(1,99999),-1)
 S PR=0
 S N="" F  S N=$O(@GL@(1,N)) Q:N=""  D
 .N A S A=$G(^(N)) Q:A=""
 .Q:$D(^(N,"NOSHOW"))
 .S MEDAT=$$MEDAT(A)
 .S ADDAT=$$ADDAT(A)
 .S MEDT=$$^%L1DC(MEDAT,3)
 .S ADDT=$$^%L1DC(ADDAT,3)
 .I $H<MEDT!($H>ADDT) Q
 .D SHOWMVC(N,A) S PR=1
 ;;W "<tr><td>&nbsp;</td></tr>",!
 W "</table>",!
 W "</div>",!
 Q
SHOWMVC(N,MVC1) ;
 S QN=$$QN(MVC1)
 S NM=$$H2U^%L1FRM($$NM(MVC1))
 S MH=$J($$MH(MVC1),2,2)
 I $G(PR) W "<tr height=""5px""><td colspan=""6""><hr></td></tr>",!
 W "<tr>",!
 W " <td style=""font-size:"_$$^W3FSZ(24)_";color:red;text-align:center"" width=""10%"">"_QN_"</td>",!
 W " <td style=""font-size:"_$$^W3FSZ(20))";color:blue"" width=""42%"">"_NM_"</td>",!
 W " <td style=""font-size:"_$$^W3FSZ(24)_";color:red"" width=""10%"">"_MH_"</td>",!
 W " <td width=""33px""><img src=""w3nis.jpg""></td>",!
 W " <td style=""font-size:"_$$^W3FSZ(24)_";color:red;text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")_""" width=""8%"" >"_$$^%W1DICT("ONLY")_"</td>",!
 W " <td width=""132px"" dir=""LTR"" valign=""center"" ><img src="""_$$GETPIC(N)_""" width=""130px"" height=""80px"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""" />&nbsp;</td>",!
 W "</tr>",!
 Q
QN(TX) Q $P(TX,"~")
 ;
NM(TX) Q $P(TX,"~",2)
 ;
MH(TX) Q $P(TX,"~",3)
 ;
MEDAT(TX) Q $P(TX,"~",4)
 ;
ADDAT(TX) Q $P(TX,"~",5)
 ;
GETPIC(N) S PRE="mvc"
 S MSD=$$GET^%W1PRM("MSD")
 N PIC S PIC=$P($$GETPIC^W3ENTER(N),"~",2)
 Q PIC
