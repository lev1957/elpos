W4SETMIK ; [ 06.08.23 05:35 ] [ 03.06.21 05:40 ] [ 02.06.21 08:02 ] 
 N (JB,%ARG,SRCH)
 I '$G(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4SETMIK","%ARG=[%ARG")
 ;
 D GL
 ;
 I $G(%ARG("FIRST")) D
 .D
 ..K @GL
 ..M @GL=@$$GLSET
 ;
 W "<div align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""">",!
 W " <tr style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_";text-align:center"" >"
  W " <td "
   W "colspan=""3"" "
  W ">"
   W $$^%W1DICT($$HD)
  W "</td>"
 W "</tr>",!
 ;
 W "</table>",!
 ;
 ;
 W "<table id=""TblSet"" dir="""_$$^%W1DIR_""" border=""1"" "
  W " cellspacing=""0"" width=""100%"" "
  W " style=""background-color:white;color:black"" "
 W ">",!
 ;
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  W "<th >"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th >"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th >"_$$^%W1DICT("PRICE")_"</th>"
  D
  .N HD S HD="QNMEATG"
  .I $$TIME S HD="ITTIME" 
  .W "<th >"_$$^%W1DICT(HD)_"</th>"
  ; 
  W "<th >"_$$^%W1DICT("SIGN2DELETE")_"</th>"
 W "</tr>",!
 ;
 N N,I
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .W "<tr id=""trset"_N_""" >"
 .W "<td>&nbsp;"_N_"&nbsp;</td>",!
 .
 .W " <td align=""center"" width=""40%"" >&nbsp;"
 . W " <span id=""name"_N_""">"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</span>"
 .W " &nbsp;</td>",!
 .
 .W "<td align=""center"" dir=""LTR"">"
 . W $J($$MH^W4P(N),2,2)
 .W "</td>",!
 .
 .W "<td align=""center"" dir=""LTR"" >"
 . W " <input type=""text"" id=""qnset"_N_""" size=""4"" value="""_$$QNSET(N)_""" dir=""LTR"" style=""text-align:center""  onClick=""this.select()"" />"
 .W "</td>",!
 .
 .N ID,PROC S ID="chset"_N
 .S PROC="OnClickTbl('"_N_"','TblSet','trset','chset')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
GL S GL="^[$$^W3MAIN]TMPSET($$^%W1JB)"
 Q
 ;
GL1 S GL1="^[$$^W3MAIN]TMPSET1($$^%W1JB)"
 Q
 ;
 ;
SAVE(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 ;
 S ST=PRM
 S CD=$$SPA^%L1FRM($P(ST,";"))
 S QN=$$SPA^%L1FRM($P(ST,";",2))
 D SETQN(CD,QN)
 ;
 Q 1
 ;
 ;
SAVEND(PRM) ;
 D PUT^%W3DEB("W3SETIDK-SAVEND","PRM=PRM")
 S PRM=$$CLEAR^%L1FRM(PRM)
 N MAX,SETKIND
 D GL
 ;
 N GLSET S GLSET=$$GLSET
 I $D(@GL)<10 Q 0
 K @GLSET M @GLSET=@GL
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S @(GLSET_"I")@(N)=""
 K @GL,@GL1
 ;
 Q 1
 ;
 ;
SETQN(CD,QN) S @$$GLSET@(CD)=QN
 Q
 ;
MVPR2KV(PRM) ;
 D PUT^%W3DEB("W4SETMIK-MVPR2KV","PRM=PRM")
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 ;;W "SET="_SET_"  PRM="_PRM,!
 N OK,NP S OK=0
 I PRM="" Q "0:NOPRM"
 ;
 S NP=0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@$$^W4GL("PAR")@(CD))
 .S NP=NP+1,OK=1
 .S @GL@(CD)=NP
 Q OK
 ;
 ;
EXIST(NP,CD)
 N OK S OK=0
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:OK
 .I $G(^(N))=NP,N'=CD S OK=1
 Q OK
 ;
MVKV2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL D CRGL1
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .N NP S NP=+$G(@GL@(CD))
 .K @GL@(CD) S OK=1
 D CRGL1
 Q OK
 ;
GROUP ;
 D GROUP^W3SETIDK
 Q
 ;
QNSET(PAR) ;
 N A S A=+$G(@$$GLSET@(PAR))
 Q A
 ;
 ;
CRGL1 ;
 D GL,GL1 K @GL1
 N N,NP,I S I=1,NP=0
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S NP=NP+1,@GL1@(NP)=N
 ;
 Q
 ;
 ;
INIT ;-- IF FIRST
 K MSD D ^%W1ARG
 D CLR
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 D KILL^%W1PRM("ITEMTIME")
 I $G(%ARG("TIME")) D PUT^%W1PRM("ITEMTIME",1)
 Q
 ;
GLSET(STAM) ;
 I $$TIME Q $$^W4GL("W4ITTIME")
 Q $$^W4GL("W4SETMT")
 ;
CLR ;
 D GL,GL1
 K @GL,@GL1
 Q
 ;
TIME(STAM) ; 
 Q +$$GETP^%W1PRM("ITEMTIME") 
 ;
HD(STAM) ;
 N HD S HD="SETMEATTABLE"
 I $$TIME S HD="ITEMTIMELIST"
 Q HD
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
