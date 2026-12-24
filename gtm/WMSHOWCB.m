WMSHOWCB ; [ 19.10.15 20:18 ] [ 10.10.15 12:17 ] [ 17.09.15 10:16 ]
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 D ^W4BTN("CLOSE","WmClose()","red")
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
 .I '$D(@$$^W4GL("KLF")@(LK,"CB",N,"MP")) Q
 .S LKH=$P(LK,"-")
 .S LKHNAME=$G(@$$^W4GL("KLF")@(LK,"CB",N,"MP","NAME"))
 .S ASM=$G(@$$^W4GL("KLF")@(LK,"CB",N,"MP","ASM"))
 .S ARM=$G(@$$^W4GL("KLF")@(LK,"CB",N,"MP","ARM"))
 .S CARD=$G(^("CARD"))
 .I +CARD'=+$$^WMPARAM("MPCARD") Q
 .S DAT=$P(A,"\",4)
 .;;I $$^%L1DC(A,4)<($$^W4DZ-3) Q
 .S K=K+1
 .S @VRM@(K)=DAT_"\"_N_"\"_LK_"\"_$G(ASM)_"\"_CARD_"\"_LKH_"\"_LKHNAME_"\"_ARM_"\"_SUM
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
 D ^W4BTN("CLOSE","WmClose()","red")
 W "</div>",!
 Q
 ;
 ;
CLICK(INDEX) ;
 N (JB,%ARG,INDEX)
 N A S A=$G(@$$VRM@(INDEX))
 N CARD S CARD=$$CARD(INDEX)
 N LOI S LOI=$$ASM(INDEX)
 S ARM=$$ARM(INDEX)
 D PUT^%W3DEB("WMSHOWCB-CLICK","INDEX=INDEX&CARD=CARD&LOI=LOI")
 ;
 S RES=$$^WMTRANS("DLO",$$DLO^WMPREPSN(CARD,ARM,LOI))
 ;
 I $P(RES,"\")'=M1C("OK") Q RES
 ;
 D ^WMRCV2V("DLO")
 ;
 I $G(RCD) Q RCD_"\"_$$^WMGM(RCD,$$^WMERNM("DLO"))
 ;
 D ^WMPREPVW("DLO")
 ;
 S MES=$$^WMANS("DLO","MES0")
 I $L(MES) D
 .S KOT="qihxkl aivwz lehia;;;"_$G(COP)_";"_$G(LOI)_";"_$G(EMP)_";"_$G(BLF)_";"_$G(AML)
 .D ^WMPCMSG(MES,,KOT)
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
ARM(N) N A S A=$G(@$$VRM@(N))
 Q $P(A,"\",8)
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
