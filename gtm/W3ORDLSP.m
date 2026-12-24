W3ORDLSP(OPT) ; [ 22.08.09 11:35 ] [ 24.09.08 10:18 ] [ 28.03.08 20:35 ]
 ; --- OPT=0 -- ORDER LIST FOR CUSTOMER
 ; --- OPT=1 -- NO SUBMIT ORDER LIST FOR RESTAURANT
 ; --- OPT=2 -- SUBMIT ORDER LIST FOR RESTAURANT
 ; --- OPT=3 -- FULL ORDER LIST FOR RESTAURANT
 ;-------------------------------------------------------
 N (JB,CODE,OPT,MEDAT,ADDAT)
 D KILL^%W3DEB("W3ORDLS")
 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W3DEB("W3ORDLS","OPT=OPT & JB=JB & MSD=MSD & CODE=CODE & ARG=[%ARG")
 I 'MSD!'$G(JB) Q
 I '$G(OPT),$$NOCODE^W3ORDLS Q
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 K ^[$$^W3MAIN]TMPORD(JB)
 S W3ORDLS("JB")=JB
 S GL=$$^W3ORD
 S (SPAY,SHZ)=0
 W "<div align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" >",!
 W "<tr>",!
 W "<td width=""70%"" style=""font-size:"_$$^W3FSZ(22)_";text-align:center"">"_$$H2U^%L1FRM($$^W3MSDG(MSD))_"</td>"
 W "<td style=""font-size:"_$$^W3FSZ(16)_""">" W $S(OPT=1:$$^%W1DICT("SBMNO"),OPT=2:$$^%W1DICT("SBM"),1:$$^%W1DICT("SBMALL")) W "</td>",!
 W "</tr>",!
 I $G(CODE) D
 .W "<tr>",!
 .W "<td width=""90%"" style=""font-size:"_$$^W3FSZ(22)_";text-align:center"">"_$$H2U^%L1FRM($$LKH^W3L(CODE))_"</td>"
 .W "</tr>",!
 W "</table>",!
 W "<table dir="""_$$^%W1DIR_""" width=""100%"">",!
 I $G(MEDAT),$G(ADDAT) D
 .W "<tr>",!
 .W "    <td>" S %W1DAT("ALIGN")="center" D ^%W1DAT("MEDAT",$$^%L1DC(MEDAT,1),$$^%W1DICT("FROMDATE")) W "</td>",!
 .W "    <td>" S %W1DAT("ALIGN")="center" D ^%W1DAT("ADDAT",$$^%L1DC(ADDAT,1),$$^%W1DICT("UNTILDATE")) W " </td>",!
 .W "</tr>",!
 W "</table>",!
 W !
 W "<table dir="""_$$^%W1DIR_""" class=""vw"" border=1 width=""100%"" >",!
 W "<tr>",!
 W "<th>"_$$^%W1DICT("ORDERNUMBER")_"</th>"
 W "<th>"_$$^%W1DICT("CUSTOMERDETAILS")_"</th>"
 W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
 ;
 I $G(OPT)>1 D
 .W "<th>"_$$^%W1DICT("SUBMITTIME")_"</th>"
 W "</tr>",!
 ;
 S N="" F  S N=$O(^[$$^W3MAIN]W3LINKR(MSD,N)) Q:N=""  D
 .I '$$NOCODE^W3ORDLS,$$CODE^W3HZMST(N,GL)'=CODE Q
 .N JB S W3ORDLS=N,JB=N
 .I $G(OPT)=1,$$SUBMORD(N) Q
 .I $G(OPT)=2,'$$SUBMORD(N) Q
 .I $G(MEDAT),$$^%L1DC($$DAT^W3HZMST(N,$$^W3ORD(N)),3)<MEDAT Q
 .I $G(ADDAT),$$^%L1DC($$DAT^W3HZMST(N,$$^W3ORD(N)),3)>ADDAT Q
 .; --------- ORDER NUMBER ---------
 .W "<tr"
 .I $$SUBMORD(N) W " style=""background-color:white""" ;fafad2"""
 .W "><td style=""font-size:"_$$^W3FSZ(16)_""""
 .D
 ..W ">&nbsp;"_N
 .W "</td>",!
 .
 .W "<td>",! ; ----------------- CUSTOMER DETAILS --
 .D DETAILS
 .W "</td>",!
 .; ---------------------------- TOTAL -------------
 .W "<td style=""font-size:"_$S('$G(OPT):$$^W3FSZ(16),1:$$^W3FSZ(14))_"pt;font-color:red"">",!
 .N TS S TS=$$TSHL^W3HZMST(JB,GL)
 .W "&nbsp;"_$J(TS,2,2)_"&nbsp;"
 .S SPAY=SPAY+TS
 .S SHZ=SHZ+1
 .W "</td>",!
 .
 .I $G(OPT)>1 D
 ..W "<td dir=""LTR"" style=""weight:bold;font-size:"_$$^W3FSZ_""">"
 ..W "<div align=""center"">",!
 ..W "&nbsp;"_$$SUBMTIME(N)_"</div></td>",! Q
 .W "</tr>",!
 W "<tr"
 W " style=""font-size:"_$$^W3FSZ(20)_";background-color:yellow"""
 W "><td>&nbsp;"
 W $$^%W1DICT("TOTAL")
 W "</td>",!
 W "<td style=""font-color:red"">",!
 W "&nbsp;&nbsp;"_$$^%W1DICT("ORDERQN")_"&nbsp;:&nbsp;"_SHZ
 W "</td>",!
 W "<td style=""font-color:red"" colspan=""2"">",!
 W "&nbsp;"_$J(SPAY,2,2)_"&nbsp;"
 W "</td>",!
 ;;I $G(OPT) D
 .W "<td>&nbsp;</td>",!
 ;
 W "</table>",!
 ;;W "<br>",!
 ;;W "<input type=""button"" id=""printid"" value="""_$$^%W1DICT("PRINT")_""" onClick=""Print()"" >",!
 W "</div>",!
 Q
SUBMORD(HZ) ;
 I $D(@$$^W3ORD(HZ)@(HZ,"S")) Q 1
 Q 0
SUBMTIME(HZ) ;
 I $D(@$$^W3ORD(HZ)@(HZ,"S")) Q $P(^("S"),";")
 Q ""
DETAILS ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 W "<table width=""100%"" dir="""_$$^%W1DIR_""""
 W " >",!
 W "<tr>",!
 ;;W "<td width=""74%"">",!
 ;;W "<table width=""100%"">",!
 ;;W "<tr>",!
 D CODE^W3ORDHD
 D NMB^W3ORDHD
 D PELE^W3ORDHD
 ;;W "</tr>",!
 ;;W "</table>",!
 ;;W "</td>",!
 W "<td><div align=""center"">" W $$RKV^W3ORDHD("NAME") W "</div></td>",!
 W "</tr></table>",!
 W "<table width=""100%"" dir="""_$$^%W1DIR_""""
 W " ><tr>",!
 W "<td>" W $$RKV^W3ORDHD("STREET")
 W "&nbsp;"
 W $$RKV^W3ORDHD("HOME")
 W "&nbsp;" W $$^%W1DICT("FLAT"),"&nbsp;"
 W $$RKV^W3ORDHD("FLAT")
 W "&nbsp;&nbsp;"
 W $$RKV^W3ORDHD("CITY")
 W "</td>",!
 W "<td dir=""LTR"" align=""center"" >"
 W $$^%W1DICT("ORDERTO")," : "
 W "&nbsp;<span style=""font-size:"_$$^W3FSZ_""">"_$$P^W3ORDHD(5)_"</span>"
 W "&nbsp;&nbsp;<span style=""font-size:"_$$^W3FSZ_""">"_$$P^W3ORDHD(6)_"</span>"
 W "</td>",!
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
