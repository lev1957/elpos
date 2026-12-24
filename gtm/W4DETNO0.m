W4DETNOT(HZM) ; [ 12.04.20 07:15 ] [ 12.03.20 15:15 ] [ 11.03.20 10:32 ] 
 N (JB,%ARG,HZM)
 Q:HZM<1
 W $$OPNDIV,!
  W $$KOT(HZM),"<br><br>",!
  ;
  S DETNOT=$G(@$$^W4ORD@(HZM,"DETNOTES",1))
  W "<tr>"
    W "<td>"
     W "<textarea id=""editor"" "
     W ">"
      I DETNOT="" W $$KOT(HZM),"<br><br>"
      W "<div dir="""_$$^%W1DIR_""">"
       W $$DETNOT(HZM)
      W "</div>",!
     W "</textarea>",!
    W "</td>",!
  W "</tr>",!
   ;
  W "</table>",!
  ;
  W "<br><br>",!
  ; 
  D DIVBUT(HZM)
  ;
  W "</div>",!
END Q
  ;
  ;
  ;
VW(TX,PR) ;
 N ST
 S ST="<span style=""font-weight:bold"">"
 D
 .I $G(PR)="H" S TX=$$H2U^%L1FRM(TX) Q
 .I $G(PR)="N" S TX=$J(TX,2,2) Q
 S ST=ST_TX_"</span>"
 Q ST 
 ;
 ;
SPACE(ZN)
 I '$G(ZN) S ZN=5
 Q $$NBSP^%L1FRM(ZN)
 ;
SAVE(PRM) ; 
 N (JB,%ARG,PRM) 
 S ORD=$$SPA^%L1FRM($P(PRM,"~"))
 I ORD<1 Q 0
 S DETNOTES=$P(PRM,"~",2)
 S IND=$O(@$$^W4ORD@(ORD,"DETNOTES",99999),-1)+1
 S @$$^W4ORD@(ORD,"DETNOTES",IND)=DETNOTES
 Q 1
 ;
 ;
DETNOT(HZM) ;
 N N,A,B,C,J,TAG
 S A="",B="",C="",J=0,K=0,TAG=0
 ;
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"DETNOTES",N)) Q:N=""  I N D
 .S A=A_$G(^(N))
 ;
DETNOT1 S J=J+1 I J>$L(A) G DETNOT2
 I $E(A,J)="<" S TAG=TAG+1 D CONVC S B=B_$E(A,J) G DETNOT1
 I $E(A,J)=">" S TAG=TAG-1 S B=B_$E(A,J) G DETNOT1
 I TAG S B=B_$E(A,J) G DETNOT1
 S C=C_$E(A,J) G DETNOT1
 ;
DETNOT2 D CONVC
 Q B
 ;
 ;
CONVC ;
 I '$L(C) Q
 D  ;I '$D(TSS)!'$D(TSS1)!'$D(TS) D
 .D TSS^%L1TS
 .S TS=$C(95,127)_TSS_TS1
 S C=$TR(C,TS,"")
 S C=$$RPL^%L1FRM(C,"&nbsp;",$C(9))
 S C=$$H2U^%L1FRM($$INVH^%L1FRM(C))
 S C=$$RPL^%L1FRM(C,$C(9),"&nbsp;")
 S B=B_C S C=""
 Q
 ;
KOT(HZM) ; 
 N NMB,ST
 S NMB=$$NMB^W4HZMST(HZM)
 ;
 N SP S SP=10
 S ST=$$OPNDIV
 S ST=ST_$$^%W1DICT("ORDER")_" "_$$VW(HZM)
 S ST=ST_$$SPACE(SP)
 ;
 S ST=ST_$$^%W1DICT("CUSTOMER")_" "_$$VW(NMB)
 S ST=ST_$$SPACE(2)_$$VW($$LKH^W4L(NMB),"H")
 S ST=ST_$$SPACE(SP)
 ;
 S ST=ST_$$^%W1DICT("MAZMIN")_" "_$$VW($$MAZMIN^W4HZMST(HZM),"H")
 S ST=ST_$$SPACE(SP)
 S ST=ST_$$^%W1DICT("PELE")_" "_$$VW($$PELE^W4HZMST(HZM))
 S ST=ST_"</div>"
 Q ST
 ;
 ;
DIVBUT(ORD) ;
 D ^W4BTN("SUBMIT","Submit('"_ORD_"')","green")
 W $$NBSP^%L1FRM(10)
 D ^W4BTN("DELETE","Delete('"_ORD_"')","brown")
 W $$NBSP^%L1FRM(10)
 D ^W4BTN("BACK","Back()","red")
 Q
 ;
SHOW(ORD) ; 
 W "<div "
 W " dir="""_$$^%W1DIR_""" style="""_$$FONTFM^W4CSS1_""" >"
  D SHOWBUT(ORD)
  W $$DETNOT(ORD)
  W "<br>",!
  ;
  D SHOWBUT(ORD)
 W "</div>",! 
 Q 
 ;
OPNDIV(ID) ; 
 N ST
 S ST="<div "
 I $G(ID)'="" S ST=ST_" id="""_ID_""" "
 S ST=ST_" dir="""_$$^%W1DIR_""" align=""center"" style="""_$$FONTFM^W4CSS1_""" >"
 Q ST
 ;
SHOWBUT(ORD) ; 
  W $$OPNDIV("divbut")
   D ^W4BTN("PRINT","Print()","blue")
   W $$NBSP^%L1FRM(10)
   D ^W4BTN("CLOSE","Close()","brown")
  W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
