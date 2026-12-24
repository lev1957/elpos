W4MDPMSL(NM) ; [ 02.12.24 07:23 ] [ 23.02.24 15:22 ] [ 07.11.23 05:21 ] 
 S:$G(NM)<1 NM=1
 N SUG,DG K %MDP,%MDS
 N NMB S NMB="" I $G(HZM) S NMB=$$NMB^W4HZMST(HZM)
 N MDPMSL S MDPMSL=$$MDPMSL^W4PRM
 I MDPMSL'[":" S PRINT=$P(MDPMSL,",",NM)
 E  S PRINT=$$^W4DEFMDP(MDPMSL,NMB)
 D
 .I $$INTERNET S PRINT=$G(@$$^W4PRM@("MDPDFLT")) Q
 .I $$BCPRINT S PRINT=$G(@$$^W4PRM@("BCPRINT")) Q
 S SUG=$$MDPS^W4MDP(PRINT)
 S %MDP("SUG")=SUG
 D TV^W4MDP(SUG)
 Q
 ;
 ;
DEF ;---- HAGDARAT MADPESET
 S MDPS=$$MDPMSL^W4PRM
 D
 .I $$INTERNET S MDPS=$G(@$$^W4PRM@("MDPDFLT")) Q
 .I $$BCPRINT S MDPS=$G(@$$^W4PRM@("BCPRINT"))
 ;
 I MDPS?1N.N S MDPS=MDPS_" "_$$H2U^%L1FRM($G(@$$^W4GL("W4MDP")@(MDPS)))
 ;
 W "<br><br>",!
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>"
   N TX S TX="TYPEDISPATHPRINTER"
   S SZ=20
   D
   .I $$INTERNET S TX="TYPEINTPRINTER",SZ=3 Q
   .I $$BCPRINT S TX="TYPEBCPRINTER",SZ=3
   ;
   W "<td>"_$$^%W1DICT(TX)
   W "<td align=""center"" >"
   W "<input type=""text"" size="""_SZ_""" id=""mdpmsl"" "
   W " dir=""LTR"" align=""center"" "
   W "onFocus=""this.select()"" "
   W " value="""_MDPS_""" />",!
  W "</td>",!
  ;
  W "  <td align=""center"">",!
   D ROUNDBUT^%W1JS("submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")
  W "  </td>",!
  ;
  W "  <td align=""center"">",!
   D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
  W "  </td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ; 
SETMDP(PRM)
 N MDP,INT,IND S INT=$P(PRM,";",2)
 S MDP=$P(PRM,";")
 S IND="MDPMSL"
 I INT=1 S IND="MDPDFLT"
 I INT=2 S IND="BCPRINT"
 S @$$^W4PRM@(IND)=$$SPA^%L1FRM(MDP)
 Q 1
 ;
INTERNET() 
 Q $G(%ARG("INTERNET")) 
 ;
BCPRINT() 
 Q $G(%ARG("BCPRINT")) 
 ;
KOT()
 N TX S TX=$S($$INTERNET:"INTERNETPRINTERDEFINITION",$$BCPRINT:"BARCODEPRINTERDEFINITION",1:"DISPATHPRINTERDEFINITION")
 Q $$TV^%W1DICT($$^%W1LNG,TX)
 ;
 
 
 
 
 
 
 
 
 
 
