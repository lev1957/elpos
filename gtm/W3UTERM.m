W3UTERM ; [ 18.06.09 21:14 ] [ 17.06.09 21:15 ] [ 08.05.09 18:21 ]
 N (JB,CODE,%ARG,%REM) S ORD=JB
 I $D(@$$^W3ORD(JB)@(JB)) Q
 I '$G(CODE) S CODE=$$GET^%W1PRM("CODE")
 S MSD=$$GET^%W1PRM("MSD")
 I MSD="" Q
 I $$^W3UCI(MSD)="" Q
 ;;S $ZGBLDIR=$$^W3UCI(MSD)
 D SAVE
 D HDMSD^W3ORDVW(MSD)
 D ^%L1WEBHD($$^W3MSDG(MSD),"T")
 ;
 W "<br><br>",!
 W "<table align=""center"" dir="""_$$^%W1DIR_""" id=""msgid"" cellpadding=""30"" border=""1"">",!
 W "<tr><td style=""background-color:white;text-align:center"">",!
 W "<p style=""color:"_$$FC^W3CSS($$COLOR^W3CSS(MSD))_";font-size:"_$$^W3FSZ(24)_""">",$$^%W1DICT("THANKS"),!
 W "<br></p>",!
 W "<p style=""font-size:"_$$^W3FSZ(12)_";text-align:center"">",!
 W $$^%W1DICT("UTERM")
 W "<br>",!
 W $$^%W1DICT("UTERM1")
 W "<b>&nbsp;&nbsp;",$$H2U^%L1FRM($$CHECKERNAME^W3MENUHD),"</b>"
 W "</td></tr><table>",!
 W "</div>",!
 W "<br/><br/>",!
 W "<div align=""center"">",!
 ;
 W "<table><tr><td align=""center"">",!
 D ROUNDBUT^%W1JS("msgclose",$$^%W1DICT("CLOSE"),"Finish('"_CODE_"')","color:red","wh,22")
 W "</td>"
 W "</tr></table>",!
 W "</div>",!
END K ^[$$^W3MAIN]TMPORD(JB),^[$$^W3MAIN]TMPTF($$^%W1JB)
 K @$$^W4PARCAT
 D KILL^%W1PRM("CHECKER")
 D KILL^%W1PRM("CODE")
 Q
 ;
SAVE ;
 N CHECKER,CODE
 S CHECKER=$$GET^%W1PRM("CHECKER") Q:'CHECKER
 S CODE=$$GET^%W1PRM("CODE") Q:'CODE
 N IND S IND=$O(^[$$^W3MAIN]W3UNIT(CHECKER,+$H,CODE,9999),-1)+1
 M ^[$$^W3MAIN]W3UNIT(CHECKER,+$H,CODE,IND)=^[$$^W3MAIN]TMPORD(JB)
 S ^[$$^W3MAIN]W3UNIT(CHECKER,+$H,CODE,IND)=JB_"\"_$H_"\"_$G(%REM)
 Q
