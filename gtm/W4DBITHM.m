W4DBITHM ; [ 07.08.20 11:07 ] [ 28.06.20 18:12 ] [ 12.05.20 10:39 ] 
 N (JB,%ARG,%REM)
 D GLSIB
 I $G(%ARG("SHOW"))=0 Q
 I $G(%ARG("SIBA"))="" D
 .S N="" F  S N=$O(@GLSIB@(N)) Q:N=""  D
 ..I $$DELIS^W4PRM,N=7!(N=15) Q
 ..S %ARG("SIBA")=$G(%ARG("SIBA"))_N_","
 .S %ARG("SIBA")=$E(%ARG("SIBA"),1,$L(%ARG("SIBA"))-1)_",0"
 ;
 S DAT1=$G(%ARG("MEDAT"))
 S DT1=$$^%L1DC(DAT1,3)
 S DAT2=$G(%ARG("ADDAT"))
 S DT2=$$^%L1DC(DAT2,3)
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S I=0,SSUM=0
 F DT=DT1:1:DT2 D
 .S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  I $$^W4HZMH(N) D
 ..I '$$^W4DEL(N) Q
 ..S SUM=$$SUM(N) Q:'SUM
 ..S DAT=$ZD(DT,"DD.MM.YY")
 ..S LK=$$NMB^W4HZMST(N)
 ..S LK1=$$NAME^W4HZMST(N)
 ..S ADR=$$KTVM^W4HZMST(N)
 ..S WHO1=$$WHO1(N)
 ..S SIBA=$$SIBA(N)
 ..I $TR($G(%ARG("SIBA")),",","")?1N.N,","_%ARG("SIBA")_","'[(","_+SIBA_",") Q
 ..S SIBA1=$$SIBA1(N)
 ..S SSUM=SSUM+SUM
 ..
 ..S ST=DAT_"^D^C\"_LK_"^E\"_LK1_"^H\"_ADR_"^H\"_N_"^E^C\"_SUM_"^N\"_WHO1_"^H\"_SIBA1_"^H"
 ..S I=I+1,@TMP@(I)=ST
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_";text-align:center"">"
   W $$^%W1DICT("DELETEDBIDLIST",DAT1_"<>"_DAT2)
  W "</span>",!
  W "<br><br>",!
  ;
  D KOTSIB
  ;
  W "<br><br>",!
  W "<table border=""1"" width=""98%"" style=""text-align:center"" cellpadding=""3"" cellspacing=""0"" >",!
   W "<tr>"
    W "<th>"_$$^%W1DICT("DATE")_"</th>"
    W "<th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
    W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>"
    W "<th>"_$$^%W1DICT("ADDRESS")_"</th>"
    W "<th>"_$$^%W1DICT("ORDER")_"</th>"
    W "<th>"_$$^%W1DICT("SUM")_"</th>"
    W "<th>"_$$^%W1DICT("WHODEL")_"</th>"
    W "<th>"_$$^%W1DICT("CAUSEDEL")_"</th>"
   W "</tr>",!
   ;
   F I=1:1 Q:'$D(@TMP@(I))  D
   .S ST=$G(^(I))
   .W "<tr style=""cursor:pointer"" "
   . N ORD S ORD=+$P(ST,"\",5)
   . W " onClick=""ShowOrder('"_ORD_"','ifr')"" "
   .W ">"
   .F J=1:1:$L(ST,"\") D
   ..W "<td "
   .. W $$STL($P(ST,"\",J))
   ..W ">"
   .. W $$RKV($P(ST,"\",J))
   ..W "</td>"
   .W "</tr>",!
   ;
   W "<tr style=""background-color:yellow;font-weight:bold"" >"
    F J=1:1:8 D
    .I J'=5,J'=6 W "<td>&nbsp;</td>" Q
    .I J=5 W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("TOTAL")_"</td>" Q
    .W "<td>"_$J(SSUM,2,2)_"</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 K @TMP  ;
 Q  ;
 ;
SUM(HZ) ;
 N ST,SUM,SSUM S SSUM=0
 N N1 S N1="" F  S N1=$O(@$$^W4ORD@(HZ,N1)) Q:N1=""  D
 .S ST=$G(^(N1))
 .S QN=$P(ST,"\",5),SUM=$P(ST,"\",7) I QN<0 Q
 .S SSUM=SSUM+SUM
 Q SSUM
 ;
WHO1(HZ) ;
 N ST,WHO1 S WHO1=""
 S ST=$G(@$$^W4ORD@(HZ,"DELBID"))
 S WHO1=$P(ST,"*",2)
 Q $$^W4NAME(WHO1)
 ;
SIBA(HZ) ;
 N ST,SIBA S SIBA=0
 S ST=$G(@$$^W4ORD@(HZ,"DELBID"))
 S SIBA=$P(ST,"*",3)
 Q SIBA
 ;
SIBA1(HZ) ;
 N ST,SIBA1 S SIBA1=""
 S ST=$G(@$$^W4ORD@(HZ,"DELBID"))
 S SIBA1=$P(ST,"*",4)
 Q SIBA1
 ;
STL(VL) ;
 N TYP,ALGN
 S ALGN=$P(VL,"^",3)
 I ALGN="C" Q " align=""center"" "
 Q ""
 ;
RKV(VL) ;
 N TYP
 S TYP=$P(VL,"^",2)
 S VL=$P(VL,"^")
 I VL="" Q "&nbsp;"
 I TYP="H" Q $$H2U^%L1FRM(VL)
 I TYP="N" Q $J(VL,2,2)
 Q VL
 ;
 ;
KOTSIB ;
 N GLSIB,N
 D GLSIB
 W "<table>",!
 W "<tr>"
 S N="" F  S N=$O(@GLSIB@(N)) Q:N=""  D
 .W "<td>"
 . W $$H2U^%L1FRM($G(^(N)))
 . W "&nbsp;"
 . W "<input type=""checkbox"" id=""siba"_N_""" name=""siba"" "
 . I $TR($G(%ARG("SIBA")),",","")?1N.N,","_%ARG("SIBA")_","[(","_N_",") W "checked=""checked"" "
 . W "/>" 
 .W "</td>"
 ;
 W "<td>"
  W $$^%W1DICT("OTHERCAUSES")
  W "&nbsp;"
  W "<input type=""checkbox"" id=""siba0"" name=""siba"" "
  I $TR($G(%ARG("SIBA")),",","")?1N.N,","_%ARG("SIBA")_","[(",0,") W "checked=""checked"" "
  W "/>" 
 W "</td>"
 ;
 W "<td>"
  W "&nbsp;"
 W "</td>"
 W "<td>"
  D ROUNDBUT^%W1JS("Show",$$^%W1DICT("SHOW"),"Show()","color:green")
 W "</td>"
 W "<td>"
  D ROUNDBUT^%W1JS("Clear",$$^%W1DICT("CLEAR"),"Clear()","color:red")
 W "</td>"
 W "</tr>",!
 W "</table>",!
 Q
 ;
GLSIB ; 
 S GLSIB=$$^W4GL("P1SBIT")
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
