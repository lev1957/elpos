W4ADRLST ; [ 27.12.23 11:49 ] [ 10.06.20 12:03 ] [ 09.06.20 13:47 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 ;
 D GL^W4L
 W "<div dir="""_$$^%W1DIR_""">",!
 D CLOSE
 I $G(LK)="" G END
 ;
 W "<br><br>",!
 W "<table cellpadding=""8"" width=""60%"" style=""cursor:pointer"" >",!
 ;
 S N="" F  S N=$O(@GL@(LK,"A",N)) Q:N=""  D
 .S IND=$TR(N,"\","~")
 .W "<tr "_$$^W4TOUCH_"=""Choice('"_$$CLWEB^%L1FRM(IND)_"')"" >",!
 . W "<td "_$$STYLETD_" >"
 .  W $$KTVM(N)
 . W "</td>"
 . W "<td "_$$STYLETD_" >"
 .  W $$H2U^%L1FRM($$CITY(N))
 . W "</td>"
 .W "</tr>",!   
 W "</table>",!
 W "<br><br>",!
 D CLOSE
END ;
 W "</div>",!
 Q
 ;
KTVM(A) ;
 N (JB,A)
 S DLM="\"
 S STREET=$P(A,DLM,2)
 S KTV=$$H2U^%L1FRM(STREET)
 S HOME=$P(A,DLM,3)
 S FLAT=$P(A,DLM,4)
 I $L(HOME) S KTV=KTV_" "_HOME
 I FLAT S KTV=KTV_"/"_FLAT
 S KOMA=$P(A,"\",5) I KOMA'="" S KTV=KTV_" "_$$H2U^%L1FRM(KOMA_" dnew")
 S CNISA=$P(A,"\",6) I CNISA'="" S KTV=KTV_" "_$$H2U^%L1FRM(CNISA_" dqipk")
 Q KTV
 ;
CITY(A) ;
 Q $P(A,"\")
 ;
CLOSE ;
 D ^W4BTN("CLOSE","Close()","red","",12)
 Q
 ;
STYLETD(STAM) ; 
 Q " style=""border-bottom-style:dotted;border-color:lightblue"" "
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
