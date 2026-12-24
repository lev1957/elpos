W4ORDPLC ; [ 08.08.17 11:39 ] [ 22.12.15 09:18 ] [ 04.12.14 12:52 ] 
 D KOT
 D CLND
 D BACK
 Q
 ;
KOT ;
 D ^%W1HD("ORDERPLACE")
 Q
 ;
CLND ;
 W "<div align=""center"" "
  W " style=""position:absolute;top:"_$$^W4KF(70)_"px;left:20%;width:60%"" ",!
 W ">"
  W "<table dir="""_$$^%W1DIR_""" >",!
   W "<tr style=""text-align:center;font-weight:bold"" >",!
    W "<td width=""10%"">"
     W $$^%W1DICT("DATE")
    W "</td>",!
    W "<td>"
     W $$^%W1DICT("COMMENT")
    W "</td>",!
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 W "<div align=""center"" "
  W " style=""position:absolute;top:"_$$^W4KF(100)_"px;left:20%;width:60%;height:"_$$^W4KF(400)_"px;overflow:auto"" ",!
 W ">",!
 ;
   W "<table id=""TblClnd"" dir="""_$$^%W1DIR_""" cellpadding="""_$$^W4KF(5)_""">",!
   F I=$H-100:1:$H+100 D
   .W "<tr "
   . I $D(@$$^W4GL("W4ORDPLC")@(I)) W " style=""font-weight:bold"" "
   . W ">",!
   . W "<td onClick=""ClickDate('"_I_"')"" "
   .  W " style=""cursor:pointer"
   .  D
   .  .I I=+$H W ";font-weight:bold;color:red" Q
   .  . I $D(@$$^W4GL("W4ORDPLC")@(I)) W ";font-weight:bold;color:brown" Q
   .  W """"
   . W ">",!
   .  W $ZD(I,"DD.MM.YY")_" "_$$H2U^%L1FRM($$^%L1DC(I,9))
   . W "</td>",!
   . W "<td>"
   . W " <input type=""text"" id=""hr"_I_""" size=""50"" maxlength=""50"" "
   .  W " value="""_$$VL(I)_""" "
   . W " >",!
   . W "</td>",!
   .W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
VL(DT) ;
 Q ""
 ;
GET ;
 N DT S DT=$$GETP^%W1PRM("DT") Q:DT=""
 K @$$^W4MAIN("TMPPLC")
 M @$$^W4MAIN("TMPPLC")=@$$^W4GL("W4ORDPLC")@(DT)
 Q
 ;
PUT ;
 N J,N,DT,A,B S DT=$$GETP^%W1PRM("DT") Q:'DT
 K @$$^W4GL("W4ORDPLC")@(DT)
 ;
 S N="" F  S N=$O(@$$^W4MAIN("TMPPLC")@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S B=$G(^(N,1))
 .F J=8,9 S $P(B,"\",J)=$$INVH^%L1FRM($P(B,"\",J))
 .S @$$^W4GL("W4ORDPLC")@(DT,N)=A
 .S @$$^W4GL("W4ORDPLC")@(DT,N,1)=B
 ;
 M ^W4ORDPLC1=^W4ORDPLC
 K @$$^W4MAIN("TMPPLC")
 Q
 ;
 ;
BACK ;
 W "<div id=""divbut"" "
  W " style=""position:absolute;top:"_$$^W4KF(570)_"px;left:45%"" ",!
 W ">"
  D ^W4BUTTON("backid",$$^%W1DICT("BACK"),"Back()","color:red")
 W "</div>",!
 Q
 ;
GETTBL(DT) ;
 N (JB,%ARG,DT,TBLORD)
 S GLPLC=$$^W4GL("W4ORDPLC")_"(DT)"
 S N="" K TBLORD
 F  S N=$O(@GLPLC@(N)) Q:N=""  D
 .S ST=$G(^(N,1))
 .S SHAA=$P(ST,"\")
 .S MTBL=$P(ST,"\",7)
 .F J=1:1:$L(MTBL,",") D
 ..S MT=$P(MTBL,",",J) Q:MT=""
 ..I MT["-" D  Q
 ...F K=$P(MT,"-"):1:$P(MT,"-",2) S TBLORD(K)=SHAA
 ..S TBLORD(MT)=SHAA
 Q
 
 
 
 
