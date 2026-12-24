W4TLMLST ; [ 06.07.22 13:23 ] [ 17.09.21 11:15 ] [ 12.09.21 13:19 ] 
 N (JB,%ARG)
 S I=0,(SSUMTL,SSUMTS)=0
 S ADDT=+$H
 S MEDT=ADDT-200
 S VD=1
 S GL=$$TMP^W4REPTL1 K @GL
 S NOTLMTS=""
 ;
 D CRTMPTLM^W4REPTL1(VD,MEDT,ADDT)
 N TMP S TMP=$$^W4MAIN("TMPLST") K @TMP
 S N="" F I=1:1 S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S NM=$$INVH^%L1FRM($P(A,"\",5)) S:NM="" NM=" "
 .S @TMP@($E(NM,1,10)_$J(I,3))=A
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 D CLOSE
 W "<br><br>",!
 W "<table width=""98%"" border=""1"" dir="""_$$^%W1DIR_""" cellpadding=""12"" style=""background-color:white"">",!
  W "<th>"_$$H2U^%L1FRM("yelz 'qn")_"</th>"
  W "<th>"_$$H2U^%L1FRM("dyikx jix`z")_"</th>"
  W "<th>"_$$H2U^%L1FRM("mlynd 'qn")_"</th>"
  W "<th>"_$$H2U^%L1FRM("mlynd my")_"</th>"
  W "<th>"_$$H2U^%L1FRM("inl")_"</th>"
  W "<th>"_$$H2U^%L1FRM("mekq")_"</th>"
  ;
  S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
  .S A=$G(^(N))
  .S TL=$$SPA^%L1FRM($P(A,"\"))
  .I $P(TL," ",2) S TL=$P(TL," ",2)
  .W "<tr style=""cursor:pointer"" onClick=""ClickMtn('"_TL_"')"">"
  . W "<td>"_$P(A,"\")_"</td>"
  . W "<td>"_$P(A,"\",3)_"</td>"
  . W "<td>"_$P(A,"\",4)_"</td>"
  . W "<td>"_$$H2U^%L1FRM($P(A,"\",5))_"</td>"
  . W "<td>"_$$H2U^%L1FRM($P(A,"\",6))_"</td>"
  . W "<td>"_$J($TR($P(A,"\",7)," []",""),2,2)_"</td>"
  .W "</tr>",!
 W "</table>",!
 W "<br><br>",!  
 D CLOSE
 W "</div>",! 
 ;;K @TMP,@GL ;
 K @GL
 Q
 ;
 ;
CLOSE ;
 D ^W4BTN("CLOSE","Close()","RED")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
