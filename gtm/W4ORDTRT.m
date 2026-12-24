W4ORDTRT ; [ 04.02.20 14:42 ] [ 30.01.20 07:54 ] [ 29.01.20 10:09 ] 
 D KOT
 D CLND
 D BACK
 Q
 ;
KOT ;
 D ^%W1HD("ORDERTREATMENT")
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
   . I $D(@$$^W4GL("W4ORDTRT")@(I)) W " style=""font-weight:bold"" "
   . W ">",!
   . W "<td onClick=""ClickDate('"_I_"')"" "
   .  W " style=""cursor:pointer"
   .  D
   .  .I I=+$H W ";font-weight:bold;color:red" Q
   .  . I $D(@$$^W4GL("W4ORDTRT")@(I)) W ";font-weight:bold;color:brown" Q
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
 K @$$^W4MAIN("TMPTRT")
 M @$$^W4MAIN("TMPTRT")=@$$^W4GL("W4ORDTRT")@(DT)
 N N S N="" F  S N=$O(@$$^W4MAIN("TMPTRT")@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S B=$G(^(N,1))
 .S B2=$P(B,"\",2)
 .S B2=$TR(B2,"_",$C(10))
 .I $E(B2)=$C(10) S B2=$E(B2,2,$L(B2))
 .I $E(B2,$L(B2))=$C(10) S B2=$E(B2,1,$L(B2)-1)
 .S $P(B,"\",2)=B2
 .;;S ^AA("GET",N)=B
 .S @$$^W4MAIN("TMPTRT")@(N,1)=B
 Q
 ;
PUT ;
 N J,N,DT,A,B S DT=$$GETP^%W1PRM("DT") Q:'DT
 K @$$^W4GL("W4ORDTRT")@(DT)
 N GLLKH S GLLKH=$$^W4GL("LKH")
 ;
 S N="" F  S N=$O(@$$^W4MAIN("TMPTRT")@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S B=$G(^(N,1))
 .N IND S IND=N I IND["-" S IND=$P(N,"-",2)
 .N N1 S N1=$$MN($P(B,"\",4))_"-"_$TR($J(IND,2)," ",0)
 .S @$$^W4GL("W4ORDTRT")@(DT,N1)=A
 .S B=$$RPL^%L1FRM(B,$C(10),"_")
 .S B=$$RPL^%L1FRM(B,"%0A","_")
 .S B=$$RPL^%L1FRM(B,"%A0","_")
 .S @$$^W4GL("W4ORDTRT")@(DT,N1,1)=B
 .I A'="",$D(@GLLKH@(A))'=11 D
 ..S @GLLKH@(A)=$P(B,"\")
 ..S @GLLKH@(A,1)=""
 ..S @GLLKH@(A,2)=""
 ;
 M ^W4ORDTRT1=^W4ORDTRT
 K @$$^W4MAIN("TMPTRT")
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
 S GLTRT=$$^W4GL("W4ORDTRT")_"(DT)"
 S N="" K TBLORD
 F  S N=$O(@GLTRT@(N)) Q:N=""  D
 .S ST=$G(^(N,1))
 .S SHAA=$P(ST,"\")
 .S MTBL=$P(ST,"\",7)
 Q
 ;
MN(SHAA) ; 
 N MIN
 S MIN=SHAA*60+$P(SHAA,":",2)
 Q $TR($J(MIN,4)," ",0)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
