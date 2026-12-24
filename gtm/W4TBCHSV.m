W4TBCHSV ; [ 28.10.20 08:13 ] [ 08.10.20 10:57 ] [ 07.10.20 19:23 ] 
 N (JB,%ARG,%REM) ;
 I '$G(%ARG("MEDAT")) Q
 I '$G(%ARG("ADDAT")) Q
 ;
 S DAT1=%ARG("MEDAT")
 S DAT2=%ARG("ADDAT")
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 D CRVRM(DT1,DT2)
 D SHOWTB(DAT1,DAT2)
 Q
 ;
 ;
CRVRM(DT1,DT2)
 N (JB,%ARG,%REM,DT1,DT2)
 S VRM=$$^W4MAIN("VRM") K @VRM
 F DT=DT1:1:DT2 D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"CB","ASR")) D
 ..S K=0
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","ASR",N)) Q:N=""  D
 ...S A=$G(^(N)),LKHN=$P(A,"*"),LKHR=$P(A,"*",6)
 ...I $$^W4CIBLKH,LKHN=$$^W4CIBLKH!(LKHR=$$^W4CIBLKH) D
 ....S SUM=$P(A,"*",4)
 ....S @VRM@(DT,"CIB")=$G(@VRM@(DT,"CIB"))+SUM
 ....S @VRM@(DT,HZ,"CIB")=$G(@VRM@(DT,HZ,"CIB"))+SUM
 ...I $$^W4TBLKH,LKHN=$$^W4TBLKH!(LKHR=$$^W4TBLKH) D
 ....S K=K+1
 ....S SUM=$P(A,"*",4)
 ....I $D(@$$^W4ORD@(HZ,"TB")) D
 .....N N1,K1 S N1="",K1=0
 .....F  S N1=$O(@$$^W4ORD@(HZ,"TB",N1)) Q:N1=""  S K1=K1+1 I K1=K D 
 ......I $G(@$$^W4ORD@(HZ,"TB",N1,"SUM")) S SUM=^("SUM")
 ....S @VRM@(DT,"TNB")=$G(@VRM@(DT,"TNB"))+SUM
 ....S @VRM@(DT,HZ,"TNB")=$G(@VRM@(DT,HZ,"TNB"))+SUM
 Q
 ;
