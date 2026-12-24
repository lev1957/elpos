WBSHOWCB ; [ 30.07.15 09:22 ] [ 29.07.15 12:17 ] [ 27.07.15 16:06 ]
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 D ^W4BTN("CLOSE","WbClose()","red")
 W "<br><br>",!
 ;
 W "<table border=""1"" style=""font-size:"_$$^W3FSZ(12)_";width:80%"" "
 W " cellpadding=""8"" cellspacing=""0"">",!
 ;
 S VRM=$$VRM
 ;
 S K=0
 S N="" F  S N=$O(@$$^W4GL("KLIN")@("CB",N)) Q:N=""  D
 .S LK=$G(^(N)) Q:'LK
 .S A=$G(@$$^W4GL("KLF")@(LK,"CB",N))
 .S SUM=$P(A,"\") Q:SUM'>0
 .Q:$$^W4DELCB(N)
 .S ASM=$G(@$$^W4GL("KLF")@(LK,"CB",N,"WB","ASM")) Q:'ASM
 .S LKH=$G(^("LKH"))
 .S LKHNAME=$G(^("NAME"))
 .S CLUB=$G(^("CLUB"))
 .S CARD=$G(^("CARD"))
 .I CARD'=$$^WBPARAM("BSCARD") Q
 .I CLUB'=$$CLUB^WBCLUB Q
 .S DAT=$P(A,"\",4)
 .;;I $$^%L1DC(A,4)<($$^W4DZ-3) Q
 .S K=K+1
 .S @VRM@(K)=DAT_"\"_N_"\"_LK_"\"_ASM_"\"_CARD_"\"_LKH_"\"_LKHNAME_"\"_CLUB_"\"_SUM
 ;
 W "<tr style=""height:35px;font-size:"_$$^W3FSZ(12)_""">"
  W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("RCPNMB")_"</th>"
  W "<th>"_$$^%W1DICT("CARDNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>"
  W "<th>"_$$^%W1DICT("AUTHNO")_"</th>"
  W "<th>"_$$^%W1DICT("SUM")_"</th>"
 W "</tr>",!
 ;
 S N="" F  S N=$O(@VRM@(N),-1) Q:N=""  D
 .S A=$G(^(N))
 .W "<tr style=""cursor:pointer"" "_$$^W4TOUCH_"=""Click('"_N_"')"">"
 . W "<td>"_$$RKV($$DAT(N))_"</td>"
 . W "<td>"_$$RKV($$CB(N))_"</td>"
 . W "<td>"_$$RKV($$CARD(N))_"</td>"
 . W "<td>"_$$RKV($$H2U^%L1FRM($$NAME(N)))_"</td>"
 . W "<td>"_$$RKV($$ASM(N))_"</td>"
 . W "<td>"_$$RKV($$SUM(N))_"</td>"
 .W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>",!
 D ^W4BTN("CLOSE","WbClose()","red")
 W "</div>",!
 Q
 ;
 ;
CLICK(INDEX) ;
 N ERR,BZLER,BZLER1
 N A S A=$G(@$$^WBVRM@(INDEX))
 N CARD S CARD=$$CARD(INDEX)
 N ASM S ASM=$$ASM(INDEX)
 N BSNAME S BSNAME=$$NAME(INDEX)
 ;
 D LKHCAND^WBFUNC(CARD,ASM)
 ;
 I $G(BZLER) Q "ERR\"_BZLER_"\"_$G(BZLER1)
 S ERR=$$^WBERR I ERR Q $$VWERR^WBERR(ERR)
 ;
 D CRTMPDET^WBSTAT("CNCLOAD")
 S KOT="""wi'bel qpfia"" qihxk zpirh lehia"
 D PC^WBPCBON($$TMP^WBSTAT,KOT,$$NAME^WBCLUB,1)
 ;
 S NEWCB=$$DELETE^W4LCBCR($$CB(INDEX))
 Q 1
 ;
 ;
DAT(N) N A S A=$G(@$$VRM@(N))
 N DAT S DAT=$$^%L1DC($P(A,"\",1),1)
 S DAT=$$^%L1DC(DAT,".")
 Q DAT
 ;
CB(N) N A S A=$G(@$$VRM@(N))
 Q $P(A,"\",2)
 ;
CARD(N) N A S A=$G(@$$VRM@(N))
 Q $P(A,"\",5)
 ;
ASM(N) N A S A=$G(@$$VRM@(N))
 Q $P(A,"\",4)
 ;
NAME(N) N A S A=$G(@$$VRM@(N))
 Q $P(A,"\",7)
 ;
SUM(N) N A S A=$G(@$$VRM@(N))
 Q $P(A,"\",9)
 ;
RKV(VL,PR) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(PR)="N" Q $J(VL,2,2)
 Q VL
 ;
VRM(STAM) ;
 Q $$^W4MAIN("VRM")
