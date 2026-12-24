W4SLHFK(DAT) ; [ 05.12.24 20:06 ] [ 22.02.18 05:12 ] [ 04.12.17 22:26 ] 
 N (JB,%ARG,DAT)
 I $G(%ARG("SHOW"))=0 Q
 ;
 S DT=$$^%L1DC(DAT,3)
 I DT>$$^W4DZ Q "DATEERROR"
 S TODAY=0
 I DT=$$^W4DZ S TODAY=1
 ;
 S GLHFK=$$^W4GL("W4SLHFK")_"(DT)"
 S GLORD=$$^W4ORD
 K MZ
 S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 .S SL=$$PSL^W4HZMST(N) Q:'SL
 .S MZ(SL)=$G(MZ(SL))+$$MZM^W4HZMST(N)
 ;
 S (SMZ,SHFK,SDIF)=0
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 ;
 W "<span style=""font-size:"_$$^W3FSZ(14)_""" >"
  W $$^%W1DICT("DATE")_" "_$ZD(DT,"DD.MM.YY")
 W "</span><br><br>",!
 ;
 S RCVR=""
 S MLZR=$$GETP^%W1PRM("MLZR")
 I MLZR S RCVR=$$^W4NAME(MLZR)
 ;
 I TODAY D
 .W $$^%W1DICT("RECEIVER")_"&nbsp;&nbsp;"
 .W "<input type=""text"" id=""RCVR"" value="""_$$H2U^%L1FRM(RCVR)_""">",!
 .W "<br>",!
 ;
 W "<br>",!
 W "<table id=""Tbl"" width=""80%"" >",!
 W "<tr>"
  W "<th width=""12%"">"
   W $$^%W1DICT("COURIERNUMBER")
  W "</th>"
  W "<th width=""35%"" >" 
   W $$^%W1DICT("COURIERNAME")
  W "</th>"
  W "<th width=""12%"">"
   W $$^%W1DICT("CASH")
  W "</th>"
  W "<th width=""12%"">"
   W $$^%W1DICT("CSRDEPOSITION")
  W "</th>"
  W "<th width=""12%"">" 
   W $$^%W1DICT("DIF")
  W "</th>"
 ;
  W "<th>"
   W $$^%W1DICT("RECEIVER")
  W "</th>"
  ;
  W "<th>"
   W $$^%W1DICT("TIME")
  W "</th>"
 W "</tr>"
 ;
 S SL="",I=0 F  S SL=$O(MZ(SL)) Q:SL=""  D
 .I TODAY,$G(MZ(SL))<1 Q
 .S I=I+1
 .W "<tr id=""tr"_SL_""" >"
 . W "<td>"_SL_"</td>"
 . S SL1=$G(@$$^W4GL("P1SL")@(SL))
 . W "<td>"_$$H2U^%L1FRM(SL1)_"</td>"
 . W "<td id=""mz"_SL_""" >"_$J(MZ(SL),2,2)_"</td>"
 . S A=$G(@GLHFK@(SL))
 . S HFK=$J(A,2,2)
 . S RCVR=$P(A,"\",2)
 . S SHAA=$P(A,"\",3)
 . S DIF=$J(MZ(SL)-HFK,2,2)
 . S SMZ=SMZ+MZ(SL)
 . S SHFK=SHFK+HFK
 . S SDIF=SDIF+DIF
 .
 . W "<td>"
 . I 'TODAY D
 .. W HFK
 . I TODAY D
 .. W "<input type=""text"" size=""6"" id=""sl"_SL_""" "
 .. W " onClick=""this.select()"" "
 .. W " onKeyUp=""OnKeyUp(this)"" "
 .. W " value="""_HFK_""" />"
 . W "</td>",!
 .
 . W "<td id=""dif"_SL_""">"_$J(DIF,2,2)_"</td>"
 .
 . W "<td >"_$$H2U^%L1FRM(RCVR)_"</td>"
 . W "<td >"_SHAA_"</td>"
 .
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-size:"_$$^W3FSZ_""" >"
  W "<td>"
   W "&nbsp;"
  W "</td>"
  W "<td>"
   W "&nbsp;"
  W "</td>"
  W "<td>"
   W $J(SMZ,2,2)
  W "</td>"
  W "<td>"
  I 'TODAY D 
  .W $J(SHFK,2,2)
  I TODAY D
  .W "<input type=""text"" size=""8"" id=""Shfk"" value="""_SHFK_""" "
  .W " readonly=""readonly"" />"
  W "</td>"
  W "<td id=""Sdif"">"
   W $J(SDIF,2,2)
  W "</td>"
  ;
  W "<td>&nbsp;</td>",!
  W "<td>&nbsp;</td>",!
 W "</tr>",!
 W "</table>",!
 W "<br><br>",!
 ;
 D DIVBUT
 Q
 ;
DIVBUT ;
 S PRM="SP"
 I 'TODAY S PRM="P"
 I TODAY,$D(@$$^W4GL("W4SLHFK")@(DT))<10 S PRM="S"
 D ^W4DIVBUT(PRM)
 Q
 ;
SAVE(PRM) ;
 N (JB,PRM)
 D PUT^%W3DEB("W4SLHFK-SAVE","PRM=PRM")
 ;
 N DAT S DAT=$P(PRM,";")
 N RCVR S RCVR=$$INVH^%L1FRM($P(PRM,";",2))
 S DT=$$^%L1DC(DAT,3) I 'DT Q "WRONGDATE"
 I RCVR?.P Q "WRONGRECEIVER"
 ;
 ;;K @$$^W4GL("W4SLHFK")@(DT)
 ;
 F I=3:1:$L(PRM,";") D
 .S COUP=$P(PRM,";",I)
 .S SL=$P(COUP,"^") Q:SL'?1N.N
 .S VL=$P(COUP,"^",2)
 .S $P(@$$^W4GL("W4SLHFK")@(DT,SL),"\")=VL
 .I $P(@$$^W4GL("W4SLHFK")@(DT,SL),"\",2)'?.P Q
 .S $P(@$$^W4GL("W4SLHFK")@(DT,SL),"\",2)=RCVR
 .S $P(@$$^W4GL("W4SLHFK")@(DT,SL),"\",3)=$ZD($H,"24:60")
 ;
 D ^W4MDPPC
 I $D(%MDP("P")),'$$MZSM^W4PRM S @$$^W4PC@(PRINT,$O(@$$^W4PC@(PRINT,99999),-1)+1)=%MDP("P")
 ;
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
