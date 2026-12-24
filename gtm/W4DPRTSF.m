W4DPRTSF(MEDAT,ADDAT) ; [ 17.08.21 07:49 ] [ 16.08.21 15:37 ] [ 10.08.21 12:07 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT)
 Q:$G(%ARG("SHOW"))=0
 I '$D(JB) W " JB number is not defined ! " Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S PG=0,RSIZE=26,SSUM=0
 ;
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 I 'ADDT S ADDT=+$H
 ;
 S MEKV=$G(%ARG("MEKV"))
 S ADKV=$G(%ARG("ADKV"))
 I 'ADKV S ADKV=9999999
 ;
 D PREP(MEDT,ADDT)
 ;
 W "<div align=""center"" >",!
 W "<br>",!
 ;
BODY ;
 D TMP S I=0,K=0
 
 S KV="" F  S KV=$O(@TMP@(KV)) Q:KV=""  D
 .I KV<MEKV!(KV>ADKV) Q
 .S K=K+1 I K=1 D KOT(KV,1,1)
 .D
 ..I I+4'>RSIZE,K>1 D KOT(KV,1) Q
 ..I I+4>RSIZE D PEREH(1)
 .
 .S PRT="" F  S PRT=$O(@TMP@(KV,PRT)) Q:PRT=""  I PRT'<0 D
 ..I $TR(PRT,".-","")'?1N.N Q
 ..S I=I+1 I I>RSIZE,$$PRINT D PEREH(0)
 ..D STR(KV,PRT)
 ..D STRADD(KV,PRT)
 ..W "<tr><td colspan=""5""><hr></td></tr>",!
 ;
 W "<tr style=""background-color:yellow;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  W "<td>"
   W $$^%W1DICT("TOTAL")
  W "</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  W "<td>"_$J(SSUM,2,2)_"</td>"
 W "</tr>",! 
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
STR(KV,PRT) ;
 W "<tr style=""font-size:"_$$^W3FSZ(11)_""" id=""tr"_PRT_""" >"
 W " <td id=""cd"_PRT_""">"
  W "&nbsp;"_PRT_"&nbsp;"
 W "</td>"
 ;
 W " <td align=""center"">"_$$H2U^%L1FRM($$SHEM^W4P(PRT))_"</td>"
 ;
 W "<td >"
  S MH=$$MH(PRT)
  W $J(MH,2,2) 
 W "</td>",!
 ;
 W "<td>"
  W $$KAM(KV,PRT)
 W "</td>"
 ;
 W "<td>"
  W $J($$SUM(KV,PRT),2,2)
 W "</td>",!
 W "</tr>",!
 Q
 ;
 ;
STRADD(KV,PRT) ;
 N N,A
 S N="" F  S N=$O(@TMP@(KV,PRT,N)) Q:N=""  I N D
 .I $TR(N,".-","")'?1N.N Q
 .S A=$G(^(N))
 .S I=I+.33 I I>RSIZE,$$PRINT D PEREH(0)
 .S CDT=N
 .W "<tr style=""font-size:"_$$^W3FSZ(9)_";color:green"">"
 .W " <td>"_$$NBSP^%L1FRM(10)_CDT_"</td>"
 .N NMT S NMT=$$SHEM^W4P(CDT)
 .W " <td align=""center"">"_$$H2U^%L1FRM($$SPA^%L1FRM(NMT))_"</td>"
 .W "<td>" 
 . S MHT=$$MHT(PRT,CDT)
 . W $J(MHT,2,2) 
 .W "</td>"
 .W " <td>"_$$KAMT(KV,PRT,CDT)_"</td>"
 .W " <td>"_$$SUMT(KV,PRT,CDT)_"</td>"
 .W "</tr>",!
 Q
 ;
PEREH(PCKV) ;
 D CLOSETBL
 I $$PRINT D PGBREAK
 D KOT(KV,PCKV,1)
 Q
 ;
CLOSETBL ;
 W "</table>",!
 Q
 ;
KOT(KV,PCKV,PRH) ;
 I $G(PRH) S I=2 D
 .W "<div dir="""_$$^%W1DIR_""">",!
 . W "<span style=""font-size:"_$$^W3FSZ(14)_""">"
 .  W $$^%W1DICT("PRTSFREPORT")
 . W "</span><br>"
 . W "<span style=""font-size:"_$$^W3FSZ(12)_""">"
 .  W $$^%W1DICT("FROMDATE")_" "_MEDAT_" "_$$^%W1DICT("UNTILDATE")_" "_ADDAT
 . W "</span>",!
 .W "</div>",!  
 ;
 I $G(PCKV) D
 . W "<br>"
 . W "<table width=""94%"" dir="""_$$^%W1DIR_""">",!
 . W "<tr>",!
 .  W "<td "
 .   W " style=""text-align:center;width:90%;color:darkred;font-size:"_$$^W3FSZ(16)
 .   W """>"
 .   W $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KV)))
 .  W "</td>",!
 . W "</tr>",!
 . W "</table>",!
 .S I=I+1
 ;
 S BORD=0 ;1
 ;
 N WD S WD=60 I $$PRINT S WD=90
 W "<table dir="""_$$^%W1DIR_""" border="""_BORD_""" cellspacing=""0"" width="""_WD_"%"">",!
 ;
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:white;font-size:"_$$^W3FSZ(11)_";font-weight:bold"
 W """ >"
  W "<th width=""15%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th width=""40%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("PRICE")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("QUANT")_"</th>"
  W "<th width=""15%"">"_$$^%W1DICT("SUM")_"</th>"
 W "</tr>",!
 S I=I+1
 Q
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">",!
 Q
 ;
ADD(STAM) ;
 Q $G(%ARG("ADD"))
 ;
 ;
PRINT(STAM) ;
 I $G(%ARG("PRINT")) Q 1
 Q 0
 ;
 ;
TMP S TMP=$$^W4MAIN("TMP")
 Q
 ;
KAM(KV,PRT) ;
 Q $P($G(@TMP@(KV,PRT)),"*")
 ;
SUM(KV,PRT) ;
 Q $J($P($G(@TMP@(KV,PRT)),"*",2),2,2)
 ;
KAMT(KV,PRT,CDT) ;
 Q $P($G(@TMP@(KV,PRT,CDT)),"*")
 ;
SUMT(KV,PRT,CDT) ;
 Q $J($P($G(@TMP@(KV,PRT,CDT)),"*",2),2,2)
 ;
MH(PRT)
 N MH,%ARG
 S MH=$$MH^W4P(PRT)
 Q MH
 ;
MHT(PRT,CDT)
 N MHT,%ARG
 S MHT=$G(@$$^W4GL("MHT")@(PRT,CDT))
 Q MHT
 ;
SID(STAM) ;
 Q $G(%ARG("SID"))
 ;
PREP(MEDT,ADDT) ;
 N (JB,%ARG,%REM,MEDT,ADDT,SSUM)
 D TMP K @TMP S SSUM=0
 S REF=$$^W4REF
 S DT=MEDT-1 F  S DT=$O(@REF@(DT)) Q:DT=""  Q:DT>ADDT  D
 .S HZ="" F  S HZ=$O(@REF@(DT,HZ)) Q:HZ=""  D
 ..I $$^W4HZMH(HZ) Q
 ..I $$I^W4PIZUL(HZ) Q
 ..S N1="" F  S N1=$O(@$$^W4ORD@(HZ,N1)) Q:N1=""  I N1 D
 ...S A=$G(^(N1))
 ...S PRT=$P(A,"\"),QN=$P(A,"\",5),MH=$P(A,"\",4),SUM=QN*MH
 ...Q:PRT?.P
 ...S KV=+$$SUG^W4P(PRT)
 ...S $P(@TMP@(KV,PRT),"*")=$P($G(@TMP@(KV,PRT)),"*")+QN 
 ...S $P(@TMP@(KV,PRT),"*",2)=$P($G(@TMP@(KV,PRT)),"*",2)+SUM 
 ...S SSUM=SSUM+SUM
 ...S N2="" F  S N2=$O(@$$^W4ORD@(HZ,N1,N2)) Q:N2=""  D
 ....S A2=$G(^(N2))
 ....I $D(^(N2))<10 D  Q
 .....S QNT=+$P(A2,"\",3)
 .....S MHT=$P(A2,"\",2)
 .....S SUMT=QNT*MHT
 .....S $P(@TMP@(KV,PRT,N2),"*")=$P($G(@TMP@(KV,PRT,N2)),"*")+QNT 
 .....S $P(@TMP@(KV,PRT,N2),"*",2)=$P($G(@TMP@(KV,PRT,N2)),"*",2)+SUMT 
 .....S SSUM=SSUM+SUMT
 .....
 .....S N3="" F  S N3=$O(@$$^W4ORD@(HZ,N1,N2,N3)) Q:N3=""  D
 ......S A3=$G(^(N3))
 ......S CD3=$P(A3,"\") I 'CD3 S CD3=+$P(A3,"\",4)
 ......S QNT=+$P(A3,"\",3)
 ......S MHT=$P(A3,"\",7)
 ......S SUMT=QNT*MHT
 ......S $P(@TMP@(KV,PRT,CD3),"*")=$P($G(@TMP@(KV,PRT,CD3)),"*")+QNT 
 ......S $P(@TMP@(KV,PRT,CD3),"*",2)=$P($G(@TMP@(KV,PRT,CD3)),"*",2)+SUMT 
 ......S SSUM=SSUM+SUMT
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
