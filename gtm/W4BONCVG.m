W4BONCVG ; [ 18.04.23 19:15 ] [ 17.04.23 18:51 ] [ 10.08.21 12:15 ] 
 N (JB,%ARG)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMT")
 ;
 W "<br>",!
 ;
 W "<table >",!
  W "<tr>"
   W "<td>"
    D SORTSUG^W4SPIDK("")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ^W4SBMBCK
   W "</td>" 
  W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>",!
 ;
 W "<table id=""TblCvg"" border=""1"" cellspacing=""0"" cellpadding=""10px"">"
  W "<tr>"
   W "<th>"
    W $$^%W1DICT("GROUP")
   W "</th>"
   W "<th>"
    W $$^%W1DICT("FRAMECOLOR4GROUPS")
   W "</th>"
  W "</tr>",!
  ;
 S GL=$$^W4GL("PARSUG")
 N GLOBT S GLOBT=GL
 S GLOBT=$$CRGLOBT^W4SPIDK(GL)
 ;
 ;;W "GLOBT="_GLOBT 
 ;
 S N0="" F  S N0=$O(@GLOBT@(N0)) Q:N0=""  D
 .S N=N0
 .I $G(%ARG("SORT"))=2!($G(%ARG("SORT"))=3) S N=$G(@GLOBT@(N0))
 .Q:N="" 
 .S A=$G(@GL@(N))
 .I '$$^W4VWGR(N) Q
 .I $$^W4ELPOS,$$NODLVORD^W4PRM,$G(@$$^W4GL("W3SUG")@(N))=3 Q
 .I '$$^W4ELPOS,$G(@$$^W4GL("W3SUG")@(N))=2 Q
 .
 .W "<tr >"
 . W "<td style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" >"
 .  W N_$$NBSP^%L1FRM(3)
 .  W $$H2U^%L1FRM(A)
 . W "</td>"
 .
 . W "<td> "
 .  N ID S ID="color"_N
 .  W "<input type=""text"" id="""_ID_""" "
 .  W " onClick=""OnClickColor(event,'"_ID_"')"" "
 .  N BGCV S BGCV=$G(@$$^W4GL("W4BONCVG")@(N))
 .  S BGCV=$TR(BGCV,"#","")
 .  W " style=""cursor:pointer;text-align:center;background-color:#"_BGCV_""" "
 .  W " value="""_BGCV_""" "
 .  W "readonly=""readonly"" "
 . W ">"
 . W "</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMT")
 Q
 ;
PIC(N) ;
 Q $$^W4PIC("grp","w4grp",N)
 ;
CLICK(PRM) ;
 S GR=$P(PRM,";")
 S CD=$P(PRM,";",2)
 I $G(GR)="" Q "WRONGGROUPCODE"
 S @$$^W4MAIN("VRM")@(GR)=CD
 Q 1
 ;
 ;
SELSORT(VL)
 Q $$SELSORT^W4SPIDK(VL) 
 ;
SET(PRM) ;  
 N SUG,VL 
 S SUG=$P(PRM,";") 
 S SUG=$P(SUG,"color",2)
 S VL=$P(PRM,";",2) 
 I SUG="" Q "NOSUG"
 I VL="FFFFFF" S VL=""
 S @$$^W4GL("W4BONCVG")@(SUG)=VL  
 Q 1 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
