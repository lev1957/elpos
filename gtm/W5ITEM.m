W5ITEM ; [ 17.10.18 13:07 ] [ 08.02.16 14:30 ] [ 08.11.09 17:10 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 I '$G(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 I '$G(%ARG("GROUP")) W " Group code is not defined ! " Q
 S MSD=%ARG("MSD")
 D PUT^%W1PRM("MSD",MSD)
 S KV=%ARG("GROUP")
 ;
 D CRSUG^W3HZTFR ; ---> ^PARCAT
 ;
 S KVZ=$$^W4PARCAT
 ;
 S LCOD=5
 ;
 D TMPTF
 ;
 W "<div align=""center"" >",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"">",!
 D
 .D PARSID(KV)
 .S PRTNP="" F  S PRTNP=$O(@TMPTF@(2,PRTNP)) Q:PRTNP=""  D
 ..N PRT S PRT=$G(^(PRTNP))
 ..I $G(@$$^W4GL("PAR")@(PRT))=0 Q
 ..D STR(PRT)
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
STR(PRT) ;
 W "<tr>"
 W "<td>"_PRT_"</td>"
 W "<td>"_$$H2U^%L1FRM($$SHEM^W4P(PRT))_"</td>"
 W "<td>"_$$H2U^%L1FRM($$DESC^W4P(PRT))_"</td>"
 W "<td>"_$J($$MH^W4P(PRT),2,2)_"</td>"
 W "<td>"_$S($$^W4EZAT(PRT):2,$D(@$$^W4GL("P1EZI")@(PRT)):1,1:0)_"</td>"
 ;;W "<td><img src="""_$$PIC^W4P(PRT)_""""
 ;; W " style=""width:100px;height:67px;border:solid 2px white"" />"
 ;;W "</td>",!
 W "</tr>",!
 Q
 ;
PARSID(N) ;
 N NP,PRT,MMM,I1,N2
 S I1=0  D TMPTF K @TMPTF@(2)
 ;
 I $D(@$$^W4GL@("P1PARSID")@(N))>9 D
 .S NP="" F  S NP=$O(@$$^W4GL("P1PARSID")@(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 S N2="" F  S N2=$O(@$$^W4PARCAT@(N,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 Q
 ;
CTF2 S I1=I1+1
 S @TMPTF@(2,I1)=N2
 Q
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 
 