SHOWTB(DAT1,DAT2) ;
 N (JB,%ARG,%REM,DAT1,DAT2)
 N VRM S VRM=$$^W4MAIN("VRM")
 S (SCIB1,SCIB2,STNB1,STNB2)=0
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_""">",!
   W $$^%W1DICT("CMPRCMPNREPORT")
   W " "_$$^%W1DICT("FROMDATE")_" "_DAT1_" "_$$^%W1DICT("TODATE")_" "_DAT2
  W "</span>",!
  ;
  W "<br>",!
  W $$^%W1DICT("SHOWORDERS")_" "
  W "<input type=""checkbox"" id=""showords"" "_$S($G(%ARG("DET")):"checked=""checked"" ",1:"")_" OnClick=""ShowOrds()"" />"  
  W "<br>",!
  W "<table id=""tbcmp"" border=""1"" cellspacing=""0"" cellpadding=""3"">",!
   W "<tr>"
    W "<th>"_$$^%W1DICT("DATE")_"</th>"
    W "<th>"_$$^%W1DICT("CIBORDSUM")_"</th>"
    W "<th>"_$$^%W1DICT("CIBCMPSUM")_"</th>"
    W "<th>"_$$^%W1DICT("DIFCIB")_"</th>"
    W "<th>"_$$^%W1DICT("TNBORDSUM")_"</th>"
    W "<th>"_$$^%W1DICT("TNBCMPSUM")_"</th>"
    W "<th>"_$$^%W1DICT("DIFTNB")_"</th>"
   W "</tr>",!
  ;
 D TMP K @TMP
 S DT="" F  S DT=$O(@VRM@(DT)) Q:DT=""  D
  .M @TMP@(DT)=@$$^W4GL("W4TBCHSV")@(DT)
  .I $$DET D SHOWDET(DT)
  .W "<tr id=""tr"_DT_""">"
  . W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>"
  . N VL1,VL2,RZN
  . S VL1=$G(@VRM@(DT,"CIB"))
  . S VL2=$G(@TMP@(DT,"CIB"))
  . S SCIB1=SCIB1+VL1
  . S SCIB2=SCIB2+VL2 
  . W "<td id=""ordcib"_DT_""">"_$J(VL1,2,2)_"</td>"
  . W "<td >"
  .  W "<input type=""text"" id=""cib"_DT_""" onClick=""this.select()"" onChange=""OnChangeCib('"_DT_"')"" size=""8"" value="""_$J(VL2,2,2)_""" />"
  . W "</td>"
  . ;;S RZN=VL1-VL2
  . S RZN=VL2-VL1
  . W "<td id=""difcib"_DT_""" style=""color:"_$S(RZN>0:"green",RZN=0:"black",1:"red")_""">"
  .  W $J(RZN,2,2)
  . W "</td>"
  .
  . S VL1=$G(@VRM@(DT,"TNB"))
  . S VL2=$G(@TMP@(DT,"TNB"))
  . S STNB1=STNB1+VL1
  . S STNB2=STNB2+VL2 
  . W "<td id=""ordtnb"_DT_""">"_$J(VL1,2,2)_"</td>"
  . W "<td>"
  .  W "<input id=""tnb"_DT_""" onClick=""this.select()"" onChange=""OnChangeTnb('"_DT_"')"" type=""text"" size=""8"" value="""_$J(VL2,2,2)_""" />"
  . W "</td>"
  . ;;S RZN=VL1-VL2
  . S RZN=VL2-VL1
  . W "<td id=""diftnb"_DT_""" style=""color:"_$S(RZN>0:"green",RZN=0:"black",1:"red")_""">"
  .  W $J(RZN,2,2)
  . W "</td>"
  .W "</tr>",!
  ;
  W "<tr style=""background-color:yellow;color:black;font-weight:bold;font-size:"_$$^W3FSZ(12)_""">"
   W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
   W "<td id=""ordcib"">"_$J(SCIB1,2,2)_"</td>"
   W "<td id=""cmpcib"">"_$J(SCIB2,2,2)_"</td>"
   ;;S RZN=SCIB1-SCIB2
   S RZN=SCIB2-SCIB1
   W "<td id=""difcib"" "_$$COLOR(RZN)_">"_$J(RZN,2,2)_"</td>"
   W "<td id=""ordtnb"">"_$J(STNB1,2,2)_"</td>"
   W "<td id=""cmptnb"">"_$J(STNB2,2,2)_"</td>"
   ;;S RZN=STNB1-STNB2
   S RZN=STNB2-STNB1
   W "<td id=""diftnb"" "_$$COLOR(RZN)_" >"_$J(RZN,2,2)_"</td>"
  W "</tr>",!
 W "</table>",!
 W "<br>",!
 W "<div id=""but"" align=""center"">",!
  D ^W4SBMBCK("","",1)
 W "</div>",!
 W "</div>",!
 Q
 ;
SET(PRM) ;
 N DT,VL,IND
 S DT=$P(PRM,";")
 S VL=$P(PRM,";",2)
 S IND=$P(PRM,";",3)
 I DT=""!(IND="") Q 0
 N TMP D TMP
 S @TMP@(DT,IND)=VL
 Q 1
 ;
SETORD(PRM) ;
 N DT,ORD,VL,IND
 S DT=$P(PRM,";")
 S ORD=$P(PRM,";",2)
 S VL=$P(PRM,";",3)
 S IND=$P(PRM,";",4)
 I DT=""!'ORD!(IND="") Q 0
 N TMP D TMP
 S @TMP@(DT,IND,ORD)=VL
 Q 1
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
SAVE ;
 D TMP
 N DT S DT="" F  S DT=$O(@TMP@(DT)) Q:DT=""  D
 .K @$$^W4GL("W4TBCHSV")@(DT)
 .M @$$^W4GL("W4TBCHSV")@(DT)=@TMP@(DT)
 K @TMP
 Q
 ;
INIT ;
 D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 Q 
 ;
SHOWDET(DT) ;
 N (JB,%ARG,%REM,DT,VRM) D TMP
 S VRM=$$^W4MAIN("VRM")
 S HZ="" F  S HZ=$O(@VRM@(DT,HZ)) Q:HZ=""  I HZ D
  .W "<tr id=""tr"_DT_"_"_HZ_""" style=""background-color:lightgrey;font-size:"_$$^W3FSZ(8)_""">"
  . W "<td align=""center"">"
  .  W "<span style=""color:blue;font-size:"_$$^W3FSZ(8)_""">"
  .    W $ZD(DT,"DD.MM.YY")
  .  W "</span><br>"
  .  W "<span style=""font-size:"_$$^W3FSZ(10)_""">"_HZ_"</span>"
  . W "</td>"
  . N VL1,VL2,RZN
  . S VL1=$G(@VRM@(DT,HZ,"CIB"))
  . S VL2=$G(@TMP@(DT,HZ,"TNB"))
  . W "<td id=""ordcib"_DT_"_"_HZ_""">"_$J(VL1,2,2)_"</td>"
  . W "<td >"
  .  W "<input type=""text"" id=""cib"_DT_"_"_HZ_""" onClick=""this.select()"" onChange=""OnChangeCibOrd('"_DT_"','"_HZ_"')"" size=""8"" style=""font-size:"_$$^W3FSZ(8)_""" value="""_$J(VL2,2,2)_""" />"
  . W "</td>"
  . ;;S RZN=VL1-VL2
  . S RZN=VL2-VL1
  . W "<td id=""difcib"_DT_"_"_HZ_""" style=""color:"_$S(RZN>0:"green",RZN=0:"black",1:"red")_""">"
  .  W $J(RZN,2,2)
  . W "</td>"
  .
  . S VL1=$G(@VRM@(DT,HZ,"TNB"))
  . S VL2=$G(@TMP@(DT,HZ,"TNB"))
  . W "<td id=""ordtnb"_DT_"_"_HZ_""">"_$J(VL1,2,2)_"</td>"
  . W "<td>"
  .  W "<input id=""tnb"_DT_"_"_HZ_""" onClick=""this.select()"" onChange=""OnChangeTnbOrd('"_DT_"','"_HZ_"')"" type=""text"" size=""8"" style=""font-size:"_$$^W3FSZ(8)_""" value="""_$J(VL2,2,2)_""" />"
  . W "</td>"
  . ;;S RZN=VL1-VL2
  . S RZN=VL2-VL1
  . W "<td id=""diftnb"_DT_"_"_HZ_""" style=""color:"_$S(RZN>0:"green",RZN=0:"black",1:"red")_""">"
  .  W $J(RZN,2,2)
  . W "</td>"
  .W "</tr>",!
 Q
 ;
DET(STAM) ; 
 Q $G(%ARG("DET")) 
 ;
COLOR(RZN) ; 
 I RZN<0 Q " style=""color:red"" "
 I +RZN=0 Q " style=""color:black"" "
 Q " style=""color:green"" "
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
